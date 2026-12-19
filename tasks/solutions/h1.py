import sys; from pathlib import Path; sys.path.insert(0, str(Path(__file__).resolve().parent))
from h1_asm import assemble
code = assemble()
M = [0] * 64; S = []; R = []; pc = 0; n = 0; out = []
def trunc_div(a, b):
    q = abs(a) // abs(b)
    return q if (a >= 0) == (b >= 0) else -q
while True:
    w = code[pc]; op, k = divmod(w, 1000); pc += 1; n += 1
    if op == 1: S.append(k)
    elif op in (2, 3, 4, 5, 6, 15):
        b = S.pop(); a = S.pop()
        S.append({2: lambda: a + b, 3: lambda: a - b, 4: lambda: a * b, 5: lambda: trunc_div(a, b), 6: lambda: a % b, 15: lambda: int(a < b)}[op]())
    elif op == 7: S.append(S[-1])
    elif op == 8: S[-1], S[-2] = S[-2], S[-1]
    elif op == 9: S.append(M[k])
    elif op == 10: M[k] = S.pop()
    elif op == 11: S.append(M[S.pop()])
    elif op == 12: v = S.pop(); a = S.pop(); M[a] = v
    elif op == 13: pc = k
    elif op == 14:
        if S.pop() == 0: pc = k
    elif op == 16: out.append(S.pop())
    elif op == 17: R.append(pc); pc = k
    elif op == 18: pc = R.pop()
    elif op == 19: break
    elif op == 20:
        m = S.pop(); b = S.pop(); a = S.pop(); S.append(sum(M[a + i] * M[b + i] for i in range(m)))
    elif op == 21:
        z = S.pop(); y = S.pop(); x = S.pop(); S.append((x * y + z) % 10007)
    elif op == 22:
        m = S.pop(); a = S.pop(); M[a:a + m] = M[a:a + m][::-1]
    elif op == 23:
        c = S.pop(); b = S.pop(); a = S.pop(); S.append(3 * a + 2 * b - 5 * c)
    else: raise Exception(op)
out.append(n); out += M[:16]
print(len(code), len(out), max(len(S), 0), file=sys.stderr)
print("\n".join(map(str, out)))
