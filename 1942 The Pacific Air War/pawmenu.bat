@echo off

:launcher
cls
ECHO [1;37m[44mษออออออออออออออออออออออออออออออออออออออออออออออออป

if not exist "\mps\pawgold\NUL" ECHO บ  1942: The Pacific Air War Launcher            บ
if exist "\mps\pawgold\NUL" ECHO บ  1942: The Pacific Air War Gold Launcher       บ

ECHO บ                                                บ
ECHO ฬออออออออออออออออออออออออออออออออออออออออออออออออน

if not exist "\mps\pawgold\NUL"  ECHO บ  [1] Run 1942: The Pacific Air War             บ
if exist "\mps\pawgold\NUL" ECHO บ  [1] Run 1942: The Pacific Air War Gold        บ

if not exist "\windows\NUL" ECHO บ  [2] Run Setup                                 บ
if exist "\windows\NUL" ECHO บ  [3] Run Windows                               บ

if exist "\mps\1942\readme.now" ECHO บ  [4] View ISA & Setup release notes            บ
if exist "\mps\pawgold\readme.now" ECHO บ  [4] View ISA & Setup release notes            บ

if exist "\mps\1942\readme.txt" ECHO บ  [5] View Version 1.4 release notes            บ
if exist "\mps\pawgold\readme.txt" ECHO บ  [5] View CD release notes                     บ
if exist "\readme.txt" ECHO บ  [5] View release notes                        บ

if exist "\mps\pawgold\readme2.txt" ECHO บ  [6] View additional release notes             บ

if exist "\mps\1942\1942faq.txt" ECHO บ  [7] View FAQ                                  บ

if exist "\mps\1942\paw15b.txt" ECHO บ  [8] View Version 1.5 release notes            บ
if exist "\mps\pawgold\paw15b.txt" ECHO บ  [8] View Version 1.5 release notes            บ
if exist "\paw15b.txt" ECHO บ  [8] View Version 1.5 release notes            บ

ECHO บ                                                บ
ECHO ฬอ Midi อออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [M] Use Roland MT32/CM32L                     บ
ECHO บ  [P] Use port device (e.g. VirtualMIDISynth)   บ
ECHO บ  [F] Use FluidSynth                            บ
ECHO บ  [S] Use Sound Canvas                          บ
ECHO บ                                                บ
ECHO ฬออออออออออออออออออออออออออออออออออออออออออออออออน
ECHO บ  [9] Return to DOSBox                          บ
ECHO บ  [0] Close DOSBox                              บ
ECHO บ                                                บ
ECHO ศออออออออออออออออออออออออออออออออ DarkenedRoom ออผ[0m

choice /c1234567890mpfs /s Please select an option /n 
if errorlevel 14 goto soundcanvas
if errorlevel 13 goto fluidsynth
if errorlevel 12 goto port
if errorlevel 11 goto mt32

if errorlevel 10 goto bye
if errorlevel 9 goto dosbox

if errorlevel 8 goto readme15
if errorlevel 7 goto faq
if errorlevel 6 goto readme2
if errorlevel 5 goto readme
if errorlevel 4 goto readmenow

if errorlevel 3 goto windows
if errorlevel 2 goto setup
if errorlevel 1 goto game

:game
cls
if exist "\mps\NUL" cd \mps
if exist "\mps\pawgold\NUL" cd \mps\pawgold
if exist ".\1942.exe" 1942.exe
if not exist ".\1942.exe" call 1942.bat
cd \
goto launcher

:setup
cls
if exist "\mps\1942\NUL" cd \mps\1942
if exist "\mps\pawgold\NUL" cd \mps\pawgold
if exist ".\setup.exe" setup.exe
if not exist ".\setup.exe" install.exe
cd \
goto launcher

:windows
cls
if exist "\windows\NUL" win
cd \
goto launcher

:readmenow
if exist "\mps\1942\NUL" cd \mps\1942
if exist "\mps\pawgold\NUL" cd \mps\pawgold
if exist ".\readme.now" more readme.now
pause
cd \
goto launcher

:readme
if exist "\mps\1942\NUL" cd \mps\1942
if exist "\mps\pawgold\NUL" cd \mps\pawgold
if exist ".\readme.txt" more readme.txt
pause
cd \
goto launcher

:readme2
if exist "\mps\pawgold\NUL" cd \mps\pawgold
if exist ".\readme2.txt" more readme2.txt
pause
cd \
goto launcher

:faq
if exist "\mps\1942\NUL" cd \mps\1942
if exist "\mps\pawgold\NUL" cd \mps\pawgold
if exist ".\1942faq.txt" more 1942faq.txt
pause
cd \
goto launcher

:readme15
if exist "\mps\1942\NUL" cd \mps\1942
if exist "\mps\pawgold\NUL" cd \mps\pawgold
if exist ".\paw15b.txt" more paw15b.txt
pause
cd \
goto launcher

:mt32
cls
config -set midi mididevice=mt32
ECHO [1;37m[44mษอออออออออออออออออออออออป
ECHO บ  MT32/CM32L selected  บ
ECHO ศอออออออออออออออออออออออผ[0m
pause
goto launcher

:port
cls
mixer /listmidi
choice /c01234 /s Select a port device: /n 
if errorlevel 5 config -set midi midiconfig=4
if errorlevel 4 config -set midi midiconfig=3
if errorlevel 3 config -set midi midiconfig=2
if errorlevel 2 config -set midi midiconfig=1
if errorlevel 1 config -set midi midiconfig=0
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
@echo off
exit

:dosbox
@echo off
c:
cd \
@echo on