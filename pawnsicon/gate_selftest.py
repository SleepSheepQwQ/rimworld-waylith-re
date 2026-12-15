#!/usr/bin/env python3
"""Negative controls for gate.py - every mutation must make the gate red.

The real run proves the gate accepts the measured result. These cases prove it cannot accept a
result it should reject, in particular the two that matter for 2.7.2:

  1. C keeps the material but the material has no SetVector -> must FAIL (tier 1 did not run)
  2. C drops the material while SetVector is unavailable -> must FAIL with "tier 1 is NOT
     validated" (tier 2 behaving is not a green two-tier result)
  3. C's _MainTex_ST is left at the engine order (1,1,0,0) -> must FAIL

The inputs are copies of the real logs; only the named fields are rewritten.

    python3 pawnsicon/gate_selftest.py out/a.txt out/b.txt out/c.txt out/st.txt
"""
import os
import re
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
GATE = os.path.join(HERE, "gate.py")


def mutate_c(text, mode):
    out = []
    for line in text.splitlines():
        if "[ANIMALICON]" in line and ("species=Rat" in line or "species=Ibex" in line) \
                and any("step=" + s in line for s in ("icon", "st", "draw")):
            if mode == "no_setvector":
                line = line.replace("modSetVector=True", "modSetVector=False")
            elif mode == "dropped":
                line = re.sub(r"material='CutoutComplexUI_[^']*'", "material='<null>'", line)
                line = line.replace("materialNull=False", "materialNull=True")
                line = line.replace("isCutoutComplexUI=True", "isCutoutComplexUI=False")
                line = re.sub(r"stRaw=\([^)]*\)", "stRaw=<n/a>", line)
                line = re.sub(r"stEngine=\([^)]*\)(\(default\))?", "stEngine=<n/a>", line)
                line = re.sub(r"stBound=\([^)]*\)", "stBound=<n/a>", line)
                line = re.sub(r"stBundle=\([^)]*\)", "stBundle=<n/a>", line)
                line = line.replace("modSetVector=True", "modSetVector=False")
                line = line.replace("stExplicit=True", "stExplicit=False")
                line = re.sub(r"workerMat='[^']*'", "workerMat='<null>'", line)
            elif mode == "engine_st":
                line = line.replace("stRaw=(0,0,1,1)", "stRaw=(1,1,0,0)")
        out.append(line)
    return "\n".join(out) + "\n"


def run_gate(a, b, c, st):
    return subprocess.run([sys.executable, GATE, a, b, c, st],
                          capture_output=True, text=True, timeout=120)


def main():
    a, b, c, st = sys.argv[1:5]
    ctext = open(c, encoding="utf-8", errors="replace").read()
    ok = True
    with tempfile.TemporaryDirectory() as td:
        # control: the untouched logs must pass
        r = run_gate(a, b, c, st)
        print("baseline exit=%d" % r.returncode)
        if r.returncode != 0:
            ok = False
            print(r.stdout[-2000:])

        cases = [
            ("no_setvector", "SetVector(string,Vector4) is not available"),
            ("dropped", "tier 1 is NOT validated"),
            ("engine_st", "expected (0,0,1,1)"),
        ]
        for mode, needle in cases:
            p = os.path.join(td, "c_%s.txt" % mode)
            with open(p, "w", encoding="utf-8") as f:
                f.write(mutate_c(ctext, mode))
            r = run_gate(a, b, p, st)
            hit = needle in r.stdout
            print("mutation %-14s exit=%d refused=%s message=%s"
                  % (mode, r.returncode, r.returncode != 0, "yes" if hit else "NO"))
            if r.returncode == 0 or not hit:
                ok = False
                print(r.stdout[-2000:])

    print("SELFTEST " + ("PASS" if ok else "FAIL"))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
