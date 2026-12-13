@echo off
if exist "c:\windows" set path=%path%;c:\windows;
c:
cd c:\
cls
goto launcher

:launcher
cls
ECHO [1;37m[44mษอออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Fleet Defender Launcher                      บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
if exist "c:\mps\f14gold\f14.exe" ECHO บ  [1] Fleet Defender GOLD                      บ
if exist "c:\f14.exe" ECHO บ  [1] Fleet Defender GOLD                      บ
if exist "c:\f14\f14.exe" if exist "c:\f14\campaign\ck1.cmp" ECHO บ  [1] Fleet Defender & Scenario                บ
if exist "c:\f14\f14.exe" if not exist "c:\f14\campaign\ck1.cmp" ECHO บ  [1] Fleet Defender                           บ
if exist "c:\mps\f14gold\f14juke.exe" ECHO บ  [2] Fleet Defender Jukebox                   บ
if exist "c:\f14\f14juke.exe" ECHO บ  [2] Fleet Defender Jukebox                   บ
if exist "c:\f14juke.exe" ECHO บ  [2] Fleet Defender Jukebox                   บ
if not exist "c:\mps\f14gold" ECHO บ  [3] Sound Settings                           บ
if exist "c:\windows" ECHO บ  [4] Run Windows (Videos & Sound settings)    บ
ECHO บ                                               บ
ECHO ฬอ MIDI ออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [P] Port devices (e.g. VirtualMidiSynth)     บ
ECHO บ  [M] MT32/CM32L                               บ
ECHO บ  [F] FluidSynth                               บ
ECHO บ  [S] Sound Canvas                             บ
ECHO บ                                               บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [5] Return to DOSBox                         บ
ECHO บ  [6] Close DOSBox                             บ
ECHO บ                                               บ
ECHO ศอออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c123456pmfs /s Select an option: /n 
if errorlevel 10 goto soundcanvas
if errorlevel 9 goto fluidsynth
if errorlevel 8 goto mt32
if errorlevel 7 goto port
if errorlevel 6 goto bye
if errorlevel 5 goto dosbox
if errorlevel 4 goto windows
if errorlevel 3 goto setup
if errorlevel 2 goto juke
if errorlevel 1 goto game

:game
cls
rem Fleet Defender Gold
if exist "c:\mps\f14gold\f14.exe" cd c:\mps\f14gold
rem Fleet Defender & Scenario default
if exist "c:\f14\f14.exe" cd c:\f14
rem Digital release
if exist "c:\f14.exe" cd c:\
f14
rem return to root folder
cd c:\
goto launcher

:juke
cls
rem Fleet Defender Gold
if exist "c:\mps\f14gold\f14juke.exe" cd c:\mps\f14gold
rem Fleet Defender & Scenario default
if exist "c:\f14\f14juke.exe" cd c:\f14
rem Digital release
if exist "c:\f14juke.exe" cd c:\
f14juke
cd c:\
goto launcher

:setup
cls
rem Fleet Defender Gold install.exe cannot run in DOS
rem Fleet Defender & Scenario default
if exist "c:\f14\install.exe" cd c:\f14
rem Digital release
if exist "c:\install.exe" cd c:\
install.exe
cd c:\
goto launcher

:windows
cls
rem Windows installed?
if exist "c:\windows" (
	c:
	cd c:\
	win
)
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

:mt32
cls
config -set midi mididevice=mt32
ECHO [1;37m[44mษอออออออออออออออออป
ECHO บ  MT32 selected  บ
ECHO ศอออออออออออออออออผ[0m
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