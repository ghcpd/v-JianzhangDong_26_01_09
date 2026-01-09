# CI/CD Fixes and How to Check Results

## Overview of generated/modified files 🔧

- **`requirements.txt`** — pinned stable dependency versions: `numpy==2.4.0`, `pandas==2.3.3`, `pylint==4.0.4`.
- **`.venv/`** — fresh virtual environment created for running CI/CD (excluded from git by `.gitignore`).
- **`.gitignore`** — added to ignore `.venv/`, `logs/`, and common Python artifacts.
- **`logs/test_run.log`** — CI/CD run logs are written here (see below).
- **`report.json`** — JSON report documenting all CI/CD problems found and fixes applied.
- **`data/data.txt`** — sample data file added so `src/data_handler.py` can load data during CD.
- **Source fixes**: `src/utils.py`, `src/calculator.py`, `src/data_handler.py`, `src/main.py` — fixed lint, behavior, and encoding issues so CI and CD pass.

---

## How to reproduce and check logs ✅

1. Ensure you have Python 3.14 and pip available (the `.venv/` created here was built with Python 3.14).
2. Activate the environment (PowerShell):
   - `. .venv\Scripts\Activate.ps1`
3. Run CI pipeline: `./ci/ci_pipeline.bat`
4. Run CD pipeline: `./cd/cd_pipeline.bat`

All outputs are appended to `logs/test_run.log`. To view the full history of runs:

- `type logs\test_run.log` (PowerShell/Command Prompt)
- Or open the file in your editor.

---

If you want me to also create automated test coverage or add a simple unit test suite and CI test runner, I can add that next. 🔍