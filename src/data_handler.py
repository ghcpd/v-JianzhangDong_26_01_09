def load_data():
    path = "C:/wrong_path/data.txt"
    with open(path, "r") as f:
        lines = f.readlines()
    return [line.strip() for line in lines]
