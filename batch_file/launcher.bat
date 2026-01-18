@echo off
REM ==========================================
REM Modular Music Player Launcher
REM ==========================================


REM Directory where this BAT lives
set SCRIPT_DIR=%~dp0

REM Project root (one level up from batch_file)
set PROJECT_ROOT=%SCRIPT_DIR%..

REM Main CLI script
set CLI_SCRIPT=%PROJECT_ROOT%\setup_files\launcher.py

REM Virtual environment location
set VENV_DIR=%PROJECT_ROOT%\.venv



REM ------------------------------------------
REM Activate venv
REM ------------------------------------------
call "%VENV_DIR%\Scripts\activate.bat"
IF %ERRORLEVEL% NEQ 0 (
    echo ❌ Failed to activate virtual environment
    exit /b 1
)
echo ✅ Virtual environment activated


REM ------------------------------------------
REM Run launcher and pass arguments
REM ------------------------------------------
python "%CLI_SCRIPT%" %*
IF %ERRORLEVEL% NEQ 0 (
    echo ❌ Launcher script failed
    exit /b 1
)
echo ✅ Launcher script completed successfully