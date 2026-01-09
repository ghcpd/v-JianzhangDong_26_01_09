"""Data loading utilities."""

import os


def load_data():
    """Load lines from the repository data file and return a list of stripped lines."""
    path = os.path.join(os.path.dirname(__file__), "..", "data", "data.txt")
    path = os.path.normpath(path)
    with open(path, "r", encoding="utf-8") as f:
        lines = f.readlines()
    return [line.strip() for line in lines]
