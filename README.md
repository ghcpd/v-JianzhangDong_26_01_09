# CI/CD Fixes & Test Run

## Overview ✅
This repository received CI/CD fixes and verification runs. The following files were added or modified:

- `requirements.txt` — pinned stable runtime and CI dependencies (`numpy==2.4.0`, `pandas==2.3.3`, `pylint==4.0.4`).
- `.venv/` — a fresh virtual environment created for the tests (excluded from Git via `.gitignore`).
- `.gitignore` — added to ignore `.venv/`, `logs/`, and temp files.
- `data/data.txt` — sample data used by `src/data_handler.py`.
- `src/data_handler.py` — updated to use a project-relative path and robust error handling.
- `src/calculator.py` — fixed `add_numbers` implementation and added docstrings.
- `src/utils.py` — fixed greeting typo and added docstrings.
- `src/main.py` — added docstrings.
- `logs/test_run.log` — CI/CD execution logs (created by running the pipelines).
- `report.json` — machine-readable report of discovered problems and fixes.

## How to inspect CI/CD output 📋
- All pipeline outputs and version information are merged into `logs/test_run.log`.
- To view the log:
  - Open `logs/test_run.log` in your editor or run `type logs\test_run.log` (Windows) in a shell.

## Reproducing locally 🔁
1. Ensure you have Python 3.14 installed.
2. From repository root, create a fresh venv and install dependencies:
   - `python -m venv .venv`
   - `.\.venv\Scripts\Activate.ps1` (PowerShell) or `.venv\Scripts\activate.bat` (cmd)
   - `python -m pip install -r requirements.txt`
3. Run CI and CD pipelines:
   - `.
   - `.

(Notes: Pipelines are intentionally left unchanged; fixes were made to source and configuration so both pipelines pass.)

---
If you want, I can also open a PR and add unit tests to prevent regressions. 🔧