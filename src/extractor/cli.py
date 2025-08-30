"""CLI module for extractor package."""

from .main import hello


def main() -> None:
    """CLI entry point."""
    print(hello())


if __name__ == "__main__":
    main()