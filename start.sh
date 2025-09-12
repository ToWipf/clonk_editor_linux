#!/bin/bash

# Stelle sicher, dass DISPLAY gesetzt ist
#export DISPLAY=${DISPLAY:-:0}

# Installiere vcrun2015 nur, wenn es noch nicht installiert ist
#if [ ! -f "$WINEPREFIX/drive_c/windows/system32/ucrtbase.dll" ]; then
#    echo "Installing vcrun2015 via winetricks..."
#    winetricks -q vcrun2015
#fi

# Starte den Editor
echo "Starting Clonk Editor..."
wine /opt/Editor.exe
