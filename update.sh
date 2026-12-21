#!/usr/bin/env bash
# Aktualizuje całe xore do wersji z tego repozytorium: kompilator, ziarno, testy,
# podręcznik, instalację i wtyczki do edytorów. Po zmianach w selfhost/ (albo po `git pull`)
# wystarczy jedno polecenie.
#
#   ./update.sh               bootstrap + nowe ziarno + testy + podręcznik + instalacja
#   ./update.sh --pull        najpierw `git pull --ff-only`
#   ./update.sh --full        do tego testy z AddressSanitizerem (tests/asan.sh, kilka minut)
#   ./update.sh --no-install  bez instalacji (tylko selfhost/build/xore i ziarno)
#   ./update.sh --no-manual   bez budowania podręcznika (PDF)
#   ./update.sh --no-seed     bez zapisywania nowego ziarna
#   ./update.sh --prefix DIR  instalacja do DIR (jak ./install.sh --prefix)
#
# Kolejność:
#   1. ./bootstrap.sh --update-seed   stare ziarno → stage1 (nowe źródła) → stage2 = stage1,
#                                     nowe ziarno bootstrap/seed/xore.xrb z tej wersji
#   2. tests/run.sh --bootstrap       wszystkie testy + kompilator odtwarza sam siebie
#   3. tests/asan.sh                  (z --full) testy na kompilatorze z ASan
#   4. docs/manual/build.sh           przykłady z podręcznika + docs/xore-manual.pdf
#   5. ./install.sh --skip-bootstrap  kompilator do PATH, biblioteki, manual, wtyczki
#
# Błąd w którymkolwiek kroku przerywa aktualizację; zainstalowana wersja zostaje wtedy stara.

set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO"
PULL=0
FULL=0
INSTALL=1
MANUAL=1
SEED=1
INSTALL_ARGS=()

usage() { sed -n '2,23p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; }

while [ $# -gt 0 ]; do
    case "$1" in
        --pull) PULL=1 ;;
        --full) FULL=1 ;;
        --no-install) INSTALL=0 ;;
        --no-manual) MANUAL=0 ;;
        --no-seed) SEED=0 ;;
        --prefix) INSTALL_ARGS+=(--prefix "${2:?--prefix needs a directory}"); shift ;;
        --prefix=*) INSTALL_ARGS+=("$1") ;;
        -h|--help) usage; exit 0 ;;
        *) echo "unknown option: $1" >&2; usage >&2; exit 1 ;;
    esac
    shift
done

step() { printf '\033[1;35m%12s\033[0m %s\n' "$1" "$2"; }
has() { command -v "$1" >/dev/null 2>&1; }
started=$(date +%s)

if [ "$PULL" = 1 ]; then
    step Pulling "git pull --ff-only"
    git pull --ff-only
fi

# 1. kompilator: ziarno → stage1 → stage2, sprawdzenie stage1 = stage2
if [ "$SEED" = 1 ]; then
    step Bootstrap "seed -> stage1 -> stage2 = stage1, then a new seed"
    ./bootstrap.sh --update-seed
else
    step Bootstrap "seed -> stage1 -> stage2 = stage1"
    ./bootstrap.sh
fi
COMPILER="$REPO/selfhost/build/xore"
step Built "$("$COMPILER" --version)"

# 2. testy
step Testing "tests/run.sh --bootstrap"
XORE="$COMPILER" tests/run.sh --bootstrap

if [ "$FULL" = 1 ]; then
    step Testing "tests/asan.sh (AddressSanitizer)"
    XORE="$COMPILER" tests/asan.sh
fi

# 3. podręcznik
if [ "$MANUAL" = 1 ]; then
    if python3 -c 'import cairo, gi' 2>/dev/null; then
        step Manual "docs/manual/build.sh -> docs/xore-manual.pdf"
        XORE="$COMPILER" docs/manual/build.sh
    else
        step Skipped "manual PDF (needs python3 with pycairo and PyGObject); checking its examples only"
        XORE="$COMPILER" python3 docs/manual/check_examples.py docs/manual/manual.md
    fi
fi

# 4. instalacja (kompilator, biblioteki, manual, wtyczki)
if [ "$INSTALL" = 1 ]; then
    step Installing "./install.sh --skip-bootstrap ${INSTALL_ARGS[*]:-}"
    ./install.sh --skip-bootstrap "${INSTALL_ARGS[@]}"
fi

has fasm || printf '\033[1;33mnote:\033[0m %s\n' "\`fasm\` not found: module-level \`fasm { }\` blocks need it (package fasm)"
step Finished "update in $(( $(date +%s) - started ))s"
