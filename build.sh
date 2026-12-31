#!/bin/sh
set -eu
if command -v blood >/dev/null 2>&1; then
    BLOOD_BIN=$(command -v blood)
else
    BLOOD_BIN="$HOME/.blood/bin/blood"
fi
if [ ! -x "$BLOOD_BIN" ]; then
    echo 'blood compiler is required' >&2
    exit 127
fi
mkdir -p build
"$BLOOD_BIN" build --release -o build/autojump
