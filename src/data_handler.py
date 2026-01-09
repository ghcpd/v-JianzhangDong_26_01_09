"""Helpers for loading sample data used by the demo app."""

from pathlib import Path


def load_data():
    """Load data from data/data.txt relative to the project root.
    Returns an empty list if file is missing or unreadable.
    """
    data_path = Path(__file__).resolve().parent.parent / "data" / "data.txt"
    if not data_path.exists():
        return []
    try:
        with data_path.open("r", encoding="utf-8") as f:
            lines = f.readlines()
        return [line.strip() for line in lines]
    except (FileNotFoundError, OSError):
        # If file disappears or is unreadable, return empty list
        return []
