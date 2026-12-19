import heapq, sys
n = 10
r = 2024; wt = {}
for u in range(1, n + 1):
    for v in range(1, n + 1):
        if u == v: continue
        r = (75 * r + 74) % 65537
        if r % 5 < 2: wt[(u, v)] = r % 17 + 1
c1 = lambda w, u, v: w
c2 = lambda w, u, v: w * w + 3 * u + v
def dijk(src, cost):
    d = {src: 0}; h = [(0, src)]
    while h:
        k, u = heapq.heappop(h)
        if k > d[u]: continue
        for (a, b), w in wt.items():
            if a == u and k + cost(w, a, b) < d.get(b, 10**9):
                d[b] = k + cost(w, a, b); heapq.heappush(h, (d[b], b))
    return [d.get(v, -1) for v in range(1, n + 1)]
out = dijk(1, c1) + dijk(1, c2)
# all pairs with cost c2 by repeated Dijkstra (independent of the floyd loop)
cnt = 0
for s in range(1, n + 1):
    d = dijk(s, c2); out.append(sum(x for x in d if x >= 0)); cnt += sum(1 for v, x in enumerate(d, 1) if x >= 0 and v != s)
out.append(cnt)
print("\n".join(map(str, out))); print(len(wt), len(out), file=sys.stderr)
