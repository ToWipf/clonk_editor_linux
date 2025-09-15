#!/bin/bash

export DISPLAY=:0
export WINEPREFIX=/home/wineuser/.wine
export WINEARCH=win64

# Nur wenn vcrun2015 noch nicht installiert ist
if [ ! -f "$WINEPREFIX/drive_c/windows/system32/ucrtbase.dll" ]; then
    echo "Installing vcrun2015..."
    xvfb-run winetricks -q vcrun2015
fi

# Starte den Editor
echo "Launching Clonk Editor..."
wine /opt/clonk.exe
