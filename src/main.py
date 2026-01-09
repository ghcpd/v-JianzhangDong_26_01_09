"""Entry point for the sample application."""

from utils import greet_user
from calculator import add_numbers
from data_handler import load_data


def main():
    """Run a sample flow that greets a user, performs a calculation, and loads data."""
    name = "Alice"
    greet_user(name)

    result = add_numbers(10, 5)
    print(f"Result of calculation: {result}")

    data = load_data()
    print(f"Loaded {len(data)} items.")


if __name__ == "__main__":
    main()
