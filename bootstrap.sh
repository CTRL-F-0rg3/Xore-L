#!/usr/bin/env bash
# Bootstrap kompilatora xore. Kompilator jest napisany w xore (selfhost/), więc pierwszą jego
# wersję trzeba z czegoś zbudować. Domyślnie z „ziarna” (seed): to sam kompilator xore
# zapisany jako LLVM bitcode, z którego clang robi program bez żadnego kompilatora xore:
#
#   stage0  ziarno → clang                    bootstrap/seed/xore.xrb → selfhost/build/stages/stage0
#   stage1  selfhost zbudowany przez stage0                          → selfhost/build/stages/stage1
#   stage2  selfhost zbudowany przez stage1 (sam przez siebie)       → selfhost/build/stages/stage2
#   sprawdzenie: stage1 = stage2 bajt w bajt (kompilator odtwarza sam siebie)
#
# Wynik: selfhost/build/xore (stage2). Biblioteki core/std znajduje sam (../../lib).
#
#   ./bootstrap.sh                 ze ziarna, z sprawdzeniem stage1 = stage2
#   ./bootstrap.sh --quick         bez stage2 (szybciej, bez sprawdzenia)
#   ./bootstrap.sh --from-rust     stage0 = pierwsza wersja kompilatora, w Rust (bootstrap/rust,
#                                  potrzebny cargo) — gdyby ziarna zabrakło albo było zepsute
#   ./bootstrap.sh --update-seed   po udanym bootstrapie zapisz nowe ziarno z selfhost/build/xore
#                                  (po zmianach w selfhost/, które ziarno powinno już znać)
#
# Potrzebne: clang (stage0 ze ziarna) i LLVM (libLLVM), kompilator C do linkowania programów.

set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CHECK=1
FROM_RUST=0
UPDATE_SEED=0
for argument in "$@"; do
    case "$argument" in
        --quick) CHECK=0 ;;
        --from-rust) FROM_RUST=1 ;;
        --update-seed) UPDATE_SEED=1 ;;
        -h|--help) sed -n '2,21p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) echo "unknown option: $argument" >&2; exit 2 ;;
    esac
done

step() { printf '\033[1;32m%12s\033[0m %s\n' "$1" "$2"; }
fail() { echo "error: $1" >&2; exit 1; }

STAGES="$REPO/selfhost/build/stages"
MAIN="$REPO/selfhost/main.xore"
SEED="$REPO/bootstrap/seed/xore.xrb"
# Etapy leżą w osobnych katalogach, więc biblioteki wskazujemy wprost.
export XORE_LIB="$REPO/lib"

# Czas od `$1` (w nanosekundach) jako „12.3s”.
elapsed() {
    local tenths=$(( ($(date +%s%N) - $1) / 100000000 ))
    echo "$((tenths / 10)).$((tenths % 10))s"
}

# Buduje selfhosta kompilatorem $1 do katalogu etapu $2.
build_stage() {
    local compiler="$1" stage="$2" started
    started=$(date +%s%N)
    rm -rf "${STAGES:?}/$stage"
    "$compiler" build "$MAIN" --out-dir "$STAGES/$stage" > "$STAGES/$stage.log" 2>&1 || {
        cat "$STAGES/$stage.log" >&2
        fail "$stage failed"
    }
    step "$stage" "$STAGES/$stage/main ($(elapsed "$started"))"
}

mkdir -p "$STAGES"
started=$(date +%s%N)
if [ "$FROM_RUST" = 1 ]; then
    command -v cargo > /dev/null || fail "--from-rust needs cargo (Rust): https://rustup.rs"
    cargo build --release --quiet --manifest-path "$REPO/bootstrap/rust/Cargo.toml" -p xore
    STAGE0="$REPO/bootstrap/rust/target/release/xore"
    step stage0 "$STAGE0 (the first compiler, in Rust; $(elapsed "$started"))"
else
    [ -f "$SEED" ] || fail "no seed at $SEED: use ./bootstrap.sh --from-rust"
    command -v clang > /dev/null || fail "clang is needed to build the compiler from the seed"
    STAGE0="$STAGES/stage0"
    # Ziarno to bitcode bez rozszerzenia, które zna clang: `-x ir`. Biblioteki jak w lib.link selfhosta.
    clang -O1 -w -x ir "$SEED" -lLLVM -lm -o "$STAGE0" \
        || fail "clang cannot build the seed (is LLVM installed? the seed needs a matching or newer LLVM)"
    step stage0 "$STAGE0 (seed + clang; $(elapsed "$started"))"
fi

build_stage "$STAGE0" stage1
FINAL="$STAGES/stage1/main"
if [ "$CHECK" = 1 ]; then
    build_stage "$STAGES/stage1/main" stage2
    cmp -s "$STAGES/stage1/main" "$STAGES/stage2/main" \
        || fail "stage1 and stage2 differ: the compiler does not reproduce itself"
    step Checked "stage1 = stage2 (byte for byte)"
    FINAL="$STAGES/stage2/main"
fi

install -m 755 "$FINAL" "$REPO/selfhost/build/xore"
step Done "$REPO/selfhost/build/xore — $("$REPO/selfhost/build/xore" --version)"

if [ "$UPDATE_SEED" = 1 ]; then
    "$REPO/selfhost/build/xore" build "$MAIN" --emit xrb --out-dir "$STAGES/seed" > /dev/null
    mkdir -p "$(dirname "$SEED")"
    install -m 644 "$STAGES/seed/main.xrb" "$SEED"
    step Updated "$SEED ($(du -h "$SEED" | cut -f1))"
fi
