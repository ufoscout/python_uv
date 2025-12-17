"""main file tests"""

from src import multiply, __version__


def test_version() -> None:
    """testing version"""
    assert __version__ == "0.1.0"


def test_square() -> None:
    """testing square"""
    assert multiply(4, 3) == 12
