@echo off

:launcher
cls
ECHO [1;37m[44mษออออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Chunck Yeager's Air Combat Launcher           บ
ECHO บ                                                บ
ECHO ฬออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [1] Run Chuck Yeager's Air Combat             บ
ECHO บ                                                บ
ECHO ฬอ Mod ออออออออออออออออออออออออออออออออออออออออออน
if exist ".\tsr" ECHO บ  [2] Run throttle setup                        บ
ECHO บ                                                บ
ECHO ฬออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [3] Return to DOSBox                          บ
ECHO บ  [4] Close DOSBox                              บ
ECHO บ                                                บ
ECHO ศออออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c1234 /s Which option do you want to run? [1-4]: /n 
if errorlevel 4 goto bye
if errorlevel 3 goto dosbox
if errorlevel 2 goto setup
if errorlevel 1 goto game

:game
@echo off
cls
cd combat
rem CHange parameters here
yeager high blaster large joystick
cd ..
goto launcher

:setup
@echo off
cls
cd tsr
cyac_2ja
cd ..
goto launcher

:bye
@echo off
exit

:dosbox
@echo off
c:
cd c:\
@echo on