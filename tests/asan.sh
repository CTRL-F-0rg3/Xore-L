#!/usr/bin/env bash
# Testy kompilatora z AddressSanitizerem: wykrywa błędy pamięci w samym kompilatorze
# (użycie po zwolnieniu, wyjście poza tablicę, podwójne zwolnienie...).
#
#   tests/asan.sh            kompilator z ASan + wszystkie testy tests/run.sh na nim
#
# Jak to działa: kompilator zapisuje sam siebie jako LLVM IR (`--emit ll`), każda funkcja
# dostaje atrybut `sanitize_address`, a clang składa z tego program z ASan. Wycieki pamięci
# nie są sprawdzane (napisy tworzone w czasie działania nie są jeszcze zwalniane).
# Błąd ASan trafia na stderr, więc tests/run.sh pokaże go jako różnicę.
# Potrzebne: clang, selfhost/build/xore (./bootstrap.sh).

set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO"
XORE="${XORE:-$REPO/selfhost/build/xore}"
WORK="$REPO/selfhost/build/asan"
mkdir -p "$WORK"
export XORE_LIB="$REPO/lib"

"$XORE" build selfhost/main.xore --emit ll -O1 --out-dir "$WORK" > /dev/null
python3 - "$WORK/main.ll" "$WORK/main.asan.ll" <<'EOF'
import re, sys
text = open(sys.argv[1]).read()
text, count = re.subn(r'^(define [^\n]*?\))([^\n{]*)\{$',
                      lambda m: m.group(1) + m.group(2) + ' sanitize_address {', text, flags=re.M)
open(sys.argv[2], 'w').write(text)
print(f'{count} functions instrumented')
EOF
clang -fsanitize=address -O1 -w -x ir "$WORK/main.asan.ll" -lLLVM -lm -o "$WORK/xore"

export ASAN_OPTIONS="detect_leaks=0:exitcode=86"
XORE="$WORK/xore" "$REPO/tests/run.sh" --bootstrap
