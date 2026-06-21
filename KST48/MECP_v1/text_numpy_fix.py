import numpy as np

# Simula la operación que falla en KST48 línea 956
sk = np.matrix([[1.0], [2.0], [3.0]])
yk = np.matrix([[0.5], [1.0], [1.5]])

print(f"NumPy version: {np.__version__}")

try:
    # Esto es lo que hace KST48 (falla en NumPy 2.x)
    result_old = float(1.0 / (sk * yk.T))
    print(f"OLD syntax works: {result_old}")
except Exception as e:
    print(f"OLD syntax FAILS: {type(e).__name__}: {e}")

try:
    # Esto es el fix propuesto
    result_new = float((1.0 / (sk * yk.T))[0,0])
    print(f"NEW syntax works: {result_new}")
except Exception as e:
    print(f"NEW syntax FAILS: {type(e).__name__}: {e}")
