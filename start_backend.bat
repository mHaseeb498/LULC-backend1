@echo off
echo ========================================
echo Starting LULC Backend Server
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python 3.8+ from https://www.python.org/
    pause
    exit /b 1
)

echo Installing dependencies...
pip install -r requirements.txt
if errorlevel 1 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo ========================================
echo Backend server starting...
echo ========================================
echo.
echo Your machine's IP addresses:
ipconfig | findstr /i "IPv4"
echo.
echo Use one of these IPs in the Flutter app
echo Example: http://192.168.1.100:5000
echo.
echo For Android Emulator use: http://10.0.2.2:5000
echo ========================================
echo.

python app.py
