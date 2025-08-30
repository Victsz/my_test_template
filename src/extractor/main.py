"""Main module for extractor package."""

from typing import Optional


def hello(name: Optional[str] = None) -> str:
    """Main function for the extractor package.
    
    Args:
        name: Optional name to greet
        
    Returns:
        Greeting message
    """
    if name:
        return f"Hello {name} from extractor!"
    return "Hello from extractor!"


if __name__ == "__main__":
    print(hello())
