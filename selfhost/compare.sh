#!/usr/bin/env bash
# Porównuje wynik kompilatora w xore (selfhost) z kompilatorem w Rust.
#
# Użycie: selfhost/compare.sh tokens|ast [pliki...]
#   tokens — tokeny z leksera (`xore tokens`)
#   ast    — drzewo składni z parsera (`xore ast`)
# Bez plików sprawdza wszystkie pliki .xro/.xore/.xrh w repozytorium.
# Buduje oba programy, a na końcu wypisuje, ile plików dało inny wynik.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

command="${1:-}"
if [ "$command" != "tokens" ] && [ "$command" != "ast" ]; then
    echo "usage: selfhost/compare.sh tokens|ast [files...]" >&2
    exit 2
fi
shift

cargo build --release --quiet
(cd selfhost && ../target/release/xore build main.xore > /dev/null)

if [ $# -gt 0 ]; then
    files=("$@")
else
    mapfile -t files < <(find . \( -path ./target -o -path '*/build' \) -prune -o \
        \( -name '*.xro' -o -name '*.xore' -o -name '*.xrh' \) -print | sort)
fi

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
differing=0
for file in "${files[@]}"; do
    ./target/release/xore "$command" "$file" > "$work/rust.txt" 2> /dev/null || true
    ./selfhost/build/main "$command" "$file" > "$work/xore.txt" 2> /dev/null || true
    if ! cmp -s "$work/rust.txt" "$work/xore.txt"; then
        differing=$((differing + 1))
        echo "different: $file"
        diff "$work/rust.txt" "$work/xore.txt" | head -10 || true
    fi
done
echo "${#files[@]} file(s) checked, $differing different"
[ "$differing" -eq 0 ]
