@echo off

:launcher
cls
ECHO [1;37m[44mษอออออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ Wing Commander III: Heart of the Tiger Launcher บ
ECHO บ                                                 บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [1] Run Wing Commander III: Heart of the Tiger บ
ECHO บ  [2] Run setup and view release notes           บ
ECHO บ                                                 บ
ECHO ฬอ Midi ออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [M] Use Roland MT32/CM32L                      บ
ECHO บ  [P] Use port device (e.g. VirtualMIDISynth)    บ
ECHO บ  [F] Use FluidSynth                             บ
ECHO บ  [S] Use Sound Canvas                           บ
ECHO บ                                                 บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [3] Return to DOSBox                           บ
ECHO บ  [4] Close DOSBox                               บ
ECHO บ                                                 บ
ECHO ศอออออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c1234mpfs /s Please select an option /n 
if errorlevel 8 goto soundcanvas
if errorlevel 7 goto fluidsynth
if errorlevel 6 goto port
if errorlevel 5 goto mt32
if errorlevel 4 goto bye
if errorlevel 3 goto dosbox
if errorlevel 2 goto setup
if errorlevel 1 goto game

:game
cls
d:
cd \
wc3.exe
pause
c:
cd \
goto launcher

:setup
cls
d:
cd \
wc3.exe -i
c:
cd \
goto launcher

:mt32
cls
config -set midi mididevice=mt32
ECHO [1;37m[44mษอออออออออออออออออออออออป
ECHO บ  MT32/CM32L selected  บ
ECHO ศอออออออออออออออออออออออผ[0m
pause
goto launcher

:port
cls
mixer /listmidi
choice /c01234 /s Select a port device: /n 
if errorlevel 5 config -set midi midiconfig=4
if errorlevel 4 config -set midi midiconfig=3
if errorlevel 3 config -set midi midiconfig=2
if errorlevel 2 config -set midi midiconfig=1
if errorlevel 1 config -set midi midiconfig=0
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
@echo off
exit

:dosbox
@echo off
c:
cd \
@echo on