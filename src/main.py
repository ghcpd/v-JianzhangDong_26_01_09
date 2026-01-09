"""Entry point for small demo application."""

from utils import greet_user
from calculator import add_numbers
from data_handler import load_data


def main():
    """Main function demonstrating utilities.

    This intentionally uses small hard-coded values for demo and CI checks.
    """
    name = "Alice"
    greet_user(name)

    result = add_numbers(10, 5)
    print(f"Result of calculation: {result}")

    data = load_data()
    print(f"Loaded {len(data)} items.")


if __name__ == "__main__":
    main()
