@echo off
echo ========================================
echo     Kisan Mitra - Project Cleanup
echo ========================================
echo.
echo This script will clean up:
echo - Python cache files (__pycache__)
echo - Django migrations
echo - Database file (db.sqlite3)
echo - Unnecessary markdown files (except README.md)
echo - Test scripts and temporary files
echo.

set /p choice="Do you want to continue? (y/n): "
if /i "%choice%" neq "y" (
    echo Cleanup cancelled.
    pause
    exit /b
)

echo.
echo Starting cleanup...
echo.

REM Remove Python cache directories
echo [1/8] Removing Python cache files...
for /d /r . %%d in (__pycache__) do (
    if exist "%%d" (
        echo   Removing: %%d
        rd /s /q "%%d"
    )
)

REM Remove .pyc files
echo [2/8] Removing .pyc files...
del /s /q *.pyc 2>nul

REM Remove Django migration files (keep __init__.py)
echo [3/8] Removing Django migrations...
for /d %%d in (core\migrations) do (
    if exist "%%d" (
        echo   Cleaning migrations in: %%d
        pushd "%%d"
        for %%f in (*.py) do (
            if not "%%f"=="__init__.py" (
                echo     Removing: %%f
                del "%%f"
            )
        )
        popd
    )
)

REM Remove database file
echo [4/8] Removing database file...
if exist "db.sqlite3" (
    echo   Removing: db.sqlite3
    del /q "db.sqlite3"
) else (
    echo   Database file not found.
)

REM Remove unnecessary markdown files (keep README.md)
echo [5/8] Removing unnecessary markdown files...
for %%f in (*.md) do (
    if /i not "%%f"=="README.md" (
        echo   Removing: %%f
        del /q "%%f"
    )
)

REM Remove test scripts and temporary files
echo [6/8] Removing test scripts and temporary files...
for %%f in (test_*.py clean_*.py temp_*.py fix_*.py) do (
    if exist "%%f" (
        echo   Removing: %%f
        del /q "%%f"
    )
)

REM Remove locale directory (translation files)
echo [7/8] Removing locale directory...
if exist "locale" (
    echo   Removing locale directory...
    rd /s /q "locale"
)

REM Remove log files
echo [8/8] Removing log files...
if exist "logs" (
    echo   Cleaning logs directory...
    del /q "logs\*" 2>nul
)

REM Remove temporary directories
echo [9/9] Removing temporary directories...
for /d %%d in (tmp temp .pytest_cache .coverage htmlcov) do (
    if exist "%%d" (
        echo   Removing directory: %%d
        rd /s /q "%%d"
    )
)

echo.
echo ========================================
echo           Cleanup Complete!
echo ========================================
echo.
echo The following have been cleaned:
echo   ✓ Python cache files
echo   ✓ Django migrations
echo   ✓ Database file
echo   ✓ Unnecessary markdown files
echo   ✓ Test scripts and fix scripts
echo   ✓ Locale/translation files
echo   ✓ Log files
echo   ✓ Temporary directories
echo.
echo README.md has been preserved.
echo.
echo Your project is now clean and ready for fresh setup!
echo.
pause