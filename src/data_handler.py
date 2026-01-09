"""Data handler module."""

def load_data():
    """Load data from a text file.
    
    Returns:
        A list of data items from the data file.
    """
    path = "data/data.txt"
    with open(path, "r", encoding="utf-8") as f:
        lines = f.readlines()
    return [line.strip() for line in lines]
