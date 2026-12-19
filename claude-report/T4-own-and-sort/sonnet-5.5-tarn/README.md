# T4 own + sort × Sonnet 5.5 in Tarn

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C-Tarn 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 3/3 |  | – | 14 s | [C_tarn.txt](prompts/C_tarn.txt) |

## Best program

From [C_tarn-s02](attempts/C_tarn-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 58 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* none found by the automatic checks.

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
| [C_tarn-s01](attempts/C_tarn-s01.md) | correct | ok | 73 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [C_tarn-s02](attempts/C_tarn-s02.md) | correct | ok | 58 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [C_tarn-s03](attempts/C_tarn-s03.md) | correct | ok | 84 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
