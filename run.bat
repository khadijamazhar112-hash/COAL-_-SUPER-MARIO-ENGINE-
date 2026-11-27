@echo off
set DOSBOX="C:\Program Files (x86)\DOSBox-0.74\DOSBox.exe"

if exist %DOSBOX% (
    %DOSBOX% -conf "" -c "mount c \"%~dp0.\"" -c "c:" -c "cls" -c "mario.com"
) else (
    echo DOSBox not found at %DOSBOX%.
    echo Please make sure DOSBox is installed or run it manually.
    pause
)
