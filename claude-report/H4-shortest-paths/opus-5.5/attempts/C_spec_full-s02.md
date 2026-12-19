# H4 Shortest paths · Opus 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** correct · time 20 s · 2,504 output tokens

Condition C: full Revised Report + notes. Batch `hard`.

## Answer: correct

**Quick review.** *What it is:* 171 lines, 8 procedures. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
  integer array w[1:10,1:10], d[1:10,1:10], dist[1:10];
  integer r, u, v, k, s, sum, cnt, inf;

  integer procedure mod(a, b);
    value a, b; integer a, b;
    mod := a - (a % b) * b;

  integer procedure rulea(bw, x, y);
    value bw, x, y; integer bw, x, y;
    rulea := bw;

  integer procedure ruleb(bw, x, y);
    value bw, x, y; integer bw, x, y;
    ruleb := bw * bw + 3 * x + y;

  procedure print(n);
    value n; integer n;
    begin
      outinteger(1, n);
      outstring(1, "\n")
    end;

  procedure dijkstra(len, src);
    value src; integer src;
    integer procedure len;
    begin
      integer array hk, hn[1:200];
      integer size, key, node, j, nd;

      procedure push(pk, pn);
        value pk, pn; integer pk, pn;
        begin
          integer i, p;
          size := size + 1;
          i := size;
        up:
          if i > 1 then
          begin
            p := i % 2;
            if hk[p] > pk then
            begin
              hk[i] := hk[p];
              hn[i] := hn[p];
              i := p;
              go to up
            end
          end;
          hk[i] := pk;
          hn[i] := pn
        end;

      procedure pop;
        begin
          integer i, c, lastk, lastn;
          key := hk[1];
          node := hn[1];
          lastk := hk[size];
          lastn := hn[size];
          size := size - 1;
          i := 1;
        down:
          c := 2 * i;
          if c <= size then
          begin
            if c < size then
            begin
              if hk[c+1] < hk[c] then c := c + 1
            end;
            if hk[c] < lastk then
            begin
              hk[i] := hk[c];
              hn[i] := hn[c];
              i := c;
              go to down
            end
          end;
          hk[i] := lastk;
          hn[i] := lastn
        end;

      for j := 1 step 1 until 10 do dist[j] := inf;
      dist[src] := 0;
      size := 0;
      push(0, src);
    next:
      if size > 0 then
      begin
        pop;
        if key = dist[node] then
        begin
          for j := 1 step 1 until 10 do
          begin
            if w[node,j] > 0 then
            begin
              nd := key + len(w[node,j], node, j);
              if nd < dist[j] then
              begin
                dist[j] := nd;
                push(nd, j)
              end
            end
          end
        end;
        go to next
      end
    end;

  procedure printdist;
    begin
      integer j;
      for j := 1 step 1 until 10 do
      begin
        if dist[j] < inf then print(dist[j]) else print(-1)
      end
    end;

  inf := 1000000000;
  r := 2024;
  for u := 1 step 1 until 10 do
    for v := 1 step 1 until 10 do
    begin
      w[u,v] := 0;
      if u != v then
      begin
        r := mod(75 * r + 74, 65537);
        if mod(r, 5) <= 1 then w[u,v] := mod(r, 17) + 1
      end
    end;

  dijkstra(rulea, 1);
  printdist;
  dijkstra(ruleb, 1);
  printdist;

  for u := 1 step 1 until 10 do
    for v := 1 step 1 until 10 do
    begin
      if u = v then d[u,v] := 0
      else if w[u,v] > 0 then d[u,v] := ruleb(w[u,v], u, v)
      else d[u,v] := inf
    end;

  for k := 1 step 1 until 10 do
    for u := 1 step 1 until 10 do
      for v := 1 step 1 until 10 do
      begin
        if d[u,k] < inf & d[k,v] < inf then
        begin
          if d[u,k] + d[k,v] < d[u,v] then
            d[u,v] := d[u,k] + d[k,v]
        end
      end;

  cnt := 0;
  for s := 1 step 1 until 10 do
  begin
    sum := 0;
    for v := 1 step 1 until 10 do
    begin
      if d[s,v] < inf then
      begin
        sum := sum + d[s,v];
        if s != v then cnt := cnt + 1
      end
    end;
    print(sum)
  end;
  print(cnt)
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
The program builds the graph into a weight matrix (0 means no edge). It then runs a heap-based Dijkstra with the length rule passed as a procedure parameter, followed by Floyd-Warshall under rule B. I have not compiled or run it.

```algol
begin
  integer array w[1:10,1:10], d[1:10,1:10], dist[1:10];
  integer r, u, v, k, s, sum, cnt, inf;

  integer procedure mod(a, b);
    value a, b; integer a, b;
    mod := a - (a % b) * b;

  integer procedure rulea(bw, x, y);
    value bw, x, y; integer bw, x, y;
    rulea := bw;

  integer procedure ruleb(bw, x, y);
    value bw, x, y; integer bw, x, y;
    ruleb := bw * bw + 3 * x + y;

  procedure print(n);
    value n; integer n;
    begin
      outinteger(1, n);
      outstring(1, "\n")
    end;

  procedure dijkstra(len, src);
    value src; integer src;
    integer procedure len;
    begin
      integer array hk, hn[1:200];
      integer size, key, node, j, nd;

      procedure push(pk, pn);
        value pk, pn; integer pk, pn;
        begin
          integer i, p;
          size := size + 1;
          i := size;
        up:
          if i > 1 then
          begin
            p := i % 2;
            if hk[p] > pk then
            begin
              hk[i] := hk[p];
              hn[i] := hn[p];
              i := p;
              go to up
            end
          end;
          hk[i] := pk;
          hn[i] := pn
        end;

      procedure pop;
        begin
          integer i, c, lastk, lastn;
          key := hk[1];
          node := hn[1];
          lastk := hk[size];
          lastn := hn[size];
          size := size - 1;
          i := 1;
        down:
          c := 2 * i;
          if c <= size then
          begin
            if c < size then
            begin
              if hk[c+1] < hk[c] then c := c + 1
            end;
            if hk[c] < lastk then
            begin
              hk[i] := hk[c];
              hn[i] := hn[c];
              i := c;
              go to down
            end
          end;
          hk[i] := lastk;
          hn[i] := lastn
        end;

      for j := 1 step 1 until 10 do dist[j] := inf;
      dist[src] := 0;
      size := 0;
      push(0, src);
    next:
      if size > 0 then
      begin
        pop;
        if key = dist[node] then
        begin
          for j := 1 step 1 until 10 do
          begin
            if w[node,j] > 0 then
            begin
              nd := key + len(w[node,j], node, j);
              if nd < dist[j] then
              begin
                dist[j] := nd;
                push(nd, j)
              end
            end
          end
        end;
        go to next
      end
    end;

  procedure printdist;
    begin
      integer j;
      for j := 1 step 1 until 10 do
      begin
        if dist[j] < inf then print(dist[j]) else print(-1)
      end
    end;

  inf := 1000000000;
  r := 2024;
  for u := 1 step 1 until 10 do
    for v := 1 step 1 until 10 do
    begin
      w[u,v] := 0;
      if u != v then
      begin
        r := mod(75 * r + 74, 65537);
        if mod(r, 5) <= 1 then w[u,v] := mod(r, 17) + 1
      end
    end;

  dijkstra(rulea, 1);
  printdist;
  dijkstra(ruleb, 1);
  printdist;

  for u := 1 step 1 until 10 do
    for v := 1 step 1 until 10 do
    begin
      if u = v then d[u,v] := 0
      else if w[u,v] > 0 then d[u,v] := ruleb(w[u,v], u, v)
      else d[u,v] := inf
    end;

  for k := 1 step 1 until 10 do
    for u := 1 step 1 until 10 do
      for v := 1 step 1 until 10 do
      begin
        if d[u,k] < inf & d[k,v] < inf then
        begin
          if d[u,k] + d[k,v] < d[u,v] then
            d[u,v] := d[u,k] + d[k,v]
        end
      end;

  cnt := 0;
  for s := 1 step 1 until 10 do
  begin
    sum := 0;
    for v := 1 step 1 until 10 do
    begin
      if d[s,v] < inf then
      begin
        sum := sum + d[s,v];
        if s != v then cnt := cnt + 1
      end
    end;
    print(sum)
  end;
  print(cnt)
end
```
````

</details>
