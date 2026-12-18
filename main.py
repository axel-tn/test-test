import numpy as np

def add(a, b):
    return a + b

def test_add():
    assert add(3, 5) == 8

if __name__ == "__main__":
    print("Mala Hotpot")
    test_add()
