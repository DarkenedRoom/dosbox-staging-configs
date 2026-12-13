@echo off
config -set expand_shell_variable=on
if exist "c:\mps\gs2000cd" set gs2k=c:\mps\gs2000cd
if exist "c:\mps\gs2000" set gs2k=c:\mps\gs2000
if exist "c:\gs2000" set gs2k=c:\gs2000

:launcher
cls
ECHO [1;37m[44mษออออออออออออออออออออออออออออออออออออออออออออออออป
ECHO บ  Gunship 2000 Launcher                         บ
ECHO บ                                                บ
ECHO ฬออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [1] Gunship 2000                              บ
ECHO บ  [2] Run setup                                 บ
ECHO บ  [3] View release notes                        บ
ECHO บ  [4] View hints                                บ
ECHO บ                                                บ
ECHO ฬออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [5] Return to DOSBox                          บ
ECHO บ  [6] Close DOSBox                              บ
ECHO บ                                                บ
ECHO ศออออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c123456 /s Select an option? [1-6]: /n 
if errorlevel 6 goto bye
if errorlevel 5 goto dosbox
if errorlevel 4 goto hints
if errorlevel 3 goto release
if errorlevel 2 goto setup
if errorlevel 1 goto game

:game
@echo off
cls
cd %gs2k%
gs2000
cd \
goto launcher

:setup
@echo off
cls
cd %gs2k%
setup
cd \
goto launcher

:release
cd %gs2k%
more read.me
pause
cd \
goto launcher

:hints
cd %gs2k%
more gs2khint.txt
pause
cd \
goto launcher

:bye
@echo off
exit

:dosbox
@echo off
config -set expand_shell_variable=auto
c:
cd \
@echo on