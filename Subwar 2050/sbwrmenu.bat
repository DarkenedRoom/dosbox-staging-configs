@echo off
c:
cls
goto launcher

:launcher
cls
ECHO [1;37m[44mษอออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Subwar 2050 Launcher                         บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [1] English                                  บ
ECHO บ  [2] French                                   บ
ECHO บ  [3] German                                   บ
ECHO บ                                               บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [4] Run setup                                บ
ECHO บ                                               บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [5] Return to DOSBox                         บ
ECHO บ  [6] Close DOSBox                             บ
ECHO บ                                               บ
ECHO ศอออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c123456 /s Select an option: /n 
if errorlevel 6 goto exit
if errorlevel 5 goto dosbox
if errorlevel 4 goto setup
if errorlevel 3 goto german
if errorlevel 2 goto french
if errorlevel 1 goto english

:english
cls
intro
sw.exe
goto launcher

:french
cls
intro
sw_fr.exe
goto launcher

:german
cls
intro
sw_de.exe
goto launcher

:setup
cls
install
goto launcher

:exit
exit

:dosbox
c: