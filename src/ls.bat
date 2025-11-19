@echo off
setlocal enabledelayedexpansion

REM ===============================
REM Determine directory to list
REM ===============================
if "%~1"=="" (
    set "CURDIR=%CD%"
) else (
    set "CURDIR=%~1"
)

REM Header
echo Listing files in: %CURDIR%
echo.
echo Type       Size       Name
echo ----------------------------

REM ===============================
REM Loop through files and directories
REM ===============================
for /f "delims=" %%f in ('dir "%CURDIR%" /b /a') do (
    set "fname=%%f"
    set "fullpath=%CURDIR%\%%f"

    REM Check if directory
    if exist "!fullpath!\" (
        set "perms=<DIR>"
        set "size=-"
        set "fname=!fname!"
    ) else (
        set "perms=FILE"
        for %%s in ("!fullpath!") do set "rawsize=%%~zs"

        REM Convert size to human-readable format with 1 decimal
        if !rawsize! LSS 1024 (
            set "size=!rawsize!B"
        ) else if !rawsize! LSS 1048576 (
            set /a "KB=!rawsize!*10/1024"
            set /a "dec=KB %% 10"
            set /a "int=KB / 10"
            set "size=!int!.!dec!KB"
        ) else (
            set /a "MB=!rawsize!*10/1048576"
            set /a "dec=MB %% 10"
            set /a "int=MB / 10"
            set "size=!int!.!dec!MB"
        )
    )

    REM Pad Type column to 10
    call :PadRight "!perms!" 10 paddedPerm

    REM Pad Size column to 10
    call :PadRight "!size!" 10 paddedSize

    REM Print line: Type | Size | Name
    echo !paddedPerm!!paddedSize!!fname!
)

endlocal
exit /b

REM ===============================
REM Subroutine to pad strings to the right
REM ===============================
:PadRight
setlocal
set "str=%~1"
set "width=%~2"
set "padded=%str%"
:loop
if "!padded:~%width%,1!"=="" (
    set "padded=!padded! "
    goto loop
)
endlocal & set "%~3=%padded%"
exit /b
