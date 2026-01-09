"""Data handler module."""

def load_data():
    """Load data from file."""
    path = "data.txt"
    with open(path, "r", encoding="utf-8") as f:
        lines = f.readlines()
    return [line.strip() for line in lines]
