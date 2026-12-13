@echo off
c:
cd c:\
cls
goto launcher

:launcher
cls
ECHO [1;37m[44mษอออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  TFX Launcher                                 บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [1] Run TFX                                  บ
ECHO บ  [2] Run setup                                บ
ECHO บ  [3] View release notes                       บ
ECHO บ                                               บ
ECHO ฬอ MIDI ออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [4] MT32/CM32L                               บ
ECHO บ  [S] Sound Canvas                             บ
ECHO บ                                               บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [6] Return to DOSBox                         บ
ECHO บ  [7] Close DOSBox                             บ
ECHO บ                                               บ
ECHO ศอออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c1234567 /s Select an option: /n 

if errorlevel 7 goto bye
if errorlevel 6 goto dosbox
if errorlevel 5 goto soundcanvas
if errorlevel 4 goto mt32
if errorlevel 3 goto readme
if errorlevel 2 goto setup
if errorlevel 1 goto game

:game
cls
cd tfx
call tfx.bat
cd c:\
goto launcher

:setup
cls
cd tfx
config.exe
cd c:\
goto launcher

:readme
cls
cd tfx
more readme.txt
pause
cd c:\
goto launcher

:mt32
cls
config -set midi mididevice=mt32
ECHO [1;37m[44mษอออออออออออออออออป
ECHO บ  MT32 selected  บ
ECHO ศอออออออออออออออออผ[0m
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