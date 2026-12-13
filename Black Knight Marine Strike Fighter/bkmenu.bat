@echo off

:launcher
cls
ECHO [1;37m[44mษออออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Black Knight: Marine Strike Fighter Launcher  บ
ECHO บ                                                บ
ECHO ฬออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [1] Run Black Knight: Marine Strike Fighter   บ
ECHO บ  [2] Run setup                                 บ
ECHO บ                                                บ
ECHO ฬอ Mod ออออออออออออออออออออออออออออออออออออออออออน
if not exist ".\unmod" ECHO บ  [3] Backup original files                     บ
if exist ".\unmod" ECHO บ  Unmodified files in UNMOD folder              บ
if exist ".\pwmod" ECHO บ  [4] Install PixelWings mod                    บ
if not exist ".\pwmod" ECHO บ  Unzip PixelWings mod into PWMOD folder        บ
if exist ".\unmod" ECHO บ  [5] Remove PixelWings mod                     บ
ECHO บ                                                บ
ECHO ฬออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [6] Return to DOSBox                          บ
ECHO บ  [7] Close DOSBox                              บ
ECHO บ                                                บ
ECHO ศออออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c1234567 /s Which option do you want to run? [1-6]: /n 
if errorlevel 7 goto bye
if errorlevel 6 goto dosbox
if errorlevel 5 goto unmod
if errorlevel 4 goto pwmod
if errorlevel 3 goto backup
if errorlevel 2 goto setup
if errorlevel 1 goto game

:game
@echo off
cls
cd bk
bk
cd ..
goto launcher

:setup
@echo off
cls
cd bk
setup
cd ..
goto launcher

:backup
if exist ".\unmod" goto launcher
if not exist ".\unmod" mkdir unmod
copy /y .\bk\colors.pal .\unmod
cls
ECHO [1;37m[44mษออออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Original files copied to UNMOD folder.        บ
ECHO ศออออออออออออออออออออออออออออออออออออออออออออออออผ[0m
pause
goto launcher

:unmod
if not exist ".\unmod" goto launcher
copy /y .\unmod\colors.pal .\bk
cls
ECHO [1;37m[44mษออออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Original files restored.                      บ
ECHO ศออออออออออออออออออออออออออออออออออออออออออออออออผ[0m
pause
goto launcher

:pwmod
if not exist "C:\pwmod" goto launcher
copy /y .\pwmod\colors.pal .\bk
cls
ECHO [1;37m[44mษออออออออออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Installed PixelWings Pallette Mod.                  บ
ECHO ศออออออออออออออออออออออออออออออออออออออออออออออออออออออผ[0m
pause
goto launcher

:bye
@echo off
exit

:dosbox
@echo off
c:
cd c:\
@echo on