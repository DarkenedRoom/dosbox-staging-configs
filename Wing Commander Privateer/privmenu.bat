@echo off
c:
cls
goto launcher

:launcher
cls
ECHO [1;37m[44mษอออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Wing Commander: Privateer Launcher           บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [1] Run Privateer                            บ
ECHO บ  [2] Run Privateer: Righteous Fire            บ
ECHO บ  [3] Run setup                                บ
ECHO บ                                               บ
ECHO ฬอ MIDI ออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [4] Port devices (e.g. VirtualMidiSynth)     บ
ECHO บ  [5] FluidSynth                               บ
ECHO บ  [6] Sound Canvas (WaveBlaster)               บ
ECHO บ                                               บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [7] Return to DOSBox                         บ
ECHO บ  [8] Close DOSBox                             บ
ECHO บ                                               บ
ECHO ศอออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c12345678 /s Select an option: /n 
if errorlevel 8 goto bye
if errorlevel 7 goto dosbox
if errorlevel 5 goto soundcanvas
if errorlevel 5 goto fluidsynth
if errorlevel 4 goto port
if errorlevel 3 goto setup
if errorlevel 2 goto rf
if errorlevel 1 goto priv

:priv
cls
priv.exe
goto launcher

:rf
cls
priv.exe r
goto launcher

:setup
cls
install.exe
goto launcher

:port
cls
mixer /listmidi
choice /c012 /s Select a port device: /n 
if errorlevel 0 config -set midi midiconfig=0
if errorlevel 1 config -set midi midiconfig=1
if errorlevel 2 config -set midi midiconfig=2
cls
config -set midi mididevice=port
ECHO [1;37m[44mษออออออออออออออออออออออออป
ECHO บ  Port device selected  บ
ECHO ศออออออออออออออออออออออออผ[0m
pause
goto launcher

:fluidsynth
cls
config -set midi mididevice=fluidsynth
ECHO [1;37m[44mษอออออออออออออออออออออออป
ECHO บ  FluidSynth selected  บ
ECHO ศอออออออออออออออออออออออผ[0m
pause
goto launcher

:soundcanvas
cls
config -set midi mididevice=soundcanvas
ECHO [1;37m[44mษอออออออออออออออออออออออออป
ECHO บ  Sound Canvas selected  บ
ECHO ศอออออออออออออออออออออออออผ[0m
pause
goto launcher

:bye
exit

:dosbox
c:
cd c:\