@echo off
setlocal
cd /d "%~dp0"

echo.
echo [BLZOOM] Checking Python...
where python >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Python was not found. Install Python and enable "Add Python to PATH".
    pause
    exit /b 1
)

python --version
if errorlevel 1 (
    echo [ERROR] Python could not be started.
    pause
    exit /b 1
)

echo.
echo [BLZOOM] Installing dependencies...
python -m pip install --upgrade pip
if errorlevel 1 goto :error
python -m pip install -r requirements.txt
if errorlevel 1 goto :error

echo.
echo [BLZOOM] Building BLZOOM.exe...
python -m PyInstaller --noconfirm --clean --windowed --onefile --name BLZOOM --icon "assets\\blzoom.ico" --collect-all dxcam --collect-all cv2 --collect-all PySide6 blzoom.py
if errorlevel 1 goto :error

echo.
echo [SUCCESS] EXE created: dist\\BLZOOM.exe
pause
exit /b 0

:error
echo.
echo [ERROR] Build failed. Read the error above.
pause
exit /b 1
