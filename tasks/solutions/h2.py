# independent H2, written from the statement; uses Python's big ints / pow for inverses
p = 32003
def isprime(n): return n > 1 and all(n % d for d in range(2, int(n**.5) + 1))
assert isprime(p)
N = 6
x = [12345]
for t in range(N * N): x.append((x[-1] * x[-1] + 7 * x[-1] + 3) % p)
A = [[x[N * i + j + 1] for j in range(N)] for i in range(N)]   # a_{i+1,j+1} = x_{6i+j+1}
b = [(3 * i * i + 7 * i + 1) % p for i in range(1, N + 1)]
inv = lambda v: pow(v, p - 2, p)
def mm(X, Y): return [[sum(X[i][k] * Y[k][j] for k in range(N)) % p for j in range(N)] for i in range(N)]
# determinant via Laplace-free: use Bareiss-free fraction method with modular Gauss (different from Velm: row swaps allowed)
def gauss(M, rhs_cols):
    M = [r[:] for r in M]; det = 1; n = len(M)
    for c in range(n):
        piv = next(r for r in range(c, n) if M[r][c] % p)
        if piv != c: M[c], M[piv] = M[piv], M[c]; det = -det
        det = det * M[c][c] % p; iv = inv(M[c][c]); M[c] = [v * iv % p for v in M[c]]
        for r in range(n):
            if r != c and M[r][c]:
                f = M[r][c]; M[r] = [(v - f * w) % p for v, w in zip(M[r], M[c])]
    return det % p, M
det, _ = gauss(A, 0)
_, R = gauss([A[i] + [1 if i == j else 0 for j in range(N)] for i in range(N)], 0)
B = [r[N:] for r in R]
assert mm(A, B) == [[int(i == j) for j in range(N)] for i in range(N)]
sol = [sum(B[i][j] * b[j] for j in range(N)) % p for i in range(N)]
C = mm(A, A)
trC = sum(C[i][i] for i in range(N)) % p
sumC = sum(map(sum, C)) % p
# LU without pivoting (Doolittle)
L = [[0] * N for _ in range(N)]; U = [[0] * N for _ in range(N)]
for i in range(N):
    for j in range(i, N): U[i][j] = (A[i][j] - sum(L[i][k] * U[k][j] for k in range(i))) % p
    L[i][i] = 1
    for j in range(i + 1, N): L[j][i] = (A[j][i] - sum(L[j][k] * U[k][i] for k in range(i))) * inv(U[i][i]) % p
assert mm(L, U) == A
# polynomials, coefficient lists low->high
def pmul(f, g):
    r = [0] * (len(f) + len(g) - 1)
    for i, a in enumerate(f):
        for j, c in enumerate(g): r[i + j] = (r[i + j] + a * c) % p
    return r
def lin(a): return [a % p, 1]      # x + a
Uf = [1]
for f in (lin(-3), lin(7), lin(-12), lin(4)): Uf = pmul(Uf, f)
Vf = [1]
for f in (lin(-3), lin(-12), [9, 5, 1], lin(-2)): Vf = pmul(Vf, f)
P = [(29 * t ** 3 + 17 * t + 5) % p for t in range(10)]
def trim(f):
    while f and f[-1] == 0: f = f[:-1]
    return f
def pmod(f, g):
    f = trim(f[:]); g = trim(g)
    while len(f) >= len(g):
        q = f[-1] * inv(g[-1]) % p; sh = len(f) - len(g)
        for i, c in enumerate(g): f[sh + i] = (f[sh + i] - q * c) % p
        f = trim(f)
    return f
rem = pmod(P, Uf); rem += [0] * (4 - len(rem))
a_, b_ = Uf, Vf
while trim(b_): a_, b_ = b_, pmod(a_, b_)
a_ = trim(a_); lc = inv(a_[-1]); G = [c * lc % p for c in a_]
assert len(G) == 3 and G[2] == 1
prod = pmul(Uf, Vf)
out = [det] + sol + B[0] + [trC, sumC] + [U[i][i] for i in range(N)] + rem + G[:2] + prod
print("\n".join(map(str, out)))
import sys; print(len(out), "det", det, "minors ok", all(U[i][i] for i in range(N)), file=sys.stderr)
