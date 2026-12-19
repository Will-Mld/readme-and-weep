# T4 own + sort × Haiku 5.5 in Tarn

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C-Tarn 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 3/3 |  | – | 70 s | [C_tarn.txt](prompts/C_tarn.txt) |

## Best program

From [C_tarn-s02](attempts/C_tarn-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 27 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* none found by the automatic checks.

```tarn
ova
kam i, k, t;
kam gos arr[1:20];
kam mib random (restart); yor restart; hep restart;
ova sul kam state;
zu restart ba state:=1 ko state:=(25173*state+13849)-65536*((25173*state+13849)%65536);
random:=state
eki;
mib sortarr (a, n, before); yor n; kam gos a; kam n; hep mib before;
ova kam i, j, t;
tiv i:=1 nep 1 lum n-1 ra tiv j:=1 nep 1 lum n-i ra zu before(a[j+1], a[j]) ba ova t:=a[j]; a[j]:=a[j+1]; a[j+1]:=t eki
eki;
hep mib cmp1 (x, y); yor x, y; kam x, y;
cmp1:=(x<y);
hep mib cmp2 (x, y); yor x, y; kam x, y;
ova kam p, q;
p:=x-100*(x%100); q:=y-100*(y%100);
cmp2:=(p<q) | ((p=q) & (x>y))
eki;
t:=random(jiv);
tiv k:=1 nep 1 lum 20 ra arr[k]:=random(kuz);
sortarr(arr, 20, cmp1);
tiv k:=1 nep 1 lum 20 ra ova emitn(1, arr[k]); emits(1, "\n") eki;
sortarr(arr, 20, cmp2);
tiv k:=1 nep 1 lum 20 ra ova emitn(1, arr[k]); emits(1, "\n") eki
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
| [C_tarn-s01](attempts/C_tarn-s01.md) | correct | ok | 33 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [C_tarn-s02](attempts/C_tarn-s02.md) | correct | ok | 27 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [C_tarn-s03](attempts/C_tarn-s03.md) | correct | ok | 33 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
