"""
examples.py — exercise script for the chapter «Libraries and exercises», in Python

HOW TO USE IT IN VS CODE
  Open the whole package folder (File → Open Folder), with the Python extension installed.
  Each piece that starts with «# %%» is a CELL: put the cursor in it and press Shift+Enter to run it.
"""

# %% Load the library (its folder, relative to this one)
import sys
sys.path.insert(0, "../../Librerias")
import example

# %% The sum of the first numbers, one by one
example.sum_up_to(10)

# %% Check the result with the formula n(n+1)/2
n = 100
assert example.sum_up_to(n) == n * (n + 1) // 2

# %% The mean of the first n numbers is (n + 1) / 2
n = 10
print(example.arithmetic_mean(range(1, n + 1)), (n + 1) / 2)
