#!/usr/bin/env bash
# Testy kompilatora xore: porównanie z zapisanymi wynikami („golden”) w tests/expected/.
#
# Wyniki zapisaliśmy, gdy kompilator w Rust (bootstrap/rust) i selfhost dawały to samo
# bajt w bajt, więc te testy pilnują teraz selfhosta bez potrzeby budowania Rusta.
#
#   tests/run.sh               wszystkie testy (kompilator: $XORE albo selfhost/build/xore)
#   tests/run.sh --bootstrap   do tego: kompilator buduje sam siebie, wynik musi być identyczny
#   tests/run.sh --update      zapisz obecne wyniki jako oczekiwane (po zamierzonej zmianie;
#                              przejrzyj potem `git diff tests/expected`)
#
# Każdy przypadek zapisuje stdout, stderr i kod wyjścia (ścieżka katalogu roboczego → OUT,
# czas w `Finished in ...` jest pomijany). Przy budowaniu przykładów sprawdzamy też tekst
# LLVM IR (`.ll`), wynik działania programu, `.bin` (suma SHA-256) i nagłówek `.xrh`.

set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO"

UPDATE=0
BOOTSTRAP=0
for argument in "$@"; do
    case "$argument" in
        --update) UPDATE=1 ;;
        --bootstrap) BOOTSTRAP=1 ;;
        -h|--help) sed -n '2,15p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) echo "unknown option: $argument" >&2; exit 2 ;;
    esac
done

XORE="${XORE:-$REPO/selfhost/build/xore}"
if [ ! -x "$XORE" ]; then
    echo "no compiler at $XORE: run ./bootstrap.sh first (or set XORE)" >&2
    exit 2
fi
export XORE_LIB="$REPO/lib" NO_COLOR=1

EXPECTED="$REPO/tests/expected"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$EXPECTED"
passed=0
failed=0

# Zapisuje wynik przypadku `$1` (plik) albo porównuje go z oczekiwanym.
check_file() {
    local name="$1" actual="$2"
    if [ "$UPDATE" = 1 ]; then
        cp "$actual" "$EXPECTED/$name"
        return 0
    fi
    if [ ! -f "$EXPECTED/$name" ]; then
        echo "missing expected result: tests/expected/$name (run tests/run.sh --update)"
        return 1
    fi
    if ! cmp -s "$EXPECTED/$name" "$actual"; then
        echo "different: $name"
        diff "$EXPECTED/$name" "$actual" | head -15 || true
        return 1
    fi
}

# Uruchamia kompilator z argumentami; wynik zapisuje jako przypadek `$1`.
case_run() {
    local name="$1"
    shift
    local status=0
    "$XORE" "$@" > "$WORK/stdout" 2> "$WORK/stderr" || status=$?
    {
        echo "\$ xore $*" | sed -e "s|$WORK|OUT|g" -e "s|$REPO|REPO|g"
        echo "--- exit: $status"
        echo "--- stdout"
        cat "$WORK/stdout"
        echo "--- stderr"
        cat "$WORK/stderr"
    } | sed -e "s|$WORK|OUT|g" -e "s|$REPO|REPO|g" -e 's/Finished in [0-9.]*s/Finished/' -e 's/(LLVM [0-9.]*, selfhost)/(LLVM *, selfhost)/' > "$WORK/case"
    record "$name.txt" "$WORK/case"
}

record() {
    if check_file "$1" "$2"; then
        passed=$((passed + 1))
    else
        failed=$((failed + 1))
    fi
}

# Nazwa przypadku z dowolnej ścieżki: examples/hello/main.xore → examples-hello-main.xore.
case_name() { echo "$1" | tr '/' '-'; }

# ---------- lekser, parser, `check` ----------

front_end_files=(
    skladnia_v3.xore
    examples/*/main.xore
    lib/core/*.xro lib/std/*.xro
    kernel/main.xore kernel/*.xro
    selfhost/tests/errors/*
    tests/errors/*
)
for file in "${front_end_files[@]}"; do
    for command in tokens ast check; do
        case_run "$command-$(case_name "$file")" "$command" "$file"
    done
done

# ---------- loader i analiza ----------

for file in examples/*/main.xore selfhost/tests/loader/main.xore selfhost/tests/loader_errors/main.xore \
    selfhost/tests/sema/*.xore selfhost/tests/sema/modules/main.xore; do
    case_run "modules-$(case_name "$file")" modules "$file"
    case_run "analyze-$(case_name "$file")" analyze "$file"
done

# ---------- budowanie i uruchamianie przykładów ----------

for example in hello enums features lists bare; do
    out="$WORK/$example"
    case_run "build-$example" build "examples/$example/main.xore" --emit exe,ll --out-dir "$out"
    record "build-$example.ll" "$out/main.ll"
    status=0
    "$out/main" > "$WORK/program" 2>&1 || status=$?
    echo "--- exit: $status" >> "$WORK/program"
    record "run-$example.txt" "$WORK/program"
done
for level in -O0 -O3; do
    case_run "build-features$level" build examples/features/main.xore --emit ll "$level" --out-dir "$WORK/features$level"
    record "build-features$level.ll" "$WORK/features$level/main.ll"
done

# Programy testowe: budowanie i wynik działania.
for program in tests/programs/*.xore; do
    name="$(basename "$program" .xore)"
    case_run "build-program-$name" build "$program" --out-dir "$WORK/program-$name"
    status=0
    "$WORK/program-$name/$name" > "$WORK/program" 2>&1 || status=$?
    echo "--- exit: $status" >> "$WORK/program"
    record "run-program-$name.txt" "$WORK/program"
done
for program in tests/errors/*.xore; do
    case_run "build-error-$(basename "$program" .xore)" build "$program" --out-dir "$WORK/errors"
done

# Projekt z plikami konfiguracji: xore.toml + target.json + proc.xml + ins.xml.
case_run build-project build tests/project --out-dir "$WORK/project"
status=0
"$WORK/project/configured" > "$WORK/program" 2>&1 || status=$?
echo "--- exit: $status" >> "$WORK/program"
record run-project.txt "$WORK/program"
# `xore init` w pustym katalogu.
rm -rf "$WORK/init"
case_run init-command init "$WORK/init/new-app"
record init-xore.toml "$WORK/init/new-app/xore.toml"

# Bez systemu: `.elf` i `.bin`.
case_run build-bare-elf-bin build examples/bare/main.xore --emit elf,bin --out-dir "$WORK/bare-elf"
sha256sum "$WORK/bare-elf/main.bin" | cut -d' ' -f1 > "$WORK/hash"
record build-bare-bin.sha256 "$WORK/hash"

# KosixOS: `_start` z wywołaniem `exit` jądra, `syscall` w `fasm` niszczy `rcx` i `r11`.
case_run build-kosix build tests/kosix/main.xore --target x86_64-unknown-kosix --emit elf,ll --out-dir "$WORK/kosix"
record build-kosix.ll "$WORK/kosix/main.ll"
case_run build-asm-aarch64 build tests/asm-arch/aarch64.xore --target aarch64-unknown-none-elf --emit elf,ll --out-dir "$WORK/asm-aarch64"
record build-asm-aarch64.ll "$WORK/asm-aarch64/aarch64.ll"
case_run build-asm-riscv64 build tests/asm-arch/riscv64.xore --target riscv64-unknown-none-elf --emit elf,ll --out-dir "$WORK/asm-riscv64"
record build-asm-riscv64.ll "$WORK/asm-riscv64/riscv64.ll"
case_run build-asm-x86_64 build tests/asm-arch/x86_64.xore --target x86_64-unknown-none-elf --emit elf,ll --out-dir "$WORK/asm-x86_64"
record build-asm-x86_64.ll "$WORK/asm-x86_64/x86_64.ll"

# Biblioteka: nagłówek `.xrh`.
case_run build-library build tests/library/mathx.xro --lib --out-dir "$WORK/library"
record build-library.xrh "$WORK/library/mathx/lib.xrh"

# Jądro Limine (gdy jest gotowy klej w C z kernel/build.sh).
if [ -f kernel/lib/limine/lib.xrb ]; then
    case_run build-kernel build kernel/main.xore --emit elf --linker-script kernel/linker.ld --out-dir "$WORK/kernel"
fi

# `run` z argumentami i kodem wyjścia programu.
case_run run-command run tests/library/args.xore --out-dir "$WORK/args" -- first "two words"

# ---------- wiersz poleceń ----------

case_run cli-help help
case_run cli-no-command
case_run cli-unknown-command nonsense
case_run cli-version --version
case_run cli-build-help build --help
case_run cli-build-no-input build
case_run cli-build-bad-option build x.xore --frob
case_run cli-build-bad-emit build x.xore --emit exe,zip
case_run cli-build-lib-exe build x.xore --lib --emit exe
case_run cli-build-missing-file build tests/no-such-file.xore
case_run cli-build-bad-target build examples/hello/main.xore --target foo-bar-baz --emit ll --out-dir "$WORK/bad"
case_run cli-explain-lowercase explain e0101
case_run cli-explain-unknown explain E9999
for code in $(grep -oE '^    "E[0-9]{4}"' selfhost/diagnostics/explanations.xro | tr -d ' "'); do
    case_run "explain-$code" explain "$code"
done

# ---------- kompilator buduje sam siebie ----------

if [ "$BOOTSTRAP" = 1 ]; then
    "$XORE" build selfhost/main.xore --out-dir "$WORK/stage-a" > /dev/null
    "$WORK/stage-a/main" build selfhost/main.xore --out-dir "$WORK/stage-b" > /dev/null
    if cmp -s "$WORK/stage-a/main" "$WORK/stage-b/main"; then
        passed=$((passed + 1))
    else
        echo "different: the compiler built by itself differs from the next build"
        failed=$((failed + 1))
    fi
fi

if [ "$UPDATE" = 1 ]; then
    echo "updated $passed expected result(s) in tests/expected"
    exit 0
fi
echo "$passed passed, $failed failed"
[ "$failed" -eq 0 ]
