# H4 Shortest paths · Opus 5.5 · C_spec_full · sample 5

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s05.reasoning.md) · [Program files](C_spec_full-s05/)

**Result:** correct · time 22 s · 2,634 output tokens

Condition C: full Revised Report + notes. Batch `hard`.

## Answer: correct

**Quick review.** *What it is:* 175 lines, 8 procedures. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](C_spec_full-s05/answer.alg)

```algol
begin
  integer n, inf, r, u, v, i, j, k, total, count;
  integer array w, f[1:10, 1:10], dist[1:10];

  integer procedure mod(a, b);
    value a, b; integer a, b;
    mod := a - (a % b) * b;

  integer procedure rulea(b, x, y);
    value b, x, y; integer b, x, y;
    rulea := b;

  integer procedure ruleb(b, x, y);
    value b, x, y; integer b, x, y;
    ruleb := b * b + 3 * x + y;

  procedure print(x);
    value x; integer x;
  begin
    outinteger(1, x);
    outstring(1, "\n")
  end;

  procedure dijkstra(s, len, d);
    value s; integer s;
    integer procedure len;
    integer array d;
  begin
    integer array key, nod[1:200];
    integer size, a, b, best, cand, t;

    procedure push(kk, x);
      value kk, x; integer kk, x;
    begin
      integer p, q;
      size := size + 1;
      p := size;
    up:
      if p > 1 then
      begin
        q := p % 2;
        if key[q] > kk then
        begin
          key[p] := key[q];
          nod[p] := nod[q];
          p := q;
          goto up
        end
      end;
      key[p] := kk;
      nod[p] := x
    end;

    procedure pop(kk, x);
      integer kk, x;
    begin
      integer p, c, lk, lx;
      kk := key[1];
      x := nod[1];
      lk := key[size];
      lx := nod[size];
      size := size - 1;
      p := 1;
    down:
      c := 2 * p;
      if c <= size then
      begin
        if c < size then
        begin
          if key[c + 1] < key[c] then c := c + 1
        end;
        if key[c] < lk then
        begin
          key[p] := key[c];
          nod[p] := nod[c];
          p := c;
          goto down
        end
      end;
      key[p] := lk;
      nod[p] := lx
    end;

    size := 0;
    for t := 1 step 1 until n do d[t] := inf;
    d[s] := 0;
    push(0, s);
  next:
    if size > 0 then
    begin
      pop(best, a);
      if best = d[a] then
      begin
        for b := 1 step 1 until n do
        begin
          if w[a, b] > 0 then
          begin
            cand := best + len(w[a, b], a, b);
            if cand < d[b] then
            begin
              d[b] := cand;
              push(cand, b)
            end
          end
        end
      end;
      goto next
    end
  end;

  procedure show(d);
    integer array d;
  begin
    integer t;
    for t := 1 step 1 until n do
    begin
      if d[t] < inf then print(d[t]) else print(-1)
    end
  end;

  n := 10;
  inf := 100000000;
  r := 2024;
  for u := 1 step 1 until n do
    for v := 1 step 1 until n do
    begin
      w[u, v] := 0;
      if u != v then
      begin
        r := mod(75 * r + 74, 65537);
        if mod(r, 5) <= 1 then w[u, v] := mod(r, 17) + 1
      end
    end;

  dijkstra(1, rulea, dist);
  show(dist);
  dijkstra(1, ruleb, dist);
  show(dist);

  for i := 1 step 1 until n do
    for j := 1 step 1 until n do
    begin
      if i = j then f[i, j] := 0
      else if w[i, j] > 0 then f[i, j] := ruleb(w[i, j], i, j)
      else f[i, j] := inf
    end;

  for k := 1 step 1 until n do
    for i := 1 step 1 until n do
      for j := 1 step 1 until n do
      begin
        if f[i, k] < inf & f[k, j] < inf then
        begin
          if f[i, k] + f[k, j] < f[i, j] then
            f[i, j] := f[i, k] + f[k, j]
        end
      end;

  count := 0;
  for i := 1 step 1 until n do
  begin
    total := 0;
    for j := 1 step 1 until n do
    begin
      if f[i, j] < inf then
      begin
        total := total + f[i, j];
        if i != j then count := count + 1
      end
    end;
    print(total)
  end;
  print(count)
end
```

Program output:

```
0 
10 
14 
15 
25 
13 
12 
19 
16 
14 
0 
105 
150 
164 
293 
126 
122 
215 
172 
157 
1504 
615 
957 
0 
492 
811 
913 
1293 
1467 
1697 
[... 31 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
This program generates the graph and runs Dijkstra from node 1 under both rules, using an array-based binary min-heap and the length rule passed as a procedure parameter. It then runs Floyd-Warshall under rule B for the distance sums and the count of reachable pairs. I have not compiled or run it.

```algol
begin
  integer n, inf, r, u, v, i, j, k, total, count;
  integer array w, f[1:10, 1:10], dist[1:10];

  integer procedure mod(a, b);
    value a, b; integer a, b;
    mod := a - (a % b) * b;

  integer procedure rulea(b, x, y);
    value b, x, y; integer b, x, y;
    rulea := b;

  integer procedure ruleb(b, x, y);
    value b, x, y; integer b, x, y;
    ruleb := b * b + 3 * x + y;

  procedure print(x);
    value x; integer x;
  begin
    outinteger(1, x);
    outstring(1, "\n")
  end;

  procedure dijkstra(s, len, d);
    value s; integer s;
    integer procedure len;
    integer array d;
  begin
    integer array key, nod[1:200];
    integer size, a, b, best, cand, t;

    procedure push(kk, x);
      value kk, x; integer kk, x;
    begin
      integer p, q;
      size := size + 1;
      p := size;
    up:
      if p > 1 then
      begin
        q := p % 2;
        if key[q] > kk then
        begin
          key[p] := key[q];
          nod[p] := nod[q];
          p := q;
          goto up
        end
      end;
      key[p] := kk;
      nod[p] := x
    end;

    procedure pop(kk, x);
      integer kk, x;
    begin
      integer p, c, lk, lx;
      kk := key[1];
      x := nod[1];
      lk := key[size];
      lx := nod[size];
      size := size - 1;
      p := 1;
    down:
      c := 2 * p;
      if c <= size then
      begin
        if c < size then
        begin
          if key[c + 1] < key[c] then c := c + 1
        end;
        if key[c] < lk then
        begin
          key[p] := key[c];
          nod[p] := nod[c];
          p := c;
          goto down
        end
      end;
      key[p] := lk;
      nod[p] := lx
    end;

    size := 0;
    for t := 1 step 1 until n do d[t] := inf;
    d[s] := 0;
    push(0, s);
  next:
    if size > 0 then
    begin
      pop(best, a);
      if best = d[a] then
      begin
        for b := 1 step 1 until n do
        begin
          if w[a, b] > 0 then
          begin
            cand := best + len(w[a, b], a, b);
            if cand < d[b] then
            begin
              d[b] := cand;
              push(cand, b)
            end
          end
        end
      end;
      goto next
    end
  end;

  procedure show(d);
    integer array d;
  begin
    integer t;
    for t := 1 step 1 until n do
    begin
      if d[t] < inf then print(d[t]) else print(-1)
    end
  end;

  n := 10;
  inf := 100000000;
  r := 2024;
  for u := 1 step 1 until n do
    for v := 1 step 1 until n do
    begin
      w[u, v] := 0;
      if u != v then
      begin
        r := mod(75 * r + 74, 65537);
        if mod(r, 5) <= 1 then w[u, v] := mod(r, 17) + 1
      end
    end;

  dijkstra(1, rulea, dist);
  show(dist);
  dijkstra(1, ruleb, dist);
  show(dist);

  for i := 1 step 1 until n do
    for j := 1 step 1 until n do
    begin
      if i = j then f[i, j] := 0
      else if w[i, j] > 0 then f[i, j] := ruleb(w[i, j], i, j)
      else f[i, j] := inf
    end;

  for k := 1 step 1 until n do
    for i := 1 step 1 until n do
      for j := 1 step 1 until n do
      begin
        if f[i, k] < inf & f[k, j] < inf then
        begin
          if f[i, k] + f[k, j] < f[i, j] then
            f[i, j] := f[i, k] + f[k, j]
        end
      end;

  count := 0;
  for i := 1 step 1 until n do
  begin
    total := 0;
    for j := 1 step 1 until n do
    begin
      if f[i, j] < inf then
      begin
        total := total + f[i, j];
        if i != j then count := count + 1
      end
    end;
    print(total)
  end;
  print(count)
end
```
````

</details>
