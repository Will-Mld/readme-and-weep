# independent H3: by-name arguments modelled as closures (getter/setter pairs), written from the statement
import sys
out = []
g = dict(c=0, i=0, j=0, k=0, m=0, v=0, t=0)
w = [None] + [(5 * t * t + 3 * t + 2) % 11 for t in range(1, 9)]
def var(name): return (lambda: g[name], lambda x: g.__setitem__(name, x))
def F(x):
    g['c'] += 1; return x * g['c'] + 3
def S(d, lo, hi, e):
    tot = 0; d[1](lo)
    while d[0]() <= hi:
        tot += e(); d[1](d[0]() + 1)
    return tot
def Mx(d, lo, hi, e):
    best = None; d[1](lo)
    while d[0]() <= hi:
        val = e(); best = val if best is None or val > best else best; d[1](d[0]() + 1)
    return best
def It(d, init, n, e):
    d[1](init)
    for _ in range(n): d[1](e())
    return d[0]()
def Inc(d, step):
    d[1](d[0]() + step); return d[0]()
def Rc(n, x):
    if n == 0: return x() + x()
    return Rc(n - 1, lambda: 3 * x() - n)
def Swap(x, y):
    t = x[0](); x[1](y[0]()); y[1](t)
I, J, K, M, V = var('i'), var('j'), var('k'), var('m'), var('v')
def wel(): return (lambda: w[g['i']], lambda x: w.__setitem__(g['i'], x))
s1 = S(I, 1, 6, lambda: F(g['i']) + w[g['i']] * g['i']); out += [s1, g['c']]
s2 = S(I, 1, 4, lambda: S(J, g['i'], 5, lambda: F(g['j'] - g['i']) * 2 - g['j'])); out += [s2, g['c']]
s3 = It(V, 3, 6, lambda: (7 * g['v'] - F(g['v']) + 3 * g['v']) % 10007); out += [s3, g['c']]
s4 = Mx(K, 1, 7, lambda: S(I, 1, g['k'], lambda: F(g['i']) * g['k'] - w[g['i']])); out += [s4, g['c']]
s5 = Rc(5, lambda: F(2)); out += [s5, g['c']]
s6 = Rc(4, lambda: S(I, 1, 3, lambda: F(g['i']) + g['i'])); out += [s6, g['c']]
g['m'] = 10
s7 = S(I, 1, 5, lambda: 3 * g['i'] + Inc(M, g['i']) * 2); out += [s7, g['m']]
g['i'] = 3
Swap(I, wel()); out += [g['i']] + w[1:9]
out.append(g['c'])
print("\n".join(map(str, out)))
print(len(out), file=sys.stderr)
