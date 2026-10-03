@echo off
setlocal

haxelib git hxpkg https://github.com/ADA-Funni/hxpkg add-hmm-compatibility
haxelib run hxpkg install

echo Config ready
echo Do you want to compile? (Y/N)
set /p respuesta=

if /i "%respuesta%"=="Y" (
    echo Compiling... This can take a while
    lime test windows -debug
    pause
) else if /i "%respuesta%"=="N" (
    echo Exiting...
) else (
    echo Invalid Answer
)