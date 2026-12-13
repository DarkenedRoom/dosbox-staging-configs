@echo off
c:
cd c:\
cls
goto launcher

:launcher
cls
ECHO [1;37m[44mษอออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Tornado Launcher                             บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [1] Run Tornado                              บ
ECHO บ  [2] Run setup                                บ
ECHO บ  [3] View release notes                       บ
ECHO บ                                               บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [4] Return to DOSBox                         บ
ECHO บ  [5] Close DOSBox                             บ
ECHO บ                                               บ
ECHO ศอออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c1234567 /s Select an option: /n 
if errorlevel 5 goto bye
if errorlevel 4 goto dosbox
if errorlevel 3 goto readme
if errorlevel 2 goto setup
if errorlevel 1 goto game

:game
cls
call go.bat
pause
cd c:\
goto launcher

:setup
cls
cd tornado.cd
setup.exe
cd c:\
goto launcher

:readme
cls
call readme.bat
pause
cd c:\
goto launcher

:bye
exit

:dosbox
c:
cd c:\