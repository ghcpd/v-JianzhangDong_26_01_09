"""Helpers to load small sample data files used by the demo scripts."""

import os


def load_data():
    """Load a small sample data file shipped with the repository.

    Returns:
        list[str]: list of lines (without trailing newlines). Empty list if the file is missing.
    """
    # load a small sample data file shipped with the repo
    path = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "data", "data.txt"))
    if not os.path.exists(path):
        return []
    with open(path, "r", encoding="utf-8") as f:
        lines = f.readlines()
    return [line.strip() for line in lines]
