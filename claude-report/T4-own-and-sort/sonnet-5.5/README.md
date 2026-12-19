# T4 own + sort × Sonnet 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (A 3/3 · C 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 3/3 |  | – | 9 s | [A_notes.txt](prompts/A_notes.txt) |
| C `C_spec_full` | full Revised Report + notes | 3/3 |  | – | 9 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [A_notes-s01](attempts/A_notes-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 76 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* none found by the automatic checks.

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

Output:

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
44130 
51934 
63139 
21259 
8573 
26076 
3882 
35284 
61087 
20196
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | correct | ok | 76 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [A_notes-s02](attempts/A_notes-s02.md) | correct | ok | 85 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [A_notes-s03](attempts/A_notes-s03.md) | correct | ok | 80 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 79 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 76 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 88 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
