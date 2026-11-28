@echo off
echo ==========================================
echo    Kisan Mitra - Agricultural Platform
echo    Complete Setup and Server Start Script
echo ==========================================
echo.

REM Check if Python is installed
echo [1/8] Checking Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python 3.8 or higher from https://python.org
    pause
    exit /b 1
)

REM Display Python version
for /f "tokens=2" %%i in ('python --version') do set PYTHON_VERSION=%%i
echo ✓ Python %PYTHON_VERSION% found

REM Check Python version (minimum 3.8)
for /f "tokens=1,2 delims=." %%a in ("%PYTHON_VERSION%") do (
    if %%a LSS 3 (
        echo ERROR: Python version must be 3.8 or higher
        echo Current version: %PYTHON_VERSION%
        pause
        exit /b 1
    )
    if %%a EQU 3 if %%b LSS 8 (
        echo ERROR: Python version must be 3.8 or higher
        echo Current version: %PYTHON_VERSION%
        pause
        exit /b 1
    )
)

echo [2/8] Setting up virtual environment...
REM Remove existing virtual environment if it exists
if exist venv (
    echo Removing existing virtual environment...
    rmdir /s /q venv
)

REM Create new virtual environment
echo Creating fresh virtual environment...
python -m venv venv
if errorlevel 1 (
    echo ERROR: Failed to create virtual environment
    pause
    exit /b 1
)
echo ✓ Virtual environment created successfully

echo [3/8] Activating virtual environment...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo ERROR: Failed to activate virtual environment
    pause
    exit /b 1
)
echo ✓ Virtual environment activated

echo [4/8] Upgrading pip and installing requirements...
echo Upgrading pip to latest version...
echo ==========================================
python -m pip install --upgrade pip
if errorlevel 1 (
    echo WARNING: Failed to upgrade pip, continuing anyway...
) else (
    echo ✓ Pip upgraded successfully
)

echo.
echo ==========================================
echo Installing project dependencies...
echo This may take a few minutes depending on your internet connection
echo ==========================================
echo.
pip install -r requirements.txt --verbose
if errorlevel 1 (
    echo.
    echo ==========================================
    echo ERROR: Failed to install dependencies
    echo Please check your internet connection and try again
    echo ==========================================
    pause
    exit /b 1
)
echo.
echo ==========================================
echo ✓ All dependencies installed successfully
echo ==========================================

echo [5/8] Setting up database...
echo Creating migration files...
python manage.py makemigrations
if errorlevel 1 (
    echo ERROR: Failed to create migrations
    pause
    exit /b 1
)

echo Applying database migrations...
python manage.py migrate
if errorlevel 1 (
    echo ERROR: Failed to apply migrations
    pause
    exit /b 1
)
echo ✓ Database setup completed

echo [6/8] Collecting static files...
python manage.py collectstatic --noinput --clear
if errorlevel 1 (
    echo WARNING: Failed to collect static files, continuing anyway...
) else (
    echo ✓ Static files collected successfully
)

echo [7/8] Creating superuser (optional)...
echo.
set /p CREATE_SUPERUSER="Do you want to create a superuser account? (y/n): "
if /i "%CREATE_SUPERUSER%"=="y" (
    echo.
    echo Creating superuser account...
    python manage.py createsuperuser
    if errorlevel 1 (
        echo WARNING: Superuser creation cancelled or failed
    ) else (
        echo ✓ Superuser created successfully
    )
) else (
    echo Skipping superuser creation
)

echo.
echo [8/8] Starting Django development server...
echo ==========================================
echo    Server Setup Complete!
echo ==========================================
echo.
echo Access your application at:
echo   • Main App: http://127.0.0.1:8000/
echo   • Admin Panel: http://127.0.0.1:8000/admin/
echo.
echo Press Ctrl+C to stop the server
echo ==========================================
echo.

REM Start the Django development server
python manage.py runserver
if errorlevel 1 (
    echo ERROR: Failed to start Django server
    pause
    exit /b 1
)

echo.
echo Server stopped. Press any key to exit...
pause >nul