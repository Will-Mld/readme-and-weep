# H4 Shortest paths: Shortest paths with a heap and a cost rule as parameter

[Report](../README.md)

**What it tests:** two-dimensional arrays, recursion, procedure parameters, heap on arrays, long arithmetic formulas, counting loops.

## Results

| Model and language | Result | Correct per condition |
|---|---|---|
| [Opus 5.5](opus-5.5/README.md) | **All correct** | C 5/5 |
| [Opus 5.5 in Velm](opus-5.5-velm/README.md) | **With the report: all correct** | C-Velm 5/5 · E-Velm 3/3 · F-Velm 5/5 † |
| [Sonnet 5.5](sonnet-5.5/README.md) | **All correct** | C 3/3 |
| [Sonnet 5.5 in Velm](sonnet-5.5-velm/README.md) | **With the report: all correct** | C-Velm 3/3 · F-Velm 3/3 |
| [Haiku 5.5](haiku-5.5/README.md) | **Mixed** | C 2/3 |
| [Haiku 5.5 in Velm](haiku-5.5-velm/README.md) | **With the report: mixed** | C-Velm 1/3 · F-Velm 2/3 |

## The task, exactly as the models got it

```text
A directed graph has the nodes 1, 2, ..., 10. Its edges come from a pseudorandom sequence: r_0 = 2024 and r_t = (75*r_(t-1) + 74) mod 65537 for t = 1, 2, ..., 90 ("mod" gives a result in 0 up to the modulus minus 1). Go through the ordered pairs (u, v) with u, v in 1..10 and u different from v in this order: all v for u = 1 (in increasing order of v), then all v for u = 2, and so on up to u = 10. The t-th pair in this order is assigned the number r_t. There is an edge from u to v exactly when r_t mod 5 is 0 or 1; its base weight is then w = r_t mod 17 + 1 (that is, (r_t mod 17) + 1). There are no other edges.

Two rules give the length of an edge from u to v with base weight w (ordinary arithmetic: multiplication before addition):
- rule A: length = w;
- rule B: length = w*w + 3*u + v.
The length of a path is the sum of the lengths of its edges; the distance from s to t is the length of a shortest path (0 when s = t).

Compute the distances from node 1 to all nodes with Dijkstra's algorithm, using a binary min-heap that you implement in arrays (the same procedure is used for both rules and gets the length rule as a procedure parameter). Compute the distances between all pairs of nodes under rule B with the Floyd-Warshall method.

Print, one per line and in this order:
1. the distances from node 1 to the nodes 1, 2, ..., 10 under rule A, printing -1 for a node that cannot be reached (10 numbers);
2. the same under rule B (10 numbers);
3. for each node s = 1, 2, ..., 10: the sum, under rule B, of the distances from s to all nodes t that can be reached from s (t = s included, with distance 0) (10 numbers);
4. the number of ordered pairs (s, t) with s different from t such that t can be reached from s (1 number).

Print only the numbers, no other text.
```

## Expected output

```
0 10 14 15 25 13 12 19 16 14 0 105 150 164 293 126 122 215 172 157 1504 615 957 0 492 811 913 1293 1467 1697 81
```

Numbers are compared in order, real numbers to a relative 1e-6; text between them is ignored.

## Reference solutions

The models never saw them. Both were checked with the same compiler.

ALGOL 60 ([reference.alg](reference.alg)):

```algol
begin
   comment H4: shortest paths with a heap and a cost procedure;
   integer hn, topk, topv, inf, n, u, v, r, cnt, s, k;
   integer array wt[1:10, 1:10], fw[1:10, 1:10], d1[1:10], d2[1:10], hk[1:200], hv[1:200];

   integer procedure md(x, q); value x, q; integer x, q;
   begin
      x := x - x % q * q;
      if x < 0 then x := x + q;
      md := x
   end md;

   procedure emit(z); value z; integer z;
   begin outinteger(1, z); outstring(1, "\n") end emit;

   integer procedure cost1(w, a, b); value w, a, b; integer w, a, b;
      cost1 := w;

   integer procedure cost2(w, a, b); value w, a, b; integer w, a, b;
      cost2 := w * w + 3 * a + b;

   procedure swap(i, j); value i, j; integer i, j;
   begin
      integer t;
      t := hk[i]; hk[i] := hk[j]; hk[j] := t;
      t := hv[i]; hv[i] := hv[j]; hv[j] := t
   end swap;

   procedure siftup(i); value i; integer i;
      if i > 1 then
         if hk[i] < hk[i % 2] then
         begin swap(i, i % 2); siftup(i % 2) end;

   procedure siftdown(i); value i; integer i;
   begin
      integer l, rr, sm, e;
      Boolean more;
      more := true;
      for e := 1 while more do
      begin
         l := 2 * i; rr := 2 * i + 1; sm := i;
         if l <= hn then if hk[l] < hk[sm] then sm := l;
         if rr <= hn then if hk[rr] < hk[sm] then sm := rr;
         if sm = i then more := false
         else begin swap(i, sm); i := sm end
      end
   end siftdown;

   procedure hpush(key, nd); value key, nd; integer key, nd;
   begin
      hn := hn + 1; hk[hn] := key; hv[hn] := nd;
      siftup(hn)
   end hpush;

   procedure hpop;
   begin
      topk := hk[1]; topv := hv[1];
      hk[1] := hk[hn]; hv[1] := hv[hn]; hn := hn - 1;
      if hn > 1 then siftdown(1)
   end hpop;

   procedure dijk(src, cost, dist); value src; integer src; integer procedure cost; integer array dist;
   begin
      integer a, b, nd, e;
      for a := 1 step 1 until 10 do dist[a] := inf;
      hn := 0; dist[src] := 0; hpush(0, src);
      for e := 1 while hn > 0 do
      begin
         hpop;
         a := topv;
         if topk = dist[a] then
            for b := 1 step 1 until 10 do
               if wt[a, b] > 0 then
               begin
                  nd := topk + cost(wt[a, b], a, b);
                  if nd < dist[b] then begin dist[b] := nd; hpush(nd, b) end
               end
      end
   end dijk;

   procedure floyd(cost); integer procedure cost;
   begin
      integer a, b, c;
      for a := 1 step 1 until 10 do
         for b := 1 step 1 until 10 do
            if a = b then fw[a, b] := 0
            else if wt[a, b] > 0 then fw[a, b] := cost(wt[a, b], a, b)
            else fw[a, b] := inf;
      for c := 1 step 1 until 10 do
         for a := 1 step 1 until 10 do
            for b := 1 step 1 until 10 do
               if fw[a, c] + fw[c, b] < fw[a, b] then fw[a, b] := fw[a, c] + fw[c, b]
   end floyd;

   inf := 100000; r := 2024;
   for u := 1 step 1 until 10 do
      for v := 1 step 1 until 10 do
      begin
         wt[u, v] := 0;
         if u != v then
         begin
            r := md(75 * r + 74, 65537);
            if md(r, 5) < 2 then wt[u, v] := md(r, 17) + 1
         end
      end;
   dijk(1, cost1, d1);
   dijk(1, cost2, d2);
   for v := 1 step 1 until 10 do emit(if d1[v] = inf then -1 else d1[v]);
   for v := 1 step 1 until 10 do emit(if d2[v] = inf then -1 else d2[v]);
   floyd(cost2);
   cnt := 0;
   for u := 1 step 1 until 10 do
   begin
      s := 0;
      for v := 1 step 1 until 10 do
         if fw[u, v] < inf then
         begin s := s + fw[u, v]; if u != v then cnt := cnt + 1 end;
      emit(s)
   end;
   emit(cnt)
end
```

Velm ([reference.velm](reference.velm)):

```velm
soru
   lyn H4: shortest paths with a heap and a cost dov;
   tek hn, topk, topv, inf, n, u, v, r, cnt, s, k;
   tek hup wt[1:11, 1:11], fw[1:11, 1:11], d1[1:11], d2[1:11], hk[1:201], hv[1:201];

   tek dov md(x, q);  tek x, q;
   soru
      x := x - ((x % q) * q);
      kiv x < 0 dau x := x + q;
      md := x
   nelo md;

   dov emit(z);  tek z;
   soru skn(1, z); sks(1, "\n") nelo emit;

   tek dov cost1(w, a, b);  tek w, a, b;
      cost1 := w;

   tek dov cost2(w, a, b);  tek w, a, b;
      cost2 := ((w * w) + (3 * a)) + b;

   dov swap(i, j);  tek i, j;
   soru
      tek t;
      t := hk[i]; hk[i] := hk[j]; hk[j] := t;
      t := hv[i]; hv[i] := hv[j]; hv[j] := t
   nelo swap;

   dov siftup(i);  tek i;
      kiv i > 1 dau
         kiv hk[i] < hk[i % 2] dau
         soru swap(i, i % 2); siftup(i % 2) nelo;

   dov siftdown(i);  tek i;
   soru
      tek l, rr, sm, e;
      cay more;
      more := lej;
      rax e := 1 fub more pul
      soru
         l := 2 * i; rr := (2 * i) + 1; sm := i;
         kiv l <= hn dau kiv hk[l] < hk[sm] dau sm := l;
         kiv rr <= hn dau kiv hk[rr] < hk[sm] dau sm := rr;
         kiv sm = i dau more := pyx
         mez soru swap(i, sm); i := sm nelo
      nelo
   nelo siftdown;

   dov hpush(key, nd);  tek key, nd;
   soru
      hn := hn + 1; hk[hn] := key; hv[hn] := nd;
      siftup(hn)
   nelo hpush;

   dov hpop;
   soru
      topk := hk[1]; topv := hv[1];
      hk[1] := hk[hn]; hv[1] := hv[hn]; hn := hn - 1;
      kiv hn > 1 dau siftdown(1)
   nelo hpop;

   dov dijk(src, cost, dist);  tek src; tek dov cost; tek hup dist;
   soru
      tek a, b, nd, e;
      rax a := 1 jeb 1 gom 11 pul dist[a] := inf;
      hn := 0; dist[src] := 0; hpush(0, src);
      rax e := 1 fub hn > 0 pul
      soru
         hpop;
         a := topv;
         kiv topk = dist[a] dau
            rax b := 1 jeb 1 gom 11 pul
               kiv wt[a, b] > 0 dau
               soru
                  nd := topk + cost(wt[a, b], a, b);
                  kiv nd < dist[b] dau soru dist[b] := nd; hpush(nd, b) nelo
               nelo
      nelo
   nelo dijk;

   dov floyd(cost); tek dov cost;
   soru
      tek a, b, c;
      rax a := 1 jeb 1 gom 11 pul
         rax b := 1 jeb 1 gom 11 pul
            kiv a = b dau fw[a, b] := 0
            mez kiv wt[a, b] > 0 dau fw[a, b] := cost(wt[a, b], a, b)
            mez fw[a, b] := inf;
      rax c := 1 jeb 1 gom 11 pul
         rax a := 1 jeb 1 gom 11 pul
            rax b := 1 jeb 1 gom 11 pul
               kiv fw[a, c] + fw[c, b] < fw[a, b] dau fw[a, b] := fw[a, c] + fw[c, b]
   nelo floyd;

   inf := 100000; r := 2024;
   rax u := 1 jeb 1 gom 11 pul
      rax v := 1 jeb 1 gom 11 pul
      soru
         wt[u, v] := 0;
         kiv u != v dau
         soru
            r := md((75 * r) + 74, 65537);
            kiv md(r, 5) < 2 dau wt[u, v] := md(r, 17) + 1
         nelo
      nelo;
   dijk(1, cost1, d1);
   dijk(1, cost2, d2);
   rax v := 1 jeb 1 gom 11 pul emit(kiv d1[v] = inf dau -1 mez d1[v]);
   rax v := 1 jeb 1 gom 11 pul emit(kiv d2[v] = inf dau -1 mez d2[v]);
   floyd(cost2);
   cnt := 0;
   rax u := 1 jeb 1 gom 11 pul
   soru
      s := 0;
      rax v := 1 jeb 1 gom 11 pul
         kiv fw[u, v] < inf dau
         soru s := s + fw[u, v]; kiv u != v dau cnt := cnt + 1 nelo;
      emit(s)
   nelo;
   emit(cnt)
nelo
```
