# T4 own + sort · Sonnet 5.5 · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** correct · time 9 s · 1,196 output tokens

Condition A: implementation notes only. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 85 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](A_notes-s02/answer.alg)

```algol
begin
    integer procedure random(restart);
        value restart;
        Boolean restart;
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
        value n;
        integer n;
        integer array a;
        Boolean procedure before;
    begin
        integer i, j, key;
        for i := 2 step 1 until n do
        begin
            key := a[i];
            j := i - 1;
        again:
            if j >= 1 then
            begin
                if before(key, a[j]) then
                begin
                    a[j + 1] := a[j];
                    j := j - 1;
                    goto again
                end
            end;
            a[j + 1] := key
        end
    end sort;

    Boolean procedure less(x, y);
        value x, y;
        integer x, y;
    begin
        less := x < y
    end less;

    Boolean procedure modless(x, y);
        value x, y;
        integer x, y;
    begin
        integer mx, my;
        mx := x - (x % 100) * 100;
        my := y - (y % 100) * 100;
        modless := mx < my | (mx = my & x > y)
    end modless;

    procedure print(a, n);
        value n;
        integer n;
        integer array a;
    begin
        integer i;
        for i := 1 step 1 until n do
        begin
            outinteger(1, a[i]);
            outstring(1, "\n")
        end
    end print;

    integer array v[1:20];
    integer k, dummy;

    dummy := random(true);
    for k := 1 step 1 until 20 do
        v[k] := random(false);

    sort(v, 20, less);
    print(v, 20);
    sort(v, 20, modless);
    print(v, 20)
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
This program uses an `own` variable to keep the generator state inside `random`, and passes the comparison function to an insertion sort. I haven't compiled or run it.

```algol
begin
    integer procedure random(restart);
        value restart;
        Boolean restart;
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
        value n;
        integer n;
        integer array a;
        Boolean procedure before;
    begin
        integer i, j, key;
        for i := 2 step 1 until n do
        begin
            key := a[i];
            j := i - 1;
        again:
            if j >= 1 then
            begin
                if before(key, a[j]) then
                begin
                    a[j + 1] := a[j];
                    j := j - 1;
                    goto again
                end
            end;
            a[j + 1] := key
        end
    end sort;

    Boolean procedure less(x, y);
        value x, y;
        integer x, y;
    begin
        less := x < y
    end less;

    Boolean procedure modless(x, y);
        value x, y;
        integer x, y;
    begin
        integer mx, my;
        mx := x - (x % 100) * 100;
        my := y - (y % 100) * 100;
        modless := mx < my | (mx = my & x > y)
    end modless;

    procedure print(a, n);
        value n;
        integer n;
        integer array a;
    begin
        integer i;
        for i := 1 step 1 until n do
        begin
            outinteger(1, a[i]);
            outstring(1, "\n")
        end
    end print;

    integer array v[1:20];
    integer k, dummy;

    dummy := random(true);
    for k := 1 step 1 until 20 do
        v[k] := random(false);

    sort(v, 20, less);
    print(v, 20);
    sort(v, 20, modless);
    print(v, 20)
end
```
````

</details>
