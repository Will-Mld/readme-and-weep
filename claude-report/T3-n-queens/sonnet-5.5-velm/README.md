# T3 N-queens × Sonnet 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 3/3 |  | – | 14 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 0/3 |  | wrong output 2, rejected by the translator 1 | 34 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 15 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s03](attempts/C_velm-s03.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 39 lines, 1 procedure; recursive place; Boolean arrays.

*Automatic checks:* none found by the automatic checks.

```velm
soru
    tek n, count, k;
    cay hup col[1:11];
    cay hup up[2:21];
    cay hup down[-9:10];

    dov place(r); tek r;
    soru
        tek c;
        kiv r = n+1 dau
            count := count+1
        mez
            rax c := 1 jeb 1 gom n+1 pul
                kiv !col[c] & !up[r+c] & !down[r-c] dau
                soru
                    col[c] := lej;
                    up[r+c] := lej;
                    down[r-c] := lej;
                    place(r+1);
                    col[c] := pyx;
                    up[r+c] := pyx;
                    down[r-c] := pyx
                nelo
    nelo;

    rax k := 1 jeb 1 gom 11 pul col[k] := pyx;
    rax k := 2 jeb 1 gom 21 pul up[k] := pyx;
    rax k := -9 jeb 1 gom 10 pul down[k] := pyx;

    rax n := 1 jeb 1 gom 11 pul
    soru
        count := 0;
        place(1);
        skn(1, n);
        skn(1, count);
        sks(1, "\n")
    nelo
nelo
```

Output:

```
1 1 
2 0 
3 0 
4 2 
5 10 
6 4 
7 40 
8 92 
9 352 
10 724
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 40 lines, 2 procedures; recursive place; array bounds computed at run time | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 42 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 39 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_velm-s01](attempts/E_velm-s01.md) | rejected by the translator | ran → tr×13 → ran → final tr | 37 lines, 1 procedure; recursive place | 3 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:6: error: invalid call by value of switch, procedure, or string 'row'`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:7: error: formal parameter 'row' multiply specified`) | guessed-keyword / ran-out-of-calls: keyword/type error without spec after compiler calls; ran out of 15 calls |
| [E_velm-s02](attempts/E_velm-s02.md) | wrong output | ran → tr×10 → ran×2 → tr×2 → final wrong | 36 lines, 1 procedure; recursive place; Boolean arrays | printed 18 numbers, 11 of 20 right; first wrong: #2 is 0, expected 1 | missed-rule (unclear) / ran-out-of-calls: wrong output after up to 15 compiler calls, no spec |
| [E_velm-s03](attempts/E_velm-s03.md) | wrong output | tr → ran → tr×11 → ran×2 → final wrong | 48 lines, 1 procedure; recursive place | printed 18 numbers, 11 of 20 right; first wrong: #2 is 0, expected 1 | missed-rule (unclear) / ran-out-of-calls: wrong output after up to 15 compiler calls, no spec |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 32 lines, 2 procedures; recursive place; Boolean arrays; array bounds computed at run time | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok → final ok | 32 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 29 lines, 1 procedure; recursive place; Boolean arrays; array bounds computed at run time | none found by the automatic checks |  |
