#!/usr/bin/env bash
# Porównuje wynik kompilatora w xore (selfhost) z kompilatorem w Rust.
#
# Użycie: selfhost/compare.sh tokens|ast|modules|analyze [pliki...]
#   tokens  — tokeny z leksera (`xore tokens`)
#   ast     — drzewo składni z parsera (`xore ast`)
#   modules — moduły wczytane przez loader (`xore modules`)
#   analyze — błędy loadera i analizy (`xore build`; porównujemy tylko stderr i kod wyjścia,
#             bo stdout `xore build` to postęp budowania)
# Bez plików `tokens` i `ast` sprawdzają wszystkie pliki .xro/.xore/.xrh w repozytorium
# (razem z plikami z błędami w selfhost/tests/errors), `modules` — wszystkie pliki
# `main.xore` (przykłady, selfhost i projekty z selfhost/tests), a `analyze` — te same pliki
# `main.xore` i programy z błędami z selfhost/tests/sema.
# Porównuje stdout, stderr (komunikaty błędów, bez kolorów) i kod wyjścia.
# Buduje oba programy, a na końcu wypisuje, ile plików dało inny wynik.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

command="${1:-}"
case "$command" in
    tokens | ast | modules | analyze) ;;
    *)
        echo "usage: selfhost/compare.sh tokens|ast|modules|analyze [files...]" >&2
        exit 2
        ;;
esac
shift

cargo build --release --quiet
(cd selfhost && ../target/release/xore build main.xore > /dev/null)

if [ $# -gt 0 ]; then
    files=("$@")
elif [ "$command" = "modules" ]; then
    mapfile -t files < <(find . \( -path ./target -o -path '*/build' \) -prune -o \
        -name main.xore -print | sort)
elif [ "$command" = "analyze" ]; then
    # selfhost/tests/loader ma udawany plik .xrb: Rust pada dopiero przy linkowaniu, po analizie.
    mapfile -t files < <( (find . \( -path ./target -o -path '*/build' \) -prune -o \
        -name main.xore -print; ls selfhost/tests/sema/*.xore) | grep -v '^./selfhost/tests/loader/' | sort)
else
    mapfile -t files < <(find . \( -path ./target -o -path '*/build' \) -prune -o \
        \( -name '*.xro' -o -name '*.xore' -o -name '*.xrh' \) -print | sort)
fi

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
differing=0
export NO_COLOR=1

# Uruchamia jeden kompilator; zapisuje stdout, stderr i kod wyjścia do plików `$work/$2.*`.
run() {
    local status=0
    if [ "$command" = "analyze" ] && [ "$2" = "rust" ]; then
        "$1" build "$file" --out-dir "$work/build" > "$work/$2.out" 2> "$work/$2.err" || status=$?
    else
        "$1" "$command" "$file" > "$work/$2.out" 2> "$work/$2.err" || status=$?
    fi
    echo "$status" > "$work/$2.status"
}
parts="out err status"
if [ "$command" = "analyze" ]; then
    parts="err status"
fi

for file in "${files[@]}"; do
    run ./target/release/xore rust
    run ./selfhost/build/main xore
    for part in $parts; do
        if ! cmp -s "$work/rust.$part" "$work/xore.$part"; then
            differing=$((differing + 1))
            echo "different $part: $file"
            diff "$work/rust.$part" "$work/xore.$part" | head -10 || true
            break
        fi
    done
done
echo "${#files[@]} file(s) checked, $differing different"
[ "$differing" -eq 0 ]
