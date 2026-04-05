#!/bin/bash
# LocalTranslate - Offline Machine Translation Launcher
# Works on Linux (Ubuntu, Arch, etc.)
# Usage: ./LocalTranslate.sh

# Open browser in background (xdg-open works on most Linux distros)
# Falls back to firefox or librefox if xdg-open is unavailable
if command -v xdg-open &> /dev/null; then
    xdg-open http://localhost:5100 2>/dev/null &
elif command -v firefox &> /dev/null; then
    firefox http://localhost:5100 &
elif command -v librefox &> /dev/null; then
    librefox http://localhost:5100 &
else
    echo "Warning: No browser launcher found. Please open http://localhost:5100 manually."
fi

# Activate conda environment and start LibreTranslate on port 5100
eval "$(conda shell.bash hook)"
conda activate localtranslate
libretranslate --port 5100
