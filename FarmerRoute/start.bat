@echo off
echo ========================================
echo     Kisan Mitra - Quick Server Start
echo ========================================
echo.

REM Check if virtual environment exists
if not exist "venv" (
    echo ERROR: Virtual environment not found!
    echo Please run 'runserver.bat' first to set up the project.
    pause
    exit /b 1
)

REM Activate virtual environment
echo Activating virtual environment...
call venv\Scripts\activate.bat

REM Check if manage.py exists
if not exist "manage.py" (
    echo ERROR: manage.py not found!
    echo Make sure you're in the correct directory.
    pause
    exit /b 1
)

REM Start Django development server
echo Starting Django development server...
echo.
echo Server will be available at: http://127.0.0.1:8000/
echo Admin panel at: http://127.0.0.1:8000/admin/
echo.
echo Press Ctrl+C to stop the server
echo.

python manage.py runserver

echo.
echo Server stopped.
pause