#!/usr/bin/env python3
import glob
import re

TAIL = """H C N Cl 0
6-31+g(d,p)
****
Pt 0
LANL2DZ
****

Pt 0
LANL2DZ

"""

for f in sorted(glob.glob("*_A.gjf") + glob.glob("*_B.gjf")):
    with open(f, 'r') as fh:
        lines = fh.readlines()

    # Encuentra la última línea de coordenadas: empieza con elemento y 3 floats
    last_coord = -1
    for i, line in enumerate(lines):
        if re.match(r'^\s*[A-Za-z]+\s+-?\d+\.\d+', line):
            last_coord = i

    if last_coord == -1:
        print(f"Skip {f}: no coords found")
        continue

    # Reconstruye: todo hasta la última coordenada + 1 blank + tail + 3 blanks
    new = lines[:last_coord + 1]
    new.append("\n")           # 1 espacio después de coordenadas
    new.append(TAIL)           # bloque basis + ECP
    new.append("\n\n")         # 3 espacios al final (1 ya viene en TAIL)

    with open(f, 'w') as fh:
        fh.writelines(new)

    print(f"Fixed {f}")
