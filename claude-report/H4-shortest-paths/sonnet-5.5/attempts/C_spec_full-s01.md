# H4 Shortest paths · Sonnet 5.5 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** correct · time 20 s · 2,620 output tokens

Condition C: full Revised Report + notes. Batch `hard-sonnet`.

## Answer: correct

**Quick review.** *What it is:* 182 lines, 6 procedures. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
  integer array W[1:10,1:10], d[1:10,1:10];
  integer array distA[1:10], distB[1:10];
  integer u, v, r, i, j, k, inf, sum, count;

  integer procedure ruleA(a, b, c);
    value a, b, c;
    integer a, b, c;
    ruleA := c;

  integer procedure ruleB(a, b, c);
    value a, b, c;
    integer a, b, c;
    ruleB := c * c + 3 * a + b;

  procedure dijkstra(source, rule, dist);
    value source;
    integer source;
    integer procedure rule;
    integer array dist;
  begin
    integer array hkey[1:200], hnode[1:200];
    Boolean array done[1:10];
    integer size, x, y, key, q, z, nd;

    procedure swap(a, b);
      value a, b;
      integer a, b;
    begin
      integer t;
      t := hkey[a]; hkey[a] := hkey[b]; hkey[b] := t;
      t := hnode[a]; hnode[a] := hnode[b]; hnode[b] := t
    end swap;

    procedure push(kk, nn);
      value kk, nn;
      integer kk, nn;
    begin
      integer c, p;
      size := size + 1;
      hkey[size] := kk;
      hnode[size] := nn;
      c := size;
    up:
      if c > 1 then
      begin
        p := c % 2;
        if hkey[c] < hkey[p] then
        begin
          swap(c, p);
          c := p;
          goto up
        end
      end
    end push;

    procedure pop(kk, nn);
      integer kk, nn;
    begin
      integer p, c;
      kk := hkey[1];
      nn := hnode[1];
      hkey[1] := hkey[size];
      hnode[1] := hnode[size];
      size := size - 1;
      p := 1;
    down:
      c := 2 * p;
      if c <= size then
      begin
        if c < size then
        begin
          if hkey[c+1] < hkey[c] then c := c + 1
        end;
        if hkey[c] < hkey[p] then
        begin
          swap(c, p);
          p := c;
          goto down
        end
      end
    end pop;

    for x := 1 step 1 until 10 do
    begin
      dist[x] := inf;
      done[x] := false
    end;
    size := 0;
    dist[source] := 0;
    push(0, source);
    for q := size while q > 0 do
    begin
      pop(key, x);
      if !done[x] then
      begin
        done[x] := true;
        for y := 1 step 1 until 10 do
        begin
          z := W[x,y];
          if z > 0 then
          begin
            nd := dist[x] + rule(x, y, z);
            if nd < dist[y] then
            begin
              dist[y] := nd;
              push(nd, y)
            end
          end
        end
      end
    end
  end dijkstra;

  inf := 1000000000;
  r := 2024;
  for u := 1 step 1 until 10 do
    for v := 1 step 1 until 10 do
    begin
      W[u,v] := 0;
      if u != v then
      begin
        r := 75 * r + 74;
        r := r - (r % 65537) * 65537;
        k := r - (r % 5) * 5;
        if k = 0 | k = 1 then W[u,v] := r - (r % 17) * 17 + 1
      end
    end;

  dijkstra(1, ruleA, distA);
  dijkstra(1, ruleB, distB);

  for i := 1 step 1 until 10 do
  begin
    if distA[i] = inf then outinteger(1, -1)
    else outinteger(1, distA[i]);
    outstring(1, "\n")
  end;
  for i := 1 step 1 until 10 do
  begin
    if distB[i] = inf then outinteger(1, -1)
    else outinteger(1, distB[i]);
    outstring(1, "\n")
  end;

  for i := 1 step 1 until 10 do
    for j := 1 step 1 until 10 do
    begin
      if i = j then d[i,j] := 0
      else if W[i,j] > 0 then d[i,j] := ruleB(i, j, W[i,j])
      else d[i,j] := inf
    end;

  for k := 1 step 1 until 10 do
    for i := 1 step 1 until 10 do
      for j := 1 step 1 until 10 do
      begin
        if d[i,k] < inf & d[k,j] < inf then
        begin
          if d[i,k] + d[k,j] < d[i,j] then d[i,j] := d[i,k] + d[k,j]
        end
      end;

  count := 0;
  for i := 1 step 1 until 10 do
  begin
    sum := 0;
    for j := 1 step 1 until 10 do
    begin
      if d[i,j] < inf then
      begin
        sum := sum + d[i,j];
        if i != j then count := count + 1
      end
    end;
    outinteger(1, sum);
    outstring(1, "\n")
  end;
  outinteger(1, count);
  outstring(1, "\n")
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
This program implements both length rules as `integer procedure`s that are passed into a single heap-based Dijkstra procedure. The heap uses lazy deletion: outdated entries are skipped when popped. At most 91 entries can ever be pushed, so an array size of 200 is enough. I have not compiled or run it, since I have no tool for that here.

```algol
begin
  integer array W[1:10,1:10], d[1:10,1:10];
  integer array distA[1:10], distB[1:10];
  integer u, v, r, i, j, k, inf, sum, count;

  integer procedure ruleA(a, b, c);
    value a, b, c;
    integer a, b, c;
    ruleA := c;

  integer procedure ruleB(a, b, c);
    value a, b, c;
    integer a, b, c;
    ruleB := c * c + 3 * a + b;

  procedure dijkstra(source, rule, dist);
    value source;
    integer source;
    integer procedure rule;
    integer array dist;
  begin
    integer array hkey[1:200], hnode[1:200];
    Boolean array done[1:10];
    integer size, x, y, key, q, z, nd;

    procedure swap(a, b);
      value a, b;
      integer a, b;
    begin
      integer t;
      t := hkey[a]; hkey[a] := hkey[b]; hkey[b] := t;
      t := hnode[a]; hnode[a] := hnode[b]; hnode[b] := t
    end swap;

    procedure push(kk, nn);
      value kk, nn;
      integer kk, nn;
    begin
      integer c, p;
      size := size + 1;
      hkey[size] := kk;
      hnode[size] := nn;
      c := size;
    up:
      if c > 1 then
      begin
        p := c % 2;
        if hkey[c] < hkey[p] then
        begin
          swap(c, p);
          c := p;
          goto up
        end
      end
    end push;

    procedure pop(kk, nn);
      integer kk, nn;
    begin
      integer p, c;
      kk := hkey[1];
      nn := hnode[1];
      hkey[1] := hkey[size];
      hnode[1] := hnode[size];
      size := size - 1;
      p := 1;
    down:
      c := 2 * p;
      if c <= size then
      begin
        if c < size then
        begin
          if hkey[c+1] < hkey[c] then c := c + 1
        end;
        if hkey[c] < hkey[p] then
        begin
          swap(c, p);
          p := c;
          goto down
        end
      end
    end pop;

    for x := 1 step 1 until 10 do
    begin
      dist[x] := inf;
      done[x] := false
    end;
    size := 0;
    dist[source] := 0;
    push(0, source);
    for q := size while q > 0 do
    begin
      pop(key, x);
      if !done[x] then
      begin
        done[x] := true;
        for y := 1 step 1 until 10 do
        begin
          z := W[x,y];
          if z > 0 then
          begin
            nd := dist[x] + rule(x, y, z);
            if nd < dist[y] then
            begin
              dist[y] := nd;
              push(nd, y)
            end
          end
        end
      end
    end
  end dijkstra;

  inf := 1000000000;
  r := 2024;
  for u := 1 step 1 until 10 do
    for v := 1 step 1 until 10 do
    begin
      W[u,v] := 0;
      if u != v then
      begin
        r := 75 * r + 74;
        r := r - (r % 65537) * 65537;
        k := r - (r % 5) * 5;
        if k = 0 | k = 1 then W[u,v] := r - (r % 17) * 17 + 1
      end
    end;

  dijkstra(1, ruleA, distA);
  dijkstra(1, ruleB, distB);

  for i := 1 step 1 until 10 do
  begin
    if distA[i] = inf then outinteger(1, -1)
    else outinteger(1, distA[i]);
    outstring(1, "\n")
  end;
  for i := 1 step 1 until 10 do
  begin
    if distB[i] = inf then outinteger(1, -1)
    else outinteger(1, distB[i]);
    outstring(1, "\n")
  end;

  for i := 1 step 1 until 10 do
    for j := 1 step 1 until 10 do
    begin
      if i = j then d[i,j] := 0
      else if W[i,j] > 0 then d[i,j] := ruleB(i, j, W[i,j])
      else d[i,j] := inf
    end;

  for k := 1 step 1 until 10 do
    for i := 1 step 1 until 10 do
      for j := 1 step 1 until 10 do
      begin
        if d[i,k] < inf & d[k,j] < inf then
        begin
          if d[i,k] + d[k,j] < d[i,j] then d[i,j] := d[i,k] + d[k,j]
        end
      end;

  count := 0;
  for i := 1 step 1 until 10 do
  begin
    sum := 0;
    for j := 1 step 1 until 10 do
    begin
      if d[i,j] < inf then
      begin
        sum := sum + d[i,j];
        if i != j then count := count + 1
      end
    end;
    outinteger(1, sum);
    outstring(1, "\n")
  end;
  outinteger(1, count);
  outstring(1, "\n")
end
```
````

</details>
