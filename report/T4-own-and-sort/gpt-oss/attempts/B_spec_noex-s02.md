# T4 own + sort · gpt-oss:latest · B_spec_noex · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s02.reasoning.md) · [Program files](B_spec_noex-s02/)

**Result:** correct · time 14.8 min · 22,483 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 2017.

## Answer: correct

**Quick review.** *What it is:* 77 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

File: [answer.alg](B_spec_noex-s02/answer.alg)

```algol
begin
    integer array a[1 : 20];
    integer i;
    integer procedure random(restart);
        value restart;
        Boolean restart;
    begin
        own integer state;
        integer tmp;
        if restart then
            begin
                state := 1;
                random := state
            end
        else
            begin
                tmp := 25173 * state + 13849;
                state := tmp - 65536 * (tmp % 65536);
                random := state
            end
    end;
    Boolean procedure before(x, y);
        value x, y;
        integer x, y;
    begin
        if x < y then
            before := true
        else
            before := false
    end;
    Boolean procedure before2(x, y);
        value x, y;
        integer x, y;
    begin
        integer rx, ry;
        rx := x - 100 * (x % 100);
        ry := y - 100 * (y % 100);
        if rx < ry then
            before2 := true
        else if rx = ry & x > y then
            before2 := true
        else
            before2 := false
    end;
    procedure sort(a, n, before);
        value n;
        integer array a;
        integer n;
        Boolean procedure before;
    begin
        integer i, j, temp;
        for i := 1 step 1 until n-1 do
            for j := 1 step 1 until n-i do
                if before(a[j+1], a[j]) then
                    begin
                        temp := a[j];
                        a[j] := a[j+1];
                        a[j+1] := temp
                    end
    end;
    random(true);
    for i := 1 step 1 until 20 do
        a[i] := random(false);
    sort(a, 20, before);
    for i := 1 step 1 until 20 do
        begin
            outinteger(1, a[i]);
            outstring(1, "\n")
        end;
    sort(a, 20, before2);
    for i := 1 step 1 until 20 do
        begin
            outinteger(1, a[i]);
            outstring(1, "\n")
        end;
end.
```

MARST messages:

```
prog.alg:76: warning: unlabelled dummy statement
prog.alg:76: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:76: warning: comment sequence following 'end' terminated by eof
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
```algol
begin
    integer array a[1 : 20];
    integer i;
    integer procedure random(restart);
        value restart;
        Boolean restart;
    begin
        own integer state;
        integer tmp;
        if restart then
            begin
                state := 1;
                random := state
            end
        else
            begin
                tmp := 25173 * state + 13849;
                state := tmp - 65536 * (tmp % 65536);
                random := state
            end
    end;
    Boolean procedure before(x, y);
        value x, y;
        integer x, y;
    begin
        if x < y then
            before := true
        else
            before := false
    end;
    Boolean procedure before2(x, y);
        value x, y;
        integer x, y;
    begin
        integer rx, ry;
        rx := x - 100 * (x % 100);
        ry := y - 100 * (y % 100);
        if rx < ry then
            before2 := true
        else if rx = ry & x > y then
            before2 := true
        else
            before2 := false
    end;
    procedure sort(a, n, before);
        value n;
        integer array a;
        integer n;
        Boolean procedure before;
    begin
        integer i, j, temp;
        for i := 1 step 1 until n-1 do
            for j := 1 step 1 until n-i do
                if before(a[j+1], a[j]) then
                    begin
                        temp := a[j];
                        a[j] := a[j+1];
                        a[j+1] := temp
                    end
    end;
    random(true);
    for i := 1 step 1 until 20 do
        a[i] := random(false);
    sort(a, 20, before);
    for i := 1 step 1 until 20 do
        begin
            outinteger(1, a[i]);
            outstring(1, "\n")
        end;
    sort(a, 20, before2);
    for i := 1 step 1 until 20 do
        begin
            outinteger(1, a[i]);
            outstring(1, "\n")
        end;
end.
```
````

</details>
