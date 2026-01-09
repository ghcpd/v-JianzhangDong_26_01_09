# Project CI/CD Setup

This project includes a complete CI/CD pipeline setup for a Python application.

## Project Structure

- `requirements.txt`: Pinned Python dependencies (numpy, pandas, pylint) compatible with Python 3.14.
- `src/`: Source code directory containing the main application modules.
- `config/`: Configuration files, including settings.py.
- `ci/ci_pipeline.bat`: CI pipeline script that compiles Python files and runs linting.
- `cd/cd_pipeline.bat`: CD pipeline script that runs the application and checks configuration.
- `.venv/`: Virtual environment directory (ignored by Git).
- `.gitignore`: Git ignore file to exclude the virtual environment.
- `logs/test_run.log`: Log file containing the output of CI/CD pipeline runs.
- `data.txt`: Sample data file used by the application.
- `report.json`: JSON report documenting all CI/CD issues that were identified and fixed.

## Generated Files and Purposes

- **.venv/**: Isolated Python virtual environment containing all project dependencies.
- **.gitignore**: Ensures the virtual environment is not committed to version control.
- **logs/**: Directory for storing test run logs.
- **logs/test_run.log**: Contains the combined output from running the CI and CD pipelines, useful for debugging and verification.
- **data.txt**: Dummy data file created to resolve file path issues in the data handler.
- **report.json**: Structured report of all problems found and fixed during the CI/CD testing process.

## How to Check Logs

To view the results of the CI/CD pipeline runs, check the file `logs/test_run.log`. This file contains:

- Output from the CI pipeline (compilation and linting results).
- Output from the CD pipeline (application execution and configuration checks).

You can view it using any text editor or by running:

```
cat logs/test_run.log
```

(on Unix-like systems) or opening it in your preferred editor.