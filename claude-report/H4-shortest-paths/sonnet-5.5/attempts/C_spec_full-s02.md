# H4 Shortest paths · Sonnet 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** correct · time 15 s · 2,344 output tokens

Condition C: full Revised Report + notes. Batch `hard-sonnet`.

## Answer: correct

**Quick review.** *What it is:* 170 lines, 8 procedures. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
  integer n, inf, r, u, v, s, t, k, pairs, total;
  integer array W[1:10,1:10], F[1:10,1:10], dist[1:10];

  integer procedure mod(a, m);
    value a, m; integer a, m;
    mod := a - (a % m) * m;

  integer procedure rulea(w, a, b);
    value w, a, b; integer w, a, b;
    rulea := w;

  integer procedure ruleb(w, a, b);
    value w, a, b; integer w, a, b;
    ruleb := w * w + 3 * a + b;

  procedure dijkstra(src, len, d);
    value src; integer src;
    integer procedure len;
    integer array d;
  begin
    integer array key[1:200], node[1:200];
    Boolean array done[1:10];
    integer size, i, x, y, dx, nd;

    procedure swap(i, j);
      value i, j; integer i, j;
    begin
      integer h;
      h := key[i]; key[i] := key[j]; key[j] := h;
      h := node[i]; node[i] := node[j]; node[j] := h
    end swap;

    procedure push(p, q);
      value p, q; integer p, q;
    begin
      integer c, par;
      size := size + 1;
      key[size] := p;
      node[size] := q;
      c := size;
    up:
      if c > 1 then
      begin
        par := c % 2;
        if key[c] < key[par] then
        begin
          swap(c, par);
          c := par;
          goto up
        end
      end
    end push;

    procedure pop(p, q);
      integer p, q;
    begin
      integer c, child;
      p := key[1];
      q := node[1];
      key[1] := key[size];
      node[1] := node[size];
      size := size - 1;
      c := 1;
    down:
      child := 2 * c;
      if child <= size then
      begin
        if child < size then
        begin
          if key[child+1] < key[child] then child := child + 1
        end;
        if key[child] < key[c] then
        begin
          swap(c, child);
          c := child;
          goto down
        end
      end
    end pop;

    for i := 1 step 1 until n do
    begin
      d[i] := inf;
      done[i] := false
    end;
    size := 0;
    d[src] := 0;
    push(0, src);
  next:
    if size > 0 then
    begin
      pop(dx, x);
      if !done[x] then
      begin
        done[x] := true;
        for y := 1 step 1 until n do
          if W[x,y] > 0 then
          begin
            nd := dx + len(W[x,y], x, y);
            if nd < d[y] then
            begin
              d[y] := nd;
              push(nd, y)
            end
          end
      end;
      goto next
    end
  end dijkstra;

  procedure print(x);
    value x; integer x;
  begin
    outinteger(1, x);
    outstring(1, "\n")
  end print;

  n := 10;
  inf := 1000000;
  r := 2024;
  for u := 1 step 1 until n do
    for v := 1 step 1 until n do
    begin
      W[u,v] := 0;
      if u != v then
      begin
        r := mod(75 * r + 74, 65537);
        if mod(r, 5) <= 1 then W[u,v] := mod(r, 17) + 1
      end
    end;

  dijkstra(1, rulea, dist);
  for t := 1 step 1 until n do
    print(if dist[t] < inf then dist[t] else -1);

  dijkstra(1, ruleb, dist);
  for t := 1 step 1 until n do
    print(if dist[t] < inf then dist[t] else -1);

  for u := 1 step 1 until n do
    for v := 1 step 1 until n do
      F[u,v] := if u = v then 0
                else if W[u,v] > 0 then ruleb(W[u,v], u, v)
                else inf;

  for k := 1 step 1 until n do
    for u := 1 step 1 until n do
      for v := 1 step 1 until n do
        if F[u,k] < inf & F[k,v] < inf then
        begin
          if F[u,k] + F[k,v] < F[u,v] then
            F[u,v] := F[u,k] + F[k,v]
        end;

  pairs := 0;
  for s := 1 step 1 until n do
  begin
    total := 0;
    for t := 1 step 1 until n do
      if F[s,t] < inf then
      begin
        total := total + F[s,t];
        if s != t then pairs := pairs + 1
      end;
    print(total)
  end;
  print(pairs)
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
This program has not been compiled or run, because I have no tools for executing code here.

It builds the graph as a weight matrix, where 0 means there is no edge. Dijkstra's algorithm uses a binary min-heap with lazy deletion: outdated heap entries are skipped when they are removed. The heap arrays hold 200 entries, which is enough because there are at most 91 insertions.

```algol
begin
  integer n, inf, r, u, v, s, t, k, pairs, total;
  integer array W[1:10,1:10], F[1:10,1:10], dist[1:10];

  integer procedure mod(a, m);
    value a, m; integer a, m;
    mod := a - (a % m) * m;

  integer procedure rulea(w, a, b);
    value w, a, b; integer w, a, b;
    rulea := w;

  integer procedure ruleb(w, a, b);
    value w, a, b; integer w, a, b;
    ruleb := w * w + 3 * a + b;

  procedure dijkstra(src, len, d);
    value src; integer src;
    integer procedure len;
    integer array d;
  begin
    integer array key[1:200], node[1:200];
    Boolean array done[1:10];
    integer size, i, x, y, dx, nd;

    procedure swap(i, j);
      value i, j; integer i, j;
    begin
      integer h;
      h := key[i]; key[i] := key[j]; key[j] := h;
      h := node[i]; node[i] := node[j]; node[j] := h
    end swap;

    procedure push(p, q);
      value p, q; integer p, q;
    begin
      integer c, par;
      size := size + 1;
      key[size] := p;
      node[size] := q;
      c := size;
    up:
      if c > 1 then
      begin
        par := c % 2;
        if key[c] < key[par] then
        begin
          swap(c, par);
          c := par;
          goto up
        end
      end
    end push;

    procedure pop(p, q);
      integer p, q;
    begin
      integer c, child;
      p := key[1];
      q := node[1];
      key[1] := key[size];
      node[1] := node[size];
      size := size - 1;
      c := 1;
    down:
      child := 2 * c;
      if child <= size then
      begin
        if child < size then
        begin
          if key[child+1] < key[child] then child := child + 1
        end;
        if key[child] < key[c] then
        begin
          swap(c, child);
          c := child;
          goto down
        end
      end
    end pop;

    for i := 1 step 1 until n do
    begin
      d[i] := inf;
      done[i] := false
    end;
    size := 0;
    d[src] := 0;
    push(0, src);
  next:
    if size > 0 then
    begin
      pop(dx, x);
      if !done[x] then
      begin
        done[x] := true;
        for y := 1 step 1 until n do
          if W[x,y] > 0 then
          begin
            nd := dx + len(W[x,y], x, y);
            if nd < d[y] then
            begin
              d[y] := nd;
              push(nd, y)
            end
          end
      end;
      goto next
    end
  end dijkstra;

  procedure print(x);
    value x; integer x;
  begin
    outinteger(1, x);
    outstring(1, "\n")
  end print;

  n := 10;
  inf := 1000000;
  r := 2024;
  for u := 1 step 1 until n do
    for v := 1 step 1 until n do
    begin
      W[u,v] := 0;
      if u != v then
      begin
        r := mod(75 * r + 74, 65537);
        if mod(r, 5) <= 1 then W[u,v] := mod(r, 17) + 1
      end
    end;

  dijkstra(1, rulea, dist);
  for t := 1 step 1 until n do
    print(if dist[t] < inf then dist[t] else -1);

  dijkstra(1, ruleb, dist);
  for t := 1 step 1 until n do
    print(if dist[t] < inf then dist[t] else -1);

  for u := 1 step 1 until n do
    for v := 1 step 1 until n do
      F[u,v] := if u = v then 0
                else if W[u,v] > 0 then ruleb(W[u,v], u, v)
                else inf;

  for k := 1 step 1 until n do
    for u := 1 step 1 until n do
      for v := 1 step 1 until n do
        if F[u,k] < inf & F[k,v] < inf then
        begin
          if F[u,k] + F[k,v] < F[u,v] then
            F[u,v] := F[u,k] + F[k,v]
        end;

  pairs := 0;
  for s := 1 step 1 until n do
  begin
    total := 0;
    for t := 1 step 1 until n do
      if F[s,t] < inf then
      begin
        total := total + F[s,t];
        if s != t then pairs := pairs + 1
      end;
    print(total)
  end;
  print(pairs)
end
```
````

</details>
