@echo off
c:
cd c:\
cls
goto launcher

:launcher
cls
ECHO [1;37m[44mษอออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Jet Fighter III Launcher                     บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [1] Run Jet Fighter III                      บ
ECHO บ  [2] Run setup                                บ
ECHO บ  [3] Run mission editor                       บ
ECHO บ  [4] View release notes                       บ
ECHO บ  [5] View update release notes                บ
ECHO บ                                               บ
ECHO ฬอ MIDI ออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [P] Port devices (e.g. VirtualMidiSynth)     บ
ECHO บ  [F] FluidSynth                               บ
ECHO บ  [S] Sound Canvas                             บ
ECHO บ                                               บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [6] Return to DOSBox                         บ
ECHO บ  [7] Close DOSBox                             บ
ECHO บ                                               บ
ECHO ศอออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c1234567pfs /s Select an option: /n 
if errorlevel 10 goto soundcanvas
if errorlevel 9 goto fluidsynth
if errorlevel 8 goto port
if errorlevel 7 goto bye
if errorlevel 6 goto dosbox
if errorlevel 5 goto update
if errorlevel 4 goto readme
if errorlevel 3 goto editor
if errorlevel 2 goto setup
if errorlevel 1 goto game

:game
cls
cd jf3
jf3.exe
cd c:\
goto launcher

:setup
cls
config -set cpu cpu_cycles_protected=10000
cd jf3
call config.bat
cd c:\
config -set cpu cpu_cycles_protected=max
goto launcher

:editor
cls
cd jf3
jf3edit.exe
cd c:\
goto launcher

:readme
cls
cd jf3
more readme.txt
pause
cd c:\
goto launcher

:update
cls
cd jf3
more jf3updt3.txt
pause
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