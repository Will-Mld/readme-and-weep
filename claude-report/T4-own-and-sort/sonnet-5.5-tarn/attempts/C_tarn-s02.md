# T4 own + sort · Sonnet 5.5 · C_tarn · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s02.reasoning.md) · [Program files](C_tarn-s02/)

**Result:** correct · time 15 s · 1,930 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 58 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s02/answer.tarn)

```tarn
ova
    kam gos v[1:20];
    kam i, first;

    kam mib random(restart); yor restart; hep restart;
    ova
        sul kam state;
        zu restart ba
            state := 1
        ko ova
            state := 25173 * state + 13849;
            state := state - (state % 65536) * 65536
        eki;
        random := state
    eki;

    mib sort(a, n, before); yor n; kam gos a; kam n; hep mib before;
    ova
        kam p, q, t;
        tiv p := 1 nep 1 lum n - 1 ra
            tiv q := 1 nep 1 lum n - p ra
                zu before(a[q+1], a[q]) ba
                ova
                    t := a[q];
                    a[q] := a[q+1];
                    a[q+1] := t
                eki
    eki;

    kam mib rem(x, m); yor x, m; kam x, m;
        rem := x - (x % m) * m;

    hep mib ascending(x, y); yor x, y; kam x, y;
        ascending := x < y;

    hep mib bylastdigits(x, y); yor x, y; kam x, y;
        bylastdigits := rem(x, 100) < rem(y, 100)
                        | rem(x, 100) = rem(y, 100) & x > y;

    first := random(jiv);
    tiv i := 1 nep 1 lum 20 ra
        v[i] := random(kuz);

    sort(v, 20, ascending);
    tiv i := 1 nep 1 lum 20 ra
    ova
        emitn(1, v[i]);
        emits(1, "\n")
    eki;

    sort(v, 20, bylastdigits);
    tiv i := 1 nep 1 lum 20 ra
    ova
        emitn(1, v[i]);
        emits(1, "\n")
    eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
    integer array v[1:20];
    integer i, first;

    integer procedure random(restart); value restart; Boolean restart;
    begin
        own integer state;
        if restart then
            state := 1
        else begin
            state := 25173 * state + 13849;
            state := state - (state % 65536) * 65536
        end;
        random := state
    end;

    procedure sort(a, n, before); value n; integer array a; integer n; Boolean procedure before;
    begin
        integer p, q, t;
        for p := 1 step 1 until n - 1 do
            for q := 1 step 1 until n - p do
                if before(a[q+1], a[q]) then
                begin
                    t := a[q];
                    a[q] := a[q+1];
                    a[q+1] := t
                end
    end;

    integer procedure rem(x, m); value x, m; integer x, m;
        rem := x - (x % m) * m;

    Boolean procedure ascending(x, y); value x, y; integer x, y;
        ascending := x < y;

    Boolean procedure bylastdigits(x, y); value x, y; integer x, y;
        bylastdigits := rem(x, 100) < rem(y, 100)
                        | rem(x, 100) = rem(y, 100) & x > y;

    first := random(true);
    for i := 1 step 1 until 20 do
        v[i] := random(false);

    sort(v, 20, ascending);
    for i := 1 step 1 until 20 do
    begin
        outinteger(1, v[i]);
        outstring(1, "\n")
    end;

    sort(v, 20, bylastdigits);
    for i := 1 step 1 until 20 do
    begin
        outinteger(1, v[i]);
        outstring(1, "\n")
    end
end
```

</details>

Program output:

```
3882 
8573 
14513 
16421 
19417 
20196 
20919 
21259 
26076 
30502 
32824 
35284 
36303 
39022 
44130 
45005 
51934 
61087 
63139 
65216 
30502 
36303 
45005 
14513 
65216 
19417 
20919 
16421 
39022 
32824 
[... 40 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```tarn
ova
    kam gos v[1:20];
    kam i, first;

    kam mib random(restart); yor restart; hep restart;
    ova
        sul kam state;
        zu restart ba
            state := 1
        ko ova
            state := 25173 * state + 13849;
            state := state - (state % 65536) * 65536
        eki;
        random := state
    eki;

    mib sort(a, n, before); yor n; kam gos a; kam n; hep mib before;
    ova
        kam p, q, t;
        tiv p := 1 nep 1 lum n - 1 ra
            tiv q := 1 nep 1 lum n - p ra
                zu before(a[q+1], a[q]) ba
                ova
                    t := a[q];
                    a[q] := a[q+1];
                    a[q+1] := t
                eki
    eki;

    kam mib rem(x, m); yor x, m; kam x, m;
        rem := x - (x % m) * m;

    hep mib ascending(x, y); yor x, y; kam x, y;
        ascending := x < y;

    hep mib bylastdigits(x, y); yor x, y; kam x, y;
        bylastdigits := rem(x, 100) < rem(y, 100)
                        | rem(x, 100) = rem(y, 100) & x > y;

    first := random(jiv);
    tiv i := 1 nep 1 lum 20 ra
        v[i] := random(kuz);

    sort(v, 20, ascending);
    tiv i := 1 nep 1 lum 20 ra
    ova
        emitn(1, v[i]);
        emits(1, "\n")
    eki;

    sort(v, 20, bylastdigits);
    tiv i := 1 nep 1 lum 20 ra
    ova
        emitn(1, v[i]);
        emits(1, "\n")
    eki
eki
```
````

</details>
