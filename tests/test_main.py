"""Tests for main module."""

import pytest
from extractor.main import hello


def test_hello():
    """Test hello function."""
    result = hello()
    assert result == "Hello from extractor!"


def test_hello_with_name():
    """Test hello function with name."""
    result = hello("World")
    assert result == "Hello World from extractor!"