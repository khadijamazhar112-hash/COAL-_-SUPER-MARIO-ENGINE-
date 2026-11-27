@echo off
set DOSBOX="C:\Program Files (x86)\DOSBox-0.74\DOSBox.exe"
if exist %DOSBOX% (
    %DOSBOX% -conf "" -c "mount c \"%~dp0.\"" -c "c:" -c "cycles max" -c "make.bat" -c "exit"
) else (
    echo DOSBox not found at %DOSBOX%.
)
