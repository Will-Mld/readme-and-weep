# T1 Jensen sum × Opus 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: mostly correct** (A-Velm 0/5 · C-Velm 4/5 · E-Velm 2/5 · F-Velm 5/5)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A-Velm `A_velm` | the Velm notes only (keywords listed, but not what they mean) | 0/5 |  | rejected by the translator 5 | 22 s | [A_velm.txt](prompts/A_velm.txt) |
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 4/5 |  | C compile error 1 | 14 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 2/5 |  | wrong output 2, runtime error 1 | 52 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 5/5 |  | – | 14 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s01](attempts/C_velm-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 32 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument.

*Automatic checks:* none found by the automatic checks.

```velm
soru
  tek i, j, k, n;
  tek hup a[1:4, 1:5], b[1:5, 1:4];

  wob dov Sum(x, lo, hi, term);
    vok x, term;
    tek x, lo, hi;
    wob term;
  soru
    wob s;
    s := 0;
    rax x := lo jeb 1 gom hi+1 pul s := s + term;
    Sum := s
  nelo;

  rax i := 1 jeb 1 gom 4 pul
    rax j := 1 jeb 1 gom 5 pul
    soru
      a[i,j] := i + j;
      b[j,i] := j - i
    nelo;

  skr(1, Sum(i, 1, 10, i*i));
  sks(1, "\n");
  skr(1, Sum(k, 1, 100, 1/k));
  sks(1, "\n");
  skr(1, Sum(i, 1, 3, Sum(j, 1, 4, a[i,j]*b[j,i])));
  sks(1, "\n");
  skr(1, Sum(n, 1, 50, 1/(n*(n+1))));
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
| [A_velm-s01](attempts/A_velm-s01.md) | rejected by the translator | tr | 33 lines | rejected by the Velm translator: `line 12: a statement expected, found 'pul'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s02](attempts/A_velm-s02.md) | rejected by the translator | tr | 38 lines | rejected by the Velm translator: `line 12: a statement expected, found 'pul'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s03](attempts/A_velm-s03.md) | rejected by the translator | tr | 33 lines | rejected by the Velm translator: `line 12: a statement expected, found 'pul'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s04](attempts/A_velm-s04.md) | rejected by the translator | tr | 33 lines | rejected by the Velm translator: `line 12: a statement expected, found 'pul'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s05](attempts/A_velm-s05.md) | rejected by the translator | tr | 39 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | 12 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:13: error: type of identifier 's' in left part of assignment statement incompatible with type of assi`) | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 32 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | C compile error | cc | 32 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | MARST accepted it but the C compiler failed: conflicting types for ‘sigma_3’; have ‘void(void)’ | compiler-bug: MARST: procedure named sigma -> 'conflicting types for sigma_3' (C name clash); program legal by spec |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 32 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_velm-s04](attempts/C_velm-s04.md) | correct | ok | 34 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [C_velm-s05](attempts/C_velm-s05.md) | correct | ok | 35 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [E_velm-s01](attempts/E_velm-s01.md) | correct | tr → ran×2 → tr×2 → ran → tr×2 → ran×2 → rt-err×3 → ok → final ok | 23 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [E_velm-s02](attempts/E_velm-s02.md) | runtime error | ran → tr×4 → ran → tr×5 → ran → tr×2 → ran → final rt-err | 30 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | runtime error: fault: value of subscript expression not within declared bounds of array | missed-rule: rule 4 (array bounds): a[1:3,1:4] indexed up to 3 and 4 -> subscript fault line 18 |
| [E_velm-s03](attempts/E_velm-s03.md) | wrong output | ran → tr×6 → ran → tr → ran → tr → ran×2 → rt-err×2 → final wrong | 32 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | printed 4 numbers, 2 of 4 right; first wrong: #2 is 2, expected 5.18738 | wrong number type: by-name summand declared 'tek t' -> real 1/k rounded to integer: prints 385 2 34 1 |
| [E_velm-s04](attempts/E_velm-s04.md) | correct | ran → tr×3 → ran×5 → rt-err×2 → ok → final ok | 24 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [E_velm-s05](attempts/E_velm-s05.md) | wrong output | ran → tr×5 → ran → tr → ran×2 → tr → rt-err×4 → final wrong | 23 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | printed 4 numbers, 2 of 4 right; first wrong: #2 is 2, expected 5.18738 | wrong number type: same as s3: prints 385 2 34 1 (integer-typed summand) |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 27 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok → final ok | 27 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 26 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [F_velm-s04](attempts/F_velm-s04.md) | correct | ok → final ok | 26 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
| [F_velm-s05](attempts/F_velm-s05.md) | correct | ok → final ok | 26 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |  |
