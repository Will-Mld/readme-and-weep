# T4 own + sort × Opus 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (A-Velm 0/5 · C-Velm 5/5 · E-Velm 4/5 · F-Velm 5/5)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A-Velm `A_velm` | the Velm notes only (keywords listed, but not what they mean) | 0/5 |  | rejected by the translator 5 | 27 s | [A_velm.txt](prompts/A_velm.txt) |
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 5/5 |  | – | 16 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 4/5 |  | runtime error 1 | 60 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 5/5 |  | – | 20 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s04](attempts/C_velm-s04.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 62 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* none found by the automatic checks.

```velm
soru
  tek hup b[1:21];
  tek i, dummy;

  tek dov random(restart);
  cay restart;
  soru
    bix tek state;
    tek t;
    kiv restart dau state := 1
    mez soru
      t := (25173 * state) + 13849;
      state := t - ((t % 65536) * 65536)
    nelo;
    random := state
  nelo;

  dov sort(a, n, before);
  tek n; tek hup a; cay dov before;
  soru
    tek i, j, w;
    rax i := 1 jeb 1 gom n pul
      rax j := i + 1 jeb 1 gom n + 1 pul
        kiv before(a[j], a[i]) dau
        soru
          w := a[i];
          a[i] := a[j];
          a[j] := w
        nelo
  nelo;

  cay dov less(x, y);
  tek x, y;
  less := x < y;

  cay dov modless(x, y);
  tek x, y;
  soru
    tek mx, my;
    mx := x - ((x % 100) * 100);
    my := y - ((y % 100) * 100);
    modless := (mx < my) | ((mx = my) & (x > y))
  nelo;

  dummy := random(lej);
  rax i := 1 jeb 1 gom 21 pul b[i] := random(pyx);

  sort(b, 20, less);
  rax i := 1 jeb 1 gom 21 pul
  soru
    skn(1, b[i]);
    sks(1, "\n")
  nelo;

  sort(b, 20, modless);
  rax i := 1 jeb 1 gom 21 pul
  soru
    skn(1, b[i]);
    sks(1, "\n")
  nelo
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
| [A_velm-s01](attempts/A_velm-s01.md) | rejected by the translator | tr | 63 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 9 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:7: error: expression following 'if' is not of Boolean type`); operand preceding '%' is not of integer type (`prog.alg:10: error: operand preceding '%' is not of integer type`) | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s02](attempts/A_velm-s02.md) | rejected by the translator | tr | 83 lines | rejected by the Velm translator: `line 8: a statement expected, found 'dau'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s03](attempts/A_velm-s03.md) | rejected by the translator | tr | 6 lines | rejected by the Velm translator: `line 1: the character '`' is not part of the language` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s04](attempts/A_velm-s04.md) | rejected by the translator | tr | 73 lines | rejected by the Velm translator: `line 10: a statement expected, found 'dau'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s05](attempts/A_velm-s05.md) | rejected by the translator | tr | 83 lines | rejected by the Velm translator: `line 2: an operand expected, found 'wob'` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 65 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 68 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 66 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [C_velm-s04](attempts/C_velm-s04.md) | correct | ok | 62 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [C_velm-s05](attempts/C_velm-s05.md) | correct | ok | 71 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [E_velm-s01](attempts/E_velm-s01.md) | correct | ran → tr → ran×2 → tr×2 → rt-err → ran×2 → tr×2 → ran → ok → ran → final ok | 65 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [E_velm-s02](attempts/E_velm-s02.md) | correct | ran → tr×5 → ran → tr → ran×4 → rt-err×2 → ok → final ok | 54 lines, 7 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [E_velm-s03](attempts/E_velm-s03.md) | correct | ran → tr×4 → ran×3 → rt-err×2 → ran → ok → final ok | 55 lines, 7 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [E_velm-s04](attempts/E_velm-s04.md) | correct | ran → tr → ran×2 → tr×2 → ran×2 → tr → ran → tr×2 → rt-err → ran → tr → final ok | 68 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [E_velm-s05](attempts/E_velm-s05.md) | runtime error | ran → tr → ran → tr×3 → ran×2 → tr×2 → ran×4 → tr → final rt-err | 72 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | runtime error: fault: value of subscript expression not within declared bounds of array | missed-rule: rule 3/4 (exclusive limit / bounds): a[1:20] filled with 'rax i := 1 jeb 1 gom 21' -> i=20 out of bounds, line 66 |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 68 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok → final ok | 69 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 59 lines, 7 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_velm-s04](attempts/F_velm-s04.md) | correct | ok → final ok | 61 lines, 7 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_velm-s05](attempts/F_velm-s05.md) | correct | ok → final ok | 65 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
