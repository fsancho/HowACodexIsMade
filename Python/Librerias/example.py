"""
example.py — the Python library of the example codex

The Python version of Example.jl. The codex's Python libraries are in this
folder ([codigo.python] librerias in libro.toml) and are loaded with import,
from a page or from an exercise script:

    import example
    example.sum_up_to(10)
    example.arithmetic_mean([2.0, 4.0, 9.0])

Each function has its docstring: the pages' pop-up help comes from it (task
«Regenerate the tooltip help index»). If its first line is the signature, the
help shows it as such; if not, it takes it from the definition.
"""


def sum_up_to(n):
    """
    sum_up_to(n) -> int

    The sum of the first `n` natural numbers, adding them one by one (and not
    with the formula n(n+1)/2: that way the algorithm can be seen).
    """
    total = 0
    for i in range(1, n + 1):
        total += i
    return total


def arithmetic_mean(xs):
    """The arithmetic mean of the numbers `xs`: their sum divided by how many there are."""
    total = 0.0
    for x in xs:
        total += x
    return total / len(xs)
