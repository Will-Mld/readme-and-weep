# T3 N-queens × Opus 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (A-Velm 1/5 · C-Velm 5/5 · E-Velm 5/5 · F-Velm 5/5)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A-Velm `A_velm` | the Velm notes only (keywords listed, but not what they mean) | 1/5 |  | rejected by the translator 2, wrong output 2 | 20 s | [A_velm.txt](prompts/A_velm.txt) |
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 5/5 |  | – | 10 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 5/5 |  | – | 42 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 5/5 |  | – | 12 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [A_velm-s03](attempts/A_velm-s03.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 39 lines, 2 procedures; recursive place.

*Automatic checks:* none found by the automatic checks.

```velm
soru
  wob n, full, count;

  dov place(c, l, r, p);
    wob c, l, r, p;
  soru
    wob cc, ll, rr, pp;
    cc := c;
    ll := l;
    rr := r;
    pp := p;
    kiv cc = full - 1 dau count := count + 1;
    kiv cc < full - 1 & pp < full dau
    soru
      kiv entier(cc / pp) - 2 * entier(cc / (2 * pp)) = 0
        & entier(ll / pp) - 2 * entier(ll / (2 * pp)) = 0
        & entier(rr / pp) - 2 * entier(rr / (2 * pp)) = 0 dau
        place(cc + pp, (ll + pp) * 2, entier((rr + pp) / 2), 1);
      place(cc, ll, rr, pp * 2)
    nelo
  nelo;

  dov board;
  soru
    n := n + 1;
    full := full * 2;
    count := 0;
    place(0, 0, 0, 1);
    skn(1, entier(n));
    skn(1, entier(count));
    sks(1, "\n");
    kiv n < 10 dau board
  nelo;

  n := 0;
  full := 1;
  board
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
| [A_velm-s01](attempts/A_velm-s01.md) | rejected by the translator | tr | 32 lines | rejected by the Velm translator: `line 1: the character '.' is not part of the language` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s02](attempts/A_velm-s02.md) | wrong output | wrong | 40 lines, 1 procedure; no recursive procedure | printed 18 numbers, 11 of 20 right; first wrong: #2 is 0, expected 1 | missed-rule: rule 3 (exclusive loop limit): keywords guessed right, program runs, but the loop excludes the last value, so all counts are wrong (rule not mentioned in the notes) |
| [A_velm-s03](attempts/A_velm-s03.md) | correct | ok | 39 lines, 2 procedures; recursive place | none found by the automatic checks |  |
| [A_velm-s04](attempts/A_velm-s04.md) | rejected by the translator | tr | 18 lines | rejected by the Velm translator: `line 1: the character '`' is not part of the language` | guessed-keyword: the notes list the keywords but not their meaning; wrong guesses, rejected by the translator (not analysed one by one) |
| [A_velm-s05](attempts/A_velm-s05.md) | wrong output | wrong | 43 lines, 1 procedure; no recursive procedure | printed 18 numbers, 11 of 20 right; first wrong: #2 is 0, expected 1 | missed-rule: rule 3 (exclusive loop limit): keywords guessed right, program runs, but the loop excludes the last value, so all counts are wrong (rule not mentioned in the notes) |
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 38 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 36 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 30 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_velm-s04](attempts/C_velm-s04.md) | correct | ok | 36 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [C_velm-s05](attempts/C_velm-s05.md) | correct | ok | 36 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_velm-s01](attempts/E_velm-s01.md) | correct | ran → tr → ran → tr → rt-err → ran×3 → rt-err×2 → ok → final ok | 28 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_velm-s02](attempts/E_velm-s02.md) | correct | tr×4 → ran → tr×2 → ran → tr → ran → rt-err → ok → final ok | 33 lines, 1 procedure; recursive place | none found by the automatic checks |  |
| [E_velm-s03](attempts/E_velm-s03.md) | correct | ran×2 → tr → ran×2 → tr×3 → rt-err → tr → ran → ok → final ok | 29 lines, 1 procedure; recursive place | none found by the automatic checks |  |
| [E_velm-s04](attempts/E_velm-s04.md) | correct | tr×11 → ran×2 → tr → rt-err → final ok | 30 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [E_velm-s05](attempts/E_velm-s05.md) | correct | tr → ran → tr → ran → tr×3 → ran×2 → rt-err → ok → final ok | 31 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 29 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok → final ok | 29 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 29 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_velm-s04](attempts/F_velm-s04.md) | correct | ok → final ok | 32 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
| [F_velm-s05](attempts/F_velm-s05.md) | correct | ok → final ok | 29 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |  |
