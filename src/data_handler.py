"""Helpers to load on-disk test/sample data."""

from pathlib import Path


def load_data():
    """Load lines from `data/data.txt` located at the repository root.

    If the file is missing the function returns an empty list (safe for CI).
    """
    path = Path(__file__).resolve().parent.parent / "data" / "data.txt"
    if not path.exists():
        return []

    with path.open("r", encoding="utf-8") as f:
        lines = f.readlines()
    return [line.strip() for line in lines]
