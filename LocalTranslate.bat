@echo off
:: LocalTranslate - Offline Machine Translation Launcher (Windows/WSL)
:: This script opens LibreTranslate on http://localhost:5100
:: Source: lib/LibreTranslate (submodule)
start "" "http://localhost:5100"
wsl -e bash -c "source ~/miniconda3/etc/profile.d/conda.sh && conda activate localtranslate && libretranslate --port 5100"
