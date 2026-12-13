@echo off
cd \
cls
:launcher
ECHO [1;37m[44mษอออออออออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  M1 Tank Platoon                                    บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ [1] Select Europe/Desert scenery and run            บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ [2] Run and select options                          บ
ECHO บ [3] Run with previous options                       บ
ECHO บ [4] Run with previous options & skip intro          บ
ECHO บ                                                     บ
ECHO บ 3 & 4 require options to have been set.             บ
ECHO บ 3 may skip intro if 4 was run previously.           บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ [5] Save backup roster                              บ
ECHO บ [6] Restore backup roster                           บ
ECHO ฬอออออออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ [7] Return to DOSBox                                บ
ECHO บ [8] Close DOSBox                                    บ
ECHO ศออออออออออออออออออออออออออออออออออออออ DarkenedRoom อผ[0m

choice /c12345678 /s [1;37mChoose option [1-8]:[0m /n 
if errorlevel 8 goto quit
if errorlevel 7 goto dos
if errorlevel 6 goto restore
if errorlevel 5 goto save
if errorlevel 4 goto tryskip
if errorlevel 3 goto tryoptions
if errorlevel 2 goto runtank
if errorlevel 1 goto trypalette

:trypalette
if exist "c:\tank\runme.bat" goto runme
if not exist "c:\tank\runme.bat" goto nopalette

:runme
cd tank
call runme.bat
cd \
goto launcher

:nopalette
cls
ECHO [1;31mCan't set scenery, Desert patch is missing![0m
goto launcher

:runtank
cd tank
tank.com
cd \
goto launcher

:tryoptions
if exist "c:\tank\opts" goto runoptions
if not exist "c:\tank\opts" goto nooptions

:runoptions
cd tank
tank.com /O
cd \
goto launcher

:nooptions
cls
ECHO [1;31mNo options set yet. Run and select options.[0m
goto launcher

:tryskip
if exist "c:\tank\opts" goto runskip
if not exist "c:\tank\opts" goto nooptions

:runskip
cd tank
tank.com /O /T
cd \
goto launcher

:save
IF EXIST "c:\tank\backup\roster" goto savexist
IF NOT EXIST "c:\tank\backup\roster" goto savey
:savexist
cls
choice /cyn /s [1;31mARE YOU SURE, THIS WILL OVERWRITE YOUR BACKUP ROSTER? [Y/N][0m /n
if errorlevel 2 goto saven
if errorlevel 1 goto savey
:saven
cls
ECHO [1;31mROSTER NOT SAVED[0m
goto launcher
:savey
IF NOT EXIST "c:\tank\backup" mkdir backup
copy "c:\tank\roster" "c:\tank\backup"
cls
ECHO [1;32mROSTER SAVED[0m
goto launcher

:restore
IF EXIST "c:\tank\backup\roster" goto filexist
IF NOT EXIST "c:\tank\backup\roster" goto nofile
:filexist
cls
choice /cyn /s [1;31mARE YOU SURE, THIS WILL OVERWRITE YOUR CURRENT ROSTER? [Y/N][0m /n
if errorlevel 2 goto restoren
if errorlevel 1 goto restorey
:restoren
cls
ECHO [1;31mROSTER NOT RESTORED[0m
goto launcher
:restorey
copy "c:\tank\backup\roster" "c:\tank"
cls 
ECHO [1;32mROSTER RESTORED[0m
goto launcher
:nofile
cls
ECHO [1;31mThere is no backup yet, make one first![0m
goto launcher

:quit
exit

:dos
cd \
cls