@echo off
setlocal enabledelayedexpansion

:: ==========================================
:: 1. Automatically Set Source and Output
:: ==========================================
set "SOURCE=%~dp0"
if "%SOURCE:~-1%"=="\" set "SOURCE=%SOURCE:~0,-1%"
set "OUTPUT_FILE=%SOURCE%\project_structure.txt"

:: Clear previous output file
type nul > "%OUTPUT_FILE%"

echo Scanning current folder structure (Files + Folders)...
echo Excluding folders: bin, .vscode, node_modules, obj
echo.

:: Write the root folder name
echo %SOURCE% >> "%OUTPUT_FILE%"

:: ==========================================
:: 2. Call Recursive Function
:: ==========================================
pushd "%SOURCE%"
call :BuildTree "" 0
popd

echo.
echo Success! Structure saved to structure.txt
pause
exit /b

:: ==========================================
:: Function: BuildTree
:: ==========================================
:BuildTree
setlocal
set "CURRENT_PATH=%~1"
set "DEPTH=%~2"

pushd "%CURRENT_PATH%"

:: --- PART 1: List Files ---
for %%F in (*) do (
    set "FILE_NAME=%%F"
    if /I not "!FILE_NAME!"=="structure.txt" (
        call :PrintLine "!FILE_NAME!" %DEPTH%
    )
)

:: --- PART 2: List and Recurse Folders ---
for /d %%D in (*) do (
    set "FOLDER_NAME=%%D"
    
    :: Check Exclusions
    set "EXCLUDE=0"
    if /I "!FOLDER_NAME!"=="bin" set "EXCLUDE=1"
    if /I "!FOLDER_NAME!"==".vscode" set "EXCLUDE=1"
    if /I "!FOLDER_NAME!"=="node_modules" set "EXCLUDE=1"
    if /I "!FOLDER_NAME!"=="obj" set "EXCLUDE=1"
    if /I "!FOLDER_NAME!"=="publish" set "EXCLUDE=1"
    if /I "!FOLDER_NAME!"=="dist" set "EXCLUDE=1"
	if /I "!FOLDER_NAME!"==".angular" set "EXCLUDE=1" 

    if "!EXCLUDE!"=="0" (
        call :PrintLine "!FOLDER_NAME!" %DEPTH%
        
        set /a "NEXT_DEPTH=DEPTH+1"
        call :BuildTree "%%D" !NEXT_DEPTH!
    )
)

popd
endlocal
goto :eof

:: ==========================================
:: Function: PrintLine
:: ==========================================
:PrintLine
setlocal
set "NAME=%~1"
set "LVL=%~2"
set "INDENT="

:: Build indentation string
for /L %%i in (1,1,%LVL%) do set "INDENT=!INDENT!    "

echo !INDENT!+--- !NAME! >> "%OUTPUT_FILE%"
endlocal
goto :eof