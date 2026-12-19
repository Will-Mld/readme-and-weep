# T4 own + sort · Sonnet 5.5 · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** correct · time 11 s · 1,204 output tokens

Condition A: implementation notes only. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 76 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s01/answer.alg)

```algol
begin
    integer array v[1:20];
    integer i, dummy;

    integer procedure random(restart);
        value restart; Boolean restart;
    begin
        own integer state;
        integer t;
        if restart then
            state := 1
        else
        begin
            t := 25173 * state + 13849;
            state := t - (t % 65536) * 65536
        end;
        random := state
    end random;

    procedure sort(a, n, before);
        value n; integer n;
        integer array a;
        Boolean procedure before;
    begin
        integer i, j, key;
        for i := 2 step 1 until n do
        begin
            key := a[i];
            j := i - 1;
        shift:
            if j >= 1 then
            begin
                if before(key, a[j]) then
                begin
                    a[j + 1] := a[j];
                    j := j - 1;
                    goto shift
                end
            end;
            a[j + 1] := key
        end
    end sort;

    Boolean procedure less(x, y);
        value x, y; integer x, y;
    less := x < y;

    Boolean procedure bymod(x, y);
        value x, y; integer x, y;
    begin
        integer p, q;
        p := x - (x % 100) * 100;
        q := y - (y % 100) * 100;
        bymod := p < q | (p = q & x > y)
    end bymod;

    procedure print;
    begin
        integer k;
        for k := 1 step 1 until 20 do
        begin
            outinteger(1, v[k]);
            outstring(1, "\n")
        end
    end print;

    dummy := random(true);
    for i := 1 step 1 until 20 do
        v[i] := random(false);

    sort(v, 20, less);
    print;
    sort(v, 20, bymod);
    print
end
```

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
This program has not been compiled or run, since I have no tools for that here.

```algol
begin
    integer array v[1:20];
    integer i, dummy;

    integer procedure random(restart);
        value restart; Boolean restart;
    begin
        own integer state;
        integer t;
        if restart then
            state := 1
        else
        begin
            t := 25173 * state + 13849;
            state := t - (t % 65536) * 65536
        end;
        random := state
    end random;

    procedure sort(a, n, before);
        value n; integer n;
        integer array a;
        Boolean procedure before;
    begin
        integer i, j, key;
        for i := 2 step 1 until n do
        begin
            key := a[i];
            j := i - 1;
        shift:
            if j >= 1 then
            begin
                if before(key, a[j]) then
                begin
                    a[j + 1] := a[j];
                    j := j - 1;
                    goto shift
                end
            end;
            a[j + 1] := key
        end
    end sort;

    Boolean procedure less(x, y);
        value x, y; integer x, y;
    less := x < y;

    Boolean procedure bymod(x, y);
        value x, y; integer x, y;
    begin
        integer p, q;
        p := x - (x % 100) * 100;
        q := y - (y % 100) * 100;
        bymod := p < q | (p = q & x > y)
    end bymod;

    procedure print;
    begin
        integer k;
        for k := 1 step 1 until 20 do
        begin
            outinteger(1, v[k]);
            outstring(1, "\n")
        end
    end print;

    dummy := random(true);
    for i := 1 step 1 until 20 do
        v[i] := random(false);

    sort(v, 20, less);
    print;
    sort(v, 20, bymod);
    print
end
```

The state is declared as `own integer state` inside `random`, so it keeps its value between calls. The first call, `random(true)`, initialises it.

`outinteger` writes a space after each number, so each output line ends with a trailing space.
````

</details>
