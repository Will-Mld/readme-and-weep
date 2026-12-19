# T4 own + sort × Opus 5.5 in Tarn

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C-Tarn 3/3 · F-Tarn 4/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 3/3 |  | – | 14 s | [C_tarn.txt](prompts/C_tarn.txt) |
| F-Tarn `F_tarn` | the Tarn report + notes + the tool | 4/4 |  | – | 17 s | [F_tarn.txt](prompts/F_tarn.txt) |

## Best program

From [C_tarn-s01](attempts/C_tarn-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 60 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* borrowed from other languages: `print`/`writeln` calls.

```tarn
ova
  kam i, dummy;
  kam gos v[1:20];

  kam mib random(restart); yor restart; hep restart;
  ova
    sul kam state;
    kam t;
    zu restart ba state := 1
    ko ova
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    eki;
    random := state
  eki;

  mib sort(a, n, before); yor n;
    kam gos a; kam n; hep mib before;
  ova
    kam p, q, w;
    tiv p := 1 nep 1 lum n - 1 ra
      tiv q := p + 1 nep 1 lum n ra
        zu before(a[q], a[p]) ba
        ova
          w := a[p];
          a[p] := a[q];
          a[q] := w
        eki
  eki;

  hep mib less(x, y); yor x, y; kam x, y;
    less := x < y;

  hep mib lastdigits(x, y); yor x, y; kam x, y;
  ova
    kam mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    lastdigits := (mx < my) | ((mx = my) & (x > y))
  eki;

  mib print(a, n); yor n;
    kam gos a; kam n;
  ova
    kam k;
    tiv k := 1 nep 1 lum n ra
    ova
      emitn(1, a[k]);
      emits(1, "\n")
    eki
  eki;

  dummy := random(jiv);
  tiv i := 1 nep 1 lum 20 ra v[i] := random(kuz);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, lastdigits);
  print(v, 20)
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
| [C_tarn-s01](attempts/C_tarn-s01.md) | correct | ok | 60 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [C_tarn-s02](attempts/C_tarn-s02.md) | correct | ok | 75 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [C_tarn-s03](attempts/C_tarn-s03.md) | correct | ok | 67 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_tarn-s01](attempts/F_tarn-s01.md) | correct | ok → final ok | 66 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [F_tarn-s02](attempts/F_tarn-s02.md) | correct | ok → final ok | 65 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_tarn-s03](attempts/F_tarn-s03.md) | correct | ok → final ok | 70 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [F_tarn-s04](attempts/F_tarn-s04.md) | correct | ok → final ok | 70 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
