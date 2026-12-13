@echo off
c:
cls
goto launcher

:launcher
cls
ECHO [1;37m[44mษอออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Strike Commander Launcher                    บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [1] Run Strike Commander                     บ
ECHO บ  [2] Run setup                                บ
ECHO บ  [3] View release notes                       บ
ECHO บ  [4] View help notes                          บ
ECHO บ                                               บ
ECHO ฬอ MIDI ออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [5] MT32/CM32L                               บ
ECHO บ  [6] Port devices (e.g. VirtualMidiSynth)     บ
ECHO บ  [7] FluidSynth                               บ
ECHO บ                                               บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [8] Return to DOSBox                         บ
ECHO บ  [9] Close DOSBox                             บ
ECHO บ                                               บ
ECHO ศอออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c1234567890 /s Select an option: /n 
if errorlevel 9 goto bye
if errorlevel 8 goto dosbox
if errorlevel 7 goto fluidsynth
if errorlevel 6 goto port
if errorlevel 5 goto mt32
if errorlevel 4 goto help
if errorlevel 3 goto readme
if errorlevel 2 goto setup
if errorlevel 1 goto game

:game
cls
sccd.exe
pause
goto launcher

:setup
cls
install.exe
goto launcher

:readme
cls
more readme.txt
pause
goto launcher

:help
cls
more "d:\help.txt"
pause
goto launcher

:mt32
cls
config -set midi mididevice=mt32
ECHO [1;37m[44mษอออออออออออออออออป
ECHO บ  MT32 selected  บ
ECHO ศอออออออออออออออออผ[0m
pause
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