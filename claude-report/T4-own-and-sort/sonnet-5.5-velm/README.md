# T4 own + sort × Sonnet 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: mostly correct** (C-Velm 2/3 · E-Velm 0/3 · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 2/3 |  | rejected by the translator 1 | 22 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 0/3 |  | wrong output 3 | 38 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 22 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s01](attempts/C_velm-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 80 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* borrowed from other languages: `print`/`writeln` calls.

```velm
soru
    tek hup v[1:21];
    tek i, k;

    tek dov random(restart);
    cay restart;
    soru
        bix tek state;
        tek t;
        kiv restart dau
            state := 1
        mez
            soru
            t := (25173 * state) + 13849;
            state := t - ((t % 65536) * 65536)
            nelo;
        random := state
    nelo;

    cay dov ascending(x, y);
    tek x, y;
    ascending := x < y;

    cay dov bymod(x, y);
    tek x, y;
    soru
        tek p, q;
        p := x - ((x % 100) * 100);
        q := y - ((y % 100) * 100);
        bymod := (p < q) | ((p = q) & (x > y))
    nelo;

    dov sort(a, n, before);
    tek hup a;
    tek n;
    cay dov before;
    soru
        tek m;
        rax m := 2 jeb 1 gom n + 1 pul
            soru
                tek key, j;
                key := a[m];
                j := m - 1;
            next:
                kiv j > 0 dau
                    soru
                    kiv before(key, a[j]) dau
                        soru
                        a[j + 1] := a[j];
                        j := j - 1;
                        zaq next
                        nelo
                    nelo;
                a[j + 1] := key
            nelo
    nelo;

    dov print(a, n);
    tek hup a;
    tek n;
    soru
        tek m;
        rax m := 1 jeb 1 gom n + 1 pul
            soru
            skn(1, a[m]);
            sks(1, "\n")
            nelo
    nelo;

    k := random(lej);
    rax i := 1 jeb 1 gom 21 pul
        v[i] := random(pyx);

    sort(v, 20, ascending);
    print(v, 20);

    sort(v, 20, bymod);
    print(v, 20)
nelo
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
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 80 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [C_velm-s02](attempts/C_velm-s02.md) | rejected by the translator | tr | 79 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 4 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:73: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as sp`); borrowed from other languages: `print`/`writeln` calls | syntax: untyped 'hup a;' formal spec = real array; actual a is 'tek hup' -> type of array conflicts (spec 5.4.5/specifier: <type> hup needed) |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 80 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [E_velm-s01](attempts/E_velm-s01.md) | wrong output | ran → tr×10 → ran×2 → tr×2 → final wrong | 77 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | printed 38 numbers, 0 of 40 right; first wrong: #1 is 4154, expected 3882 | missed-rule (unclear) / ran-out-of-calls: wrong output after up to 15 compiler calls, no spec |
| [E_velm-s02](attempts/E_velm-s02.md) | wrong output | ran → tr×10 → ran×2 → tr×2 → final wrong | 73 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | printed 38 numbers, 0 of 40 right; first wrong: #1 is 4154, expected 3882 | missed-rule (unclear) / ran-out-of-calls: wrong output after up to 15 compiler calls, no spec |
| [E_velm-s03](attempts/E_velm-s03.md) | wrong output | ran → tr×10 → ran×2 → tr → ran → final wrong | 79 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | printed 38 numbers, 0 of 40 right; first wrong: #1 is 4154, expected 3882 | missed-rule (unclear) / ran-out-of-calls: wrong output after up to 15 compiler calls, no spec |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | tr → ok → final ok | 68 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok → final ok | 60 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 61 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
