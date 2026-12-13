@echo off
c:
cd c:\
cls
goto launcher

:launcher
cls
ECHO [1;37m[44mษอออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Privateer 2: The Darkening Launcher          บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [1] Run Privateer 2: The Darkening           บ
ECHO บ  [2] Run sound setup                          บ
ECHO บ                                               บ
ECHO ฬอ MIDI ออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [3] Port devices (e.g. VirtualMidiSynth)     บ
ECHO บ  [4] FluidSynth                               บ
ECHO บ                                               บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [5] Return to DOSBox                         บ
ECHO บ  [6] Close DOSBox                             บ
ECHO บ                                               บ
ECHO ศอออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c123456 /s Select an option: /n 
if errorlevel 6 goto bye
if errorlevel 5 goto dosbox
if errorlevel 4 goto fluidsynth
if errorlevel 3 goto port
if errorlevel 2 goto setup
if errorlevel 1 goto game

:game
cls
cd dark
dark.exe
cd c:\
goto launcher

:setup
cls
cd dark
setsound.exe
cd c:\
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

:bye
exit

:dosbox
c:
cd c:\