@echo off
REM CD pipeline
python src/main.py || goto fail
python src/data_handler.py || goto fail

REM 检查配置
python -c "import config.settings as s; exit(0) if s.ENV=='development' else exit(1)" || goto fail

echo CD passed.
exit /b 0

:fail
echo CD failed.
exit /b 1
