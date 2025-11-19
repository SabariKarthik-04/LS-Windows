@echo off
echo ======================================
echo   Building LS-Windows Installer (WiX)
echo ======================================

rem Check WiX build tool
where wix >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: WiX v4 is not installed or not added to PATH.
    echo Download from: https://wixtoolset.org/releases/
    exit /b 1
)

rem Move to project root
cd ..

rem Ensure build folder exists
if not exist build (
    mkdir build
)

rem Build MSI
wix build Installer\LSWindowsInstaller.wxs -o build\LS-Windows.msi

if %errorlevel% neq 0 (
    echo Build FAILED!
    exit /b 1
)

echo Build succeeded!
echo Output: build\LS-Windows.msi
