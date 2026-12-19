# H4 Shortest paths · Sonnet 5.5 · C_spec_full · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s03.reasoning.md) · [Program files](C_spec_full-s03/)

**Result:** correct · time 16 s · 2,460 output tokens

Condition C: full Revised Report + notes. Batch `hard-sonnet`.

## Answer: correct

**Quick review.** *What it is:* 173 lines, 7 procedures. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](C_spec_full-s03/answer.alg)

```algol
begin
    integer n, inf, u, v, k, r, s, t, sum, count;
    integer array W[1:10, 1:10], DA[1:10], DB[1:10], D[1:10, 1:10];

    integer procedure rulea(u, v, base);
        value u, v, base; integer u, v, base;
        rulea := base;

    integer procedure ruleb(u, v, base);
        value u, v, base; integer u, v, base;
        ruleb := base * base + 3 * u + v;

    procedure dijkstra(src, len, dist);
        value src; integer src; integer procedure len; integer array dist;
    begin
        integer array hkey[1:200], hnode[1:200];
        boolean array done[1:10];
        integer size, i, x, y, key, cand;

        procedure swap(a, b);
            value a, b; integer a, b;
        begin
            integer tk, tn;
            tk := hkey[a]; tn := hnode[a];
            hkey[a] := hkey[b]; hnode[a] := hnode[b];
            hkey[b] := tk; hnode[b] := tn
        end swap;

        procedure push(d, node);
            value d, node; integer d, node;
        begin
            integer c, p;
            size := size + 1;
            hkey[size] := d;
            hnode[size] := node;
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

        procedure pop(d, node);
            integer d, node;
        begin
            integer p, c;
            d := hkey[1];
            node := hnode[1];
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

        for i := 1 step 1 until n do
        begin
            dist[i] := inf;
            done[i] := false
        end;
        size := 0;
        dist[src] := 0;
        push(0, src);
        for i := i while size > 0 do
        begin
            pop(key, x);
            if !done[x] then
            begin
                done[x] := true;
                for y := 1 step 1 until n do
                begin
                    if W[x, y] > 0 then
                    begin
                        cand := dist[x] + len(x, y, W[x, y]);
                        if cand < dist[y] then
                        begin
                            dist[y] := cand;
                            push(cand, y)
                        end
                    end
                end
            end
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
            W[u, v] := 0;
            if u != v then
            begin
                r := 75 * r + 74;
                r := r - (r % 65537) * 65537;
                if r - (r % 5) * 5 <= 1 then
                    W[u, v] := r - (r % 17) * 17 + 1
            end
        end;

    dijkstra(1, rulea, DA);
    dijkstra(1, ruleb, DB);

    for u := 1 step 1 until n do
        for v := 1 step 1 until n do
        begin
            if u = v then D[u, v] := 0
            else if W[u, v] > 0 then D[u, v] := ruleb(u, v, W[u, v])
            else D[u, v] := inf
        end;

    for k := 1 step 1 until n do
        for u := 1 step 1 until n do
            for v := 1 step 1 until n do
            begin
                if D[u, k] < inf & D[k, v] < inf then
                begin
                    if D[u, k] + D[k, v] < D[u, v] then
                        D[u, v] := D[u, k] + D[k, v]
                end
            end;

    for t := 1 step 1 until n do
        print(if DA[t] < inf then DA[t] else -1);
    for t := 1 step 1 until n do
        print(if DB[t] < inf then DB[t] else -1);

    count := 0;
    for s := 1 step 1 until n do
    begin
        sum := 0;
        for t := 1 step 1 until n do
        begin
            if D[s, t] < inf then
            begin
                sum := sum + D[s, t];
                if s != t then count := count + 1
            end
        end;
        print(sum)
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
The program generates the edges from the pseudorandom sequence, then runs heap-based Dijkstra from node 1 under each length rule, passing the rule as a procedure parameter. It then runs Floyd-Warshall under rule B for items 3 and 4. I had no way to run code here, so it has not been compiled or tested.

The heap uses lazy deletion: an improved distance is pushed as a new entry, and outdated entries are skipped when popped. There are at most 90 edges, so a heap capacity of 200 is enough.

```algol
begin
    integer n, inf, u, v, k, r, s, t, sum, count;
    integer array W[1:10, 1:10], DA[1:10], DB[1:10], D[1:10, 1:10];

    integer procedure rulea(u, v, base);
        value u, v, base; integer u, v, base;
        rulea := base;

    integer procedure ruleb(u, v, base);
        value u, v, base; integer u, v, base;
        ruleb := base * base + 3 * u + v;

    procedure dijkstra(src, len, dist);
        value src; integer src; integer procedure len; integer array dist;
    begin
        integer array hkey[1:200], hnode[1:200];
        boolean array done[1:10];
        integer size, i, x, y, key, cand;

        procedure swap(a, b);
            value a, b; integer a, b;
        begin
            integer tk, tn;
            tk := hkey[a]; tn := hnode[a];
            hkey[a] := hkey[b]; hnode[a] := hnode[b];
            hkey[b] := tk; hnode[b] := tn
        end swap;

        procedure push(d, node);
            value d, node; integer d, node;
        begin
            integer c, p;
            size := size + 1;
            hkey[size] := d;
            hnode[size] := node;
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

        procedure pop(d, node);
            integer d, node;
        begin
            integer p, c;
            d := hkey[1];
            node := hnode[1];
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

        for i := 1 step 1 until n do
        begin
            dist[i] := inf;
            done[i] := false
        end;
        size := 0;
        dist[src] := 0;
        push(0, src);
        for i := i while size > 0 do
        begin
            pop(key, x);
            if !done[x] then
            begin
                done[x] := true;
                for y := 1 step 1 until n do
                begin
                    if W[x, y] > 0 then
                    begin
                        cand := dist[x] + len(x, y, W[x, y]);
                        if cand < dist[y] then
                        begin
                            dist[y] := cand;
                            push(cand, y)
                        end
                    end
                end
            end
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
            W[u, v] := 0;
            if u != v then
            begin
                r := 75 * r + 74;
                r := r - (r % 65537) * 65537;
                if r - (r % 5) * 5 <= 1 then
                    W[u, v] := r - (r % 17) * 17 + 1
            end
        end;

    dijkstra(1, rulea, DA);
    dijkstra(1, ruleb, DB);

    for u := 1 step 1 until n do
        for v := 1 step 1 until n do
        begin
            if u = v then D[u, v] := 0
            else if W[u, v] > 0 then D[u, v] := ruleb(u, v, W[u, v])
            else D[u, v] := inf
        end;

    for k := 1 step 1 until n do
        for u := 1 step 1 until n do
            for v := 1 step 1 until n do
            begin
                if D[u, k] < inf & D[k, v] < inf then
                begin
                    if D[u, k] + D[k, v] < D[u, v] then
                        D[u, v] := D[u, k] + D[k, v]
                end
            end;

    for t := 1 step 1 until n do
        print(if DA[t] < inf then DA[t] else -1);
    for t := 1 step 1 until n do
        print(if DB[t] < inf then DB[t] else -1);

    count := 0;
    for s := 1 step 1 until n do
    begin
        sum := 0;
        for t := 1 step 1 until n do
        begin
            if D[s, t] < inf then
            begin
                sum := sum + D[s, t];
                if s != t then count := count + 1
            end
        end;
        print(sum)
    end;
    print(count)
end
```
````

</details>
