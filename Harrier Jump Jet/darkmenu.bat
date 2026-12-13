@echo off
goto launcher

:launcher
cls
ECHO [1;37m[44mษอออออออออ Harrier Jump Jet ออออออออออป
ECHO บ                                     บ
ECHO บ [1] Run with intro                  บ
ECHO บ [2] Run without intro               บ
ECHO ฬอออออออออออออออออออออออออออออออออออออน
ECHO บ [3] Change hardware settings        บ
ECHO ฬอออออออออออออออออออออออออออออออออออออน
ECHO บ [4] Return to DOSBox                บ
ECHO บ [5] Close DOSBox                    บ
ECHO บ                                     บ
ECHO ศอออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c12345 /s Choose option [1-5]: /n 
if errorlevel 5 goto exit
if errorlevel 4 goto close
if errorlevel 3 goto setup
if errorlevel 2 goto nointro
if errorlevel 1 goto intro

:intro
@echo off
cd mps/harrier
call harrier.bat
cd /
goto launcher

:nointro
@echo off
cd mps/harrier
call small.bat
cd /
goto launcher

:setup
@echo off
cd mps/harrier
install
cd /
goto launcher

:exit
exit

:close
cd c:\
@echo on