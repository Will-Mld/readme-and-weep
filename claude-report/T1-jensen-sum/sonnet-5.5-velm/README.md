# T1 Jensen sum × Sonnet 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 3/3 |  | – | 16 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 0/3 |  | runtime error 2, rejected by the translator 1 | 37 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 20 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s02](attempts/C_velm-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 36 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument.

*Automatic checks:* none found by the automatic checks.

```velm
soru
    tek i, j, k, n;
    hup a[1:4, 1:5], b[1:5, 1:4];

    wob dov Sum(index, lo, hi, term);
        vok index, term;
        tek index, lo, hi;
        wob term;
    soru
        wob s;
        s := 0;
        rax index := lo jeb 1 gom hi + 1 pul
            s := s + term;
        Sum := s
    nelo;

    rax i := 1 jeb 1 gom 4 pul
        rax j := 1 jeb 1 gom 5 pul
        soru
            a[i, j] := i + j;
            b[j, i] := j - i
        nelo;

    skn(1, entier(Sum(i, 1, 10, i * i) + 0.5));
    sks(1, "\n");

    skr(1, Sum(k, 1, 100, 1 / k));
    sks(1, "\n");

    skn(1, entier(Sum(i, 1, 3, Sum(j, 1, 4, a[i, j] * b[j, i])) + 0.5));
    sks(1, "\n");

    skr(1, Sum(n, 1, 50, 1 / (n * (n + 1))));
    sks(1, "\n")
nelo
```

Output:

```
385 
5.18737751764 
34 
0.980392156863
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 36 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [E_velm-s01](attempts/E_velm-s01.md) | rejected by the translator | tr×3 → ran → tr×9 → ran×2 → final tr | 37 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | 12 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:12: error: type of identifier 's' in left part of assignment statement incompatible with type of assi`) | guessed-keyword / ran-out-of-calls: keyword/type error without spec after compiler calls; ran out of 15 calls |
| [E_velm-s02](attempts/E_velm-s02.md) | runtime error | ran → tr×10 → ran×2 → tr×2 → final rt-err | 33 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | runtime error: fault: real number to be converted out of integer range | missed-rule: rule 4/3/1 (unclear) / ran-out-of-calls: runtime fault/empty output after up to 15 compiler calls (rules not discovered) |
| [E_velm-s03](attempts/E_velm-s03.md) | runtime error | ran → tr×10 → ran×2 → tr×2 → final rt-err | 33 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | runtime error: fault: value of subscript expression not within declared bounds of array | missed-rule: rule 4/3/1 (unclear) / ran-out-of-calls: runtime fault/empty output after up to 15 compiler calls (rules not discovered) |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok×2 → final ok | 30 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok×2 → final ok | 31 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok×2 → final ok | 24 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
