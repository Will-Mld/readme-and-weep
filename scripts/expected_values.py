#!/usr/bin/env python3
"""Independent computation of the expected outputs of the tasks (Python, thunks for call-by-name)."""
import json
import sys

sys.setrecursionlimit(100000)

# T1: generic summation
t1 = [sum(i * i for i in range(1, 11)),
      sum(1 / k for k in range(1, 101)),
      sum((i + j) * (j - i) for i in range(1, 4) for j in range(1, 5)),
      sum(1 / (n * (n + 1)) for n in range(1, 51))]


# T2: man-or-boy with changed start values; x1..x5 are thunks, k is a per-activation variable
def A(k, x1, x2, x3, x4, x5):
    cell = {"k": k, "result": None}

    def B():
        cell["k"] -= 1
        cell["result"] = A(cell["k"], B, x1, x2, x3, x4)
        return cell["result"]

    if cell["k"] <= 0:
        return x4() + x5()
    B()
    return cell["result"]


START = (2, -3, 1, -1, 4)
t2 = [A(k, *[(lambda v=v: v) for v in START]) for k in range(0, 11)]


# T3: n-queens counts, n = 1..10
def queens(n):
    cols, d1, d2 = [False] * n, [False] * (2 * n), [False] * (2 * n)

    def place(r):
        if r == n:
            return 1
        total = 0
        for c in range(n):
            if not cols[c] and not d1[r + c] and not d2[r - c + n]:
                cols[c] = d1[r + c] = d2[r - c + n] = True
                total += place(r + 1)
                cols[c] = d1[r + c] = d2[r - c + n] = False
        return total
    return place(0)


t3 = [x for n in range(1, 11) for x in (n, queens(n))]

# T4: LCG with state 1, 20 values, two orderings
state, vals = 1, []
for _ in range(20):
    state = (25173 * state + 13849) % 65536
    vals.append(state)
t4 = sorted(vals) + sorted(vals, key=lambda x: (x % 100, -x))

print(json.dumps({"T1": t1, "T2": t2, "T3": t3, "T4": t4}))
