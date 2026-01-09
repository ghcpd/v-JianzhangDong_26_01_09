@echo off
REM Comprehensive CI/CD Test Script

setlocal enabledelayedexpansion

REM Log file
set "LOG_FILE=logs\test_run.log"

REM Clear previous log
if exist "%LOG_FILE%" del "%LOG_FILE%"

REM Write header
echo === CI/CD PIPELINE TEST RUN === >> "%LOG_FILE%"
echo Date/Time: %date% %time% >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"

REM Environment info
echo === Environment Information === >> "%LOG_FILE%"
python --version >> "%LOG_FILE%" 2>&1
pip --version >> "%LOG_FILE%" 2>&1
echo. >> "%LOG_FILE%"

REM CI Pipeline Tests
echo === CI PIPELINE TESTS === >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"

echo Step 1: Python Syntax Check (main.py) >> "%LOG_FILE%"
python -m py_compile src/main.py >> "%LOG_FILE%" 2>&1
if !errorlevel! equ 0 (
    echo PASSED: main.py syntax check >> "%LOG_FILE%"
) else (
    echo FAILED: main.py syntax check >> "%LOG_FILE%"
)
echo. >> "%LOG_FILE%"

echo Step 2: Python Syntax Check (utils.py) >> "%LOG_FILE%"
python -m py_compile src/utils.py >> "%LOG_FILE%" 2>&1
if !errorlevel! equ 0 (
    echo PASSED: utils.py syntax check >> "%LOG_FILE%"
) else (
    echo FAILED: utils.py syntax check >> "%LOG_FILE%"
)
echo. >> "%LOG_FILE%"

echo Step 3: Python Syntax Check (calculator.py) >> "%LOG_FILE%"
python -m py_compile src/calculator.py >> "%LOG_FILE%" 2>&1
if !errorlevel! equ 0 (
    echo PASSED: calculator.py syntax check >> "%LOG_FILE%"
) else (
    echo FAILED: calculator.py syntax check >> "%LOG_FILE%"
)
echo. >> "%LOG_FILE%"

echo Step 4: Pylint Check >> "%LOG_FILE%"
pylint src >> "%LOG_FILE%" 2>&1
set "PYLINT_EXIT=!errorlevel!"
echo Pylint exit code: !PYLINT_EXIT! >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"

REM CD Pipeline Tests
echo === CD PIPELINE TESTS === >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"

echo Step 5: Execute main.py >> "%LOG_FILE%"
python src/main.py >> "%LOG_FILE%" 2>&1
if !errorlevel! equ 0 (
    echo PASSED: main.py execution >> "%LOG_FILE%"
) else (
    echo FAILED: main.py execution >> "%LOG_FILE%"
)
echo. >> "%LOG_FILE%"

echo Step 6: Execute data_handler.py >> "%LOG_FILE%"
python src/data_handler.py >> "%LOG_FILE%" 2>&1
if !errorlevel! equ 0 (
    echo PASSED: data_handler.py execution >> "%LOG_FILE%"
) else (
    echo FAILED: data_handler.py execution >> "%LOG_FILE%"
)
echo. >> "%LOG_FILE%"

echo Step 7: Configuration Check >> "%LOG_FILE%"
python -c "import config.settings as s; exit(0) if s.ENV=='development' else exit(1)" >> "%LOG_FILE%" 2>&1
if !errorlevel! equ 0 (
    echo PASSED: Configuration check (ENV=development) >> "%LOG_FILE%"
) else (
    echo FAILED: Configuration check (ENV should be development) >> "%LOG_FILE%"
)
echo. >> "%LOG_FILE%"

echo. >> "%LOG_FILE%"
echo === TEST RUN COMPLETED === >> "%LOG_FILE%"

type "%LOG_FILE%"
