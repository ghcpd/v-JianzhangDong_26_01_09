@echo off
REM CI pipeline
python -m py_compile src/main.py || goto fail
python -m py_compile src/utils.py || goto fail
python -m py_compile src/calculator.py || goto fail

REM 可以加入 lint 检查
pylint src >nul 2>&1 || goto fail

echo CI passed.
exit /b 0

:fail
echo CI failed.
exit /b 1
