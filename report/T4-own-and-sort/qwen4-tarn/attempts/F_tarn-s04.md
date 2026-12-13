# T4 own + sort · qwen4:35b-a3b · F_tarn · sample 4

[Back to the cell](../README.md) · [Exact prompt](../prompts/F_tarn.txt) · [Model's reasoning](F_tarn-s04.reasoning.md) · [Program files](F_tarn-s04/)

**Result:** rejected by MARST · time 88.7 min · 65,085 output tokens · 15 tool calls · last test run was not correct

Condition F-Tarn: the Tarn report + notes + the tool. Run `disguise1`, seed 4017.

## The conversation

The first message is the prompt (linked above). Every program the model sent to the tool is shown with a quick review, followed by what the tool answered (exactly what the model saw).

## Tool call 1: rejected by MARST

**Quick review.** *What it is:* 32 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 32 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:5: error: invalid use of delimiter 'end' as expression operand`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'Boolean' in invalid position`); identifiers used without a declaration in scope (`prog.alg:31: error: identifier 'less' not declared (see line 8)`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap).

File: [call01.tarn](F_tarn-s04/call01.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 **eki** ko** ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate **eki**;
hep mib less(x, y);
  kam x, y;
  less := x < y;
hep mib comp2(x, y);
  kam x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v, k;
  tiv i := 2 nep 1 lum n ra ova
    v := a[i];
    j := i - 1;
    k := 0;
    tiv k := 0, 0 dap (j >= 1) & before(v, a[j]) ra ova a[j+1] := a[j]; j := j - 1 **eki**;
    a[j+1] := v
  eki
eki;
kam kk;
kam gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
sortn(A, 20, less);
tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") **eki**;
sortn(A, 20, comp2);
tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") **eki**;
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 **end** else** begin rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate **end**;
Boolean procedure less(x, y);
  integer x, y;
  less := x < y;
Boolean procedure comp2(x, y);
  integer x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
procedure sortn(a, n, before);
  integer array a; integer n; Boolean procedure before;
  begin integer i, j, v, k;
  for i := 2 step 1 until n do begin
    v := a[i];
    j := i - 1;
    k := 0;
    for k := 0, 0 while (j >= 1) & before(v, a[j]) do begin a[j+1] := a[j]; j := j - 1 **end**;
    a[j+1] := v
  end
end;
integer kk;
integer array A[1:20];
random(true);
for kk := 1 step 1 until 20 do A[kk] := random(false);
sortn(A, 20, less);
for kk := 1 step 1 until 20 do begin outinteger(1, A[kk]); outstring(1, "\n") **end**;
sortn(A, 20, comp2);
for kk := 1 step 1 until 20 do begin outinteger(1, A[kk]); outstring(1, "\n") **end**;
end
```

</details>

MARST messages:

```
prog.alg:5: error: invalid use of delimiter 'end' as expression operand
prog.alg:5: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:5: error: invalid use of delimiter 'else' outside if statement
prog.alg:5: error: invalid use of delimiter '^'
prog.alg:5: error: invalid use of delimiter 'end' as expression operand
prog.alg:5: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:6: error: declarator 'Boolean' in invalid position
prog.alg:7: error: declarator 'integer' in invalid position
prog.alg:9: error: declarator 'Boolean' in invalid position
prog.alg:10: error: declarator 'integer' in invalid position
prog.alg:12: error: declarator 'procedure' in invalid position
prog.alg:13: error: declarator 'integer' in invalid position
prog.alg:13: error: declarator 'integer' in invalid position
prog.alg:13: error: declarator 'Boolean' in invalid position
prog.alg:19: error: invalid use of delimiter 'end' as expression operand
prog.alg:19: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:23: error: declarator 'integer' in invalid position
prog.alg:24: error: declarator 'integer' in invalid position
prog.alg:28: error: missing semicolon, 'else', or 'end' after statement
prog.alg:28: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:30: error: missing semicolon, 'else', or 'end' after statement
prog.alg:30: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:31: warning: unlabelled dummy statement
prog.alg:31: error: missing 'end' bracket
prog.alg:31: error: missing 'end' bracket
[... 39 lines in all, cut]
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:5: error: invalid use of delimiter 'eki' as expression operand
prog.tarn:5: warning: comment sequence following 'eki' contains delimiter(s)
prog.tarn:5: error: invalid use of delimiter 'ko' outside if statement
prog.tarn:5: error: invalid use of delimiter '^'
prog.tarn:5: error: invalid use of delimiter 'eki' as expression operand
prog.tarn:5: warning: comment sequence following 'eki' contains delimiter(s)
prog.tarn:6: error: declarator 'hep' in invalid position
prog.tarn:7: error: declarator 'kam' in invalid position
prog.tarn:9: error: declarator 'hep' in invalid position
prog.tarn:10: error: declarator 'kam' in invalid position
prog.tarn:12: error: declarator 'mib' in invalid position
prog.tarn:13: error: declarator 'kam' in invalid position
prog.tarn:13: error: declarator 'kam' in invalid position
prog.tarn:13: error: declarator 'hep' in invalid position
prog.tarn:19: error: invalid use of delimiter 'eki' as expression operand
prog.tarn:19: warning: comment sequence following 'eki' contains delimiter(s)
prog.tarn:23: error: declarator 'kam' in invalid position
prog.tarn:24: error: declarator 'kam' in invalid position
prog.tarn:28: error: missing semicolon, 'ko', or 'eki' after statement
prog.tarn:28: warning: comment sequence following 'eki' contains delimiter(s)
prog.tarn:30: error: missing semicolon, 'ko', or 'eki' after statement
prog.tarn:30: warning: comment sequence following 'eki' contains delimiter(s)
prog.tarn:31: warning: unlabelled dummy statement
prog.tarn:31: error: missing 'eki' bracket
prog.tarn:31: error: missing 'eki' bracket
prog.tarn:31: error: missing semicolon after procedure declaration
prog.tarn:31: error: unexpected eof
prog.tarn:31: error: missing 'eki' bracket
prog.tarn:31: error: identifier 'less' not declared (see line 8)
prog.tarn:31: error: identifier 'x' not declared (see line 8)
prog.tarn:31: error: identifier 'y' not declared (see line 8)
prog.tarn:31: error: identifier 'comp2' not declared (see line 11)
prog.tarn:31: error: identifier 'n' not declared (see line 15)
prog.tarn:31: error: identifier 'a' not declared (see line 16)
prog.tarn:31: error: identifier 'before' not declared (see line 19)
prog.tarn:31: error: identifier 'kk' not declared (see line 26)
prog.tarn:31: error: identifier 'A' not declared (see line 26)
prog.tarn:31: error: identifier 'sortn' not declared (see line 27)
prog.tarn:31: error: 32 errors detected on the first pass; translation terminated
```


**Model:**

> I made an error — I left the literal `**` bold markers from the report in the source. The actual Tarn source uses just the plain words. Let me fix that.

## Tool call 2: rejected by MARST

**Quick review.** *What it is:* 32 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 23 MARST errors; declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'Boolean' in invalid position`); identifiers used without a declaration in scope (`prog.alg:31: error: identifier 'less' not declared (see line 8)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:31: error: missing semicolon after procedure declaration`).

File: [call02.tarn](F_tarn-s04/call02.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;
hep mib less(x, y);
  kam x, y;
  less := x < y;
hep mib comp2(x, y);
  kam x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v, k;
  tiv i := 2 nep 1 lum n ra ova
    v := a[i];
    j := i - 1;
    k := 0;
    tiv k := 0, 0 dap (j >= 1) & before(v, a[j]) ra ova a[j+1] := a[j]; j := j - 1 eki;
    a[j+1] := v
  eki
eki;
kam kk;
kam gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
sortn(A, 20, less);
tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") eki;
sortn(A, 20, comp2);
tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") eki;
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 end else begin rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate end;
Boolean procedure less(x, y);
  integer x, y;
  less := x < y;
Boolean procedure comp2(x, y);
  integer x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
procedure sortn(a, n, before);
  integer array a; integer n; Boolean procedure before;
  begin integer i, j, v, k;
  for i := 2 step 1 until n do begin
    v := a[i];
    j := i - 1;
    k := 0;
    for k := 0, 0 while (j >= 1) & before(v, a[j]) do begin a[j+1] := a[j]; j := j - 1 end;
    a[j+1] := v
  end
end;
integer kk;
integer array A[1:20];
random(true);
for kk := 1 step 1 until 20 do A[kk] := random(false);
sortn(A, 20, less);
for kk := 1 step 1 until 20 do begin outinteger(1, A[kk]); outstring(1, "\n") end;
sortn(A, 20, comp2);
for kk := 1 step 1 until 20 do begin outinteger(1, A[kk]); outstring(1, "\n") end;
end
```

</details>

MARST messages:

```
prog.alg:6: error: declarator 'Boolean' in invalid position
prog.alg:7: error: declarator 'integer' in invalid position
prog.alg:9: error: declarator 'Boolean' in invalid position
prog.alg:10: error: declarator 'integer' in invalid position
prog.alg:12: error: declarator 'procedure' in invalid position
prog.alg:13: error: declarator 'integer' in invalid position
prog.alg:13: error: declarator 'integer' in invalid position
prog.alg:13: error: declarator 'Boolean' in invalid position
prog.alg:23: error: declarator 'integer' in invalid position
prog.alg:24: error: declarator 'integer' in invalid position
prog.alg:31: warning: unlabelled dummy statement
prog.alg:31: error: missing semicolon after procedure declaration
prog.alg:31: error: unexpected eof
prog.alg:31: error: missing 'end' bracket
prog.alg:31: error: identifier 'less' not declared (see line 8)
prog.alg:31: error: identifier 'x' not declared (see line 8)
prog.alg:31: error: identifier 'y' not declared (see line 8)
prog.alg:31: error: identifier 'comp2' not declared (see line 11)
prog.alg:31: error: identifier 'n' not declared (see line 15)
prog.alg:31: error: identifier 'a' not declared (see line 16)
prog.alg:31: error: identifier 'before' not declared (see line 19)
prog.alg:31: error: identifier 'kk' not declared (see line 26)
prog.alg:31: error: identifier 'A' not declared (see line 26)
prog.alg:31: error: identifier 'sortn' not declared (see line 27)
prog.alg:31: error: 23 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:6: error: declarator 'hep' in invalid position
prog.tarn:7: error: declarator 'kam' in invalid position
prog.tarn:9: error: declarator 'hep' in invalid position
prog.tarn:10: error: declarator 'kam' in invalid position
prog.tarn:12: error: declarator 'mib' in invalid position
prog.tarn:13: error: declarator 'kam' in invalid position
prog.tarn:13: error: declarator 'kam' in invalid position
prog.tarn:13: error: declarator 'hep' in invalid position
prog.tarn:23: error: declarator 'kam' in invalid position
prog.tarn:24: error: declarator 'kam' in invalid position
prog.tarn:31: warning: unlabelled dummy statement
prog.tarn:31: error: missing semicolon after procedure declaration
prog.tarn:31: error: unexpected eof
prog.tarn:31: error: missing 'eki' bracket
prog.tarn:31: error: identifier 'less' not declared (see line 8)
prog.tarn:31: error: identifier 'x' not declared (see line 8)
prog.tarn:31: error: identifier 'y' not declared (see line 8)
prog.tarn:31: error: identifier 'comp2' not declared (see line 11)
prog.tarn:31: error: identifier 'n' not declared (see line 15)
prog.tarn:31: error: identifier 'a' not declared (see line 16)
prog.tarn:31: error: identifier 'before' not declared (see line 19)
prog.tarn:31: error: identifier 'kk' not declared (see line 26)
prog.tarn:31: error: identifier 'A' not declared (see line 26)
prog.tarn:31: error: identifier 'sortn' not declared (see line 27)
prog.tarn:31: error: 23 errors detected on the first pass; translation terminated
```


**Model:**

> The errors point to declaration separation: procedure declarations must be terminated with `;` before the next declaration (block heads are semicolon-separated sequences). Let me fix that.

## Tool call 3: rejected by MARST

**Quick review.** *What it is:* 32 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 23 MARST errors; declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'Boolean' in invalid position`); identifiers used without a declaration in scope (`prog.alg:31: error: identifier 'less' not declared (see line 8)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:31: error: missing semicolon after procedure declaration`).

File: [call03.tarn](F_tarn-s04/call03.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;
hep mib less(x, y);
  kam x, y;
  less := x < y;
hep mib comp2(x, y);
  kam x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v, k;
  tiv i := 2 nep 1 lum n ra ova
    v := a[i];
    j := i - 1;
    k := 0;
    tiv k := 0, 0 dap (j >= 1) & before(v, a[j]) ra ova a[j+1] := a[j]; j := j - 1 eki;
    a[j+1] := v
  eki
eki;
kam kk;
kam gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
sortn(A, 20, less);
tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") eki;
sortn(A, 20, comp2);
tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") eki;
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 end else begin rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate end;
Boolean procedure less(x, y);
  integer x, y;
  less := x < y;
Boolean procedure comp2(x, y);
  integer x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
procedure sortn(a, n, before);
  integer array a; integer n; Boolean procedure before;
  begin integer i, j, v, k;
  for i := 2 step 1 until n do begin
    v := a[i];
    j := i - 1;
    k := 0;
    for k := 0, 0 while (j >= 1) & before(v, a[j]) do begin a[j+1] := a[j]; j := j - 1 end;
    a[j+1] := v
  end
end;
integer kk;
integer array A[1:20];
random(true);
for kk := 1 step 1 until 20 do A[kk] := random(false);
sortn(A, 20, less);
for kk := 1 step 1 until 20 do begin outinteger(1, A[kk]); outstring(1, "\n") end;
sortn(A, 20, comp2);
for kk := 1 step 1 until 20 do begin outinteger(1, A[kk]); outstring(1, "\n") end;
end
```

</details>

MARST messages:

```
prog.alg:6: error: declarator 'Boolean' in invalid position
prog.alg:7: error: declarator 'integer' in invalid position
prog.alg:9: error: declarator 'Boolean' in invalid position
prog.alg:10: error: declarator 'integer' in invalid position
prog.alg:12: error: declarator 'procedure' in invalid position
prog.alg:13: error: declarator 'integer' in invalid position
prog.alg:13: error: declarator 'integer' in invalid position
prog.alg:13: error: declarator 'Boolean' in invalid position
prog.alg:23: error: declarator 'integer' in invalid position
prog.alg:24: error: declarator 'integer' in invalid position
prog.alg:31: warning: unlabelled dummy statement
prog.alg:31: error: missing semicolon after procedure declaration
prog.alg:31: error: unexpected eof
prog.alg:31: error: missing 'end' bracket
prog.alg:31: error: identifier 'less' not declared (see line 8)
prog.alg:31: error: identifier 'x' not declared (see line 8)
prog.alg:31: error: identifier 'y' not declared (see line 8)
prog.alg:31: error: identifier 'comp2' not declared (see line 11)
prog.alg:31: error: identifier 'n' not declared (see line 15)
prog.alg:31: error: identifier 'a' not declared (see line 16)
prog.alg:31: error: identifier 'before' not declared (see line 19)
prog.alg:31: error: identifier 'kk' not declared (see line 26)
prog.alg:31: error: identifier 'A' not declared (see line 26)
prog.alg:31: error: identifier 'sortn' not declared (see line 27)
prog.alg:31: error: 23 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:6: error: declarator 'hep' in invalid position
prog.tarn:7: error: declarator 'kam' in invalid position
prog.tarn:9: error: declarator 'hep' in invalid position
prog.tarn:10: error: declarator 'kam' in invalid position
prog.tarn:12: error: declarator 'mib' in invalid position
prog.tarn:13: error: declarator 'kam' in invalid position
prog.tarn:13: error: declarator 'kam' in invalid position
prog.tarn:13: error: declarator 'hep' in invalid position
prog.tarn:23: error: declarator 'kam' in invalid position
prog.tarn:24: error: declarator 'kam' in invalid position
prog.tarn:31: warning: unlabelled dummy statement
prog.tarn:31: error: missing semicolon after procedure declaration
prog.tarn:31: error: unexpected eof
prog.tarn:31: error: missing 'eki' bracket
prog.tarn:31: error: identifier 'less' not declared (see line 8)
prog.tarn:31: error: identifier 'x' not declared (see line 8)
prog.tarn:31: error: identifier 'y' not declared (see line 8)
prog.tarn:31: error: identifier 'comp2' not declared (see line 11)
prog.tarn:31: error: identifier 'n' not declared (see line 15)
prog.tarn:31: error: identifier 'a' not declared (see line 16)
prog.tarn:31: error: identifier 'before' not declared (see line 19)
prog.tarn:31: error: identifier 'kk' not declared (see line 26)
prog.tarn:31: error: identifier 'A' not declared (see line 26)
prog.tarn:31: error: identifier 'sortn' not declared (see line 27)
prog.tarn:31: error: 23 errors detected on the first pass; translation terminated
```


**Model:**

> The `random` procedure seems to parse but `less` doesn't. Let me probe with minimal test programs to isolate what the translator rejects.

## Tool call 4: rejected by MARST

**Quick review.** *What it is:* 8 lines, 1 procedure; no `own` variable (the state lives outside the function, which the task forbids); no sort with a comparison parameter detected. *Main pitfalls:* 1 MARST error; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:6: error: invalid character '?'`).

File: [call04.tarn](F_tarn-s04/call04.tarn)

```tarn
ova
hep mib f(p, q);
  kam p, q;
  f := p < q;
kam kk;
emits(1, f(1, 2) == jiv ? )
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
Boolean procedure f(p, q);
  integer p, q;
  f := p < q;
integer kk;
outstring(1, f(1, 2) == true ? )
end
```

</details>

MARST messages:

```
prog.alg:6: error: invalid character '?'
prog.alg:7: error: one error detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:6: error: invalid character '?'
prog.tarn:7: error: one error detected on the first pass; translation terminated
```


**Model:**

> A lone `hep mib` function is fine, so the problem must be in how `random`'s declaration ends. Let me test that body in isolation.

## Tool call 5: rejected by MARST

**Quick review.** *What it is:* 15 lines, 2 procedures; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected. *Main pitfalls:* 12 MARST errors; identifiers used without a declaration in scope (`prog.alg:14: error: identifier 'less' not declared (see line 8)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'Boolean' in invalid position`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:14: error: missing semicolon after procedure declaration`).

File: [call05.tarn](F_tarn-s04/call05.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;
hep mib less(x, y);
  kam x, y;
  less := x < y;
kam kk;
gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") eki;
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 end else begin rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate end;
Boolean procedure less(x, y);
  integer x, y;
  less := x < y;
integer kk;
array A[1:20];
random(true);
for kk := 1 step 1 until 20 do A[kk] := random(false);
for kk := 1 step 1 until 20 do begin outinteger(1, A[kk]); outstring(1, "\n") end;
end
```

</details>

MARST messages:

```
prog.alg:6: error: declarator 'Boolean' in invalid position
prog.alg:7: error: declarator 'integer' in invalid position
prog.alg:9: error: declarator 'integer' in invalid position
prog.alg:10: error: declarator 'array' in invalid position
prog.alg:14: warning: unlabelled dummy statement
prog.alg:14: error: missing semicolon after procedure declaration
prog.alg:14: error: unexpected eof
prog.alg:14: error: missing 'end' bracket
prog.alg:14: error: identifier 'less' not declared (see line 8)
prog.alg:14: error: identifier 'x' not declared (see line 8)
prog.alg:14: error: identifier 'y' not declared (see line 8)
prog.alg:14: error: identifier 'kk' not declared (see line 12)
prog.alg:14: error: identifier 'A' not declared (see line 12)
prog.alg:14: error: 12 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:6: error: declarator 'hep' in invalid position
prog.tarn:7: error: declarator 'kam' in invalid position
prog.tarn:9: error: declarator 'kam' in invalid position
prog.tarn:10: error: declarator 'gos' in invalid position
prog.tarn:14: warning: unlabelled dummy statement
prog.tarn:14: error: missing semicolon after procedure declaration
prog.tarn:14: error: unexpected eof
prog.tarn:14: error: missing 'eki' bracket
prog.tarn:14: error: identifier 'less' not declared (see line 8)
prog.tarn:14: error: identifier 'x' not declared (see line 8)
prog.tarn:14: error: identifier 'y' not declared (see line 8)
prog.tarn:14: error: identifier 'kk' not declared (see line 12)
prog.tarn:14: error: identifier 'A' not declared (see line 12)
prog.tarn:14: error: 12 errors detected on the first pass; translation terminated
```


## Tool call 6: rejected by MARST

**Quick review.** *What it is:* 13 lines, 1 procedure; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected. *Main pitfalls:* 4 MARST errors; declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'integer' in invalid position`); identifiers used without a declaration in scope (`prog.alg:12: error: identifier 'kk' not declared (see line 9)`).

File: [call06.tarn](F_tarn-s04/call06.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;
kam kk;
gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
emits(1, "\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 end else begin rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate end;
integer kk;
array A[1:20];
random(true);
for kk := 1 step 1 until 20 do A[kk] := random(false);
for kk := 1 step 1 until 20 do outinteger(1, A[kk]) end;
outstring(1, "\n")
end
```

</details>

MARST messages:

```
prog.alg:6: error: declarator 'integer' in invalid position
prog.alg:7: error: declarator 'array' in invalid position
prog.alg:12: error: identifier 'kk' not declared (see line 9)
prog.alg:12: error: identifier 'A' not declared (see line 9)
prog.alg:12: error: 4 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:6: error: declarator 'kam' in invalid position
prog.tarn:7: error: declarator 'gos' in invalid position
prog.tarn:12: error: identifier 'kk' not declared (see line 9)
prog.tarn:12: error: identifier 'A' not declared (see line 9)
prog.tarn:12: error: 4 errors detected on the first pass; translation terminated
```


**Model:**

> The issue must be inside the `random` declaration. Let me isolate it with a minimal probe.

## Tool call 7: rejected by MARST

**Quick review.** *What it is:* 9 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* 4 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:8: error: missing semicolon after procedure declaration`); identifiers used without a declaration in scope (`prog.alg:8: error: identifier 'kk' not declared (see line 7)`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap).

File: [call07.tarn](F_tarn-s04/call07.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := 2; random := rndstate eki
kam kk;
kk := 0
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 end else begin rndstate := 2; random := rndstate end
integer kk;
kk := 0
end
```

</details>

MARST messages:

```
prog.alg:6: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:8: error: missing semicolon after procedure declaration
prog.alg:8: error: unexpected eof
prog.alg:8: error: missing 'end' bracket
prog.alg:8: error: identifier 'kk' not declared (see line 7)
prog.alg:8: error: 4 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:6: warning: comment sequence following 'eki' contains delimiter(s)
prog.tarn:8: error: missing semicolon after procedure declaration
prog.tarn:8: error: unexpected eof
prog.tarn:8: error: missing 'eki' bracket
prog.tarn:8: error: identifier 'kk' not declared (see line 7)
prog.tarn:8: error: 4 errors detected on the first pass; translation terminated
```


**Model:**

> Let me probe how the translator terminates a procedure declaration — the empty-comment-convention after `eki` seems suspicious.

## Tool call 8: rejected by MARST

**Quick review.** *What it is:* 10 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* 4 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:9: error: missing semicolon after procedure declaration`); identifiers used without a declaration in scope (`prog.alg:9: error: identifier 'kk' not declared (see line 7)`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap).

File: [call08.tarn](F_tarn-s04/call08.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := 2; random := rndstate eki
kam kk;
kk := 0;
emits(1, "hi\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 end else begin rndstate := 2; random := rndstate end
integer kk;
kk := 0;
outstring(1, "hi\n")
end
```

</details>

MARST messages:

```
prog.alg:6: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:9: error: missing semicolon after procedure declaration
prog.alg:9: error: unexpected eof
prog.alg:9: error: missing 'end' bracket
prog.alg:9: error: identifier 'kk' not declared (see line 7)
prog.alg:9: error: 4 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:6: warning: comment sequence following 'eki' contains delimiter(s)
prog.tarn:9: error: missing semicolon after procedure declaration
prog.tarn:9: error: unexpected eof
prog.tarn:9: error: missing 'eki' bracket
prog.tarn:9: error: identifier 'kk' not declared (see line 7)
prog.tarn:9: error: 4 errors detected on the first pass; translation terminated
```


**Model:**

> Let me probe the exact requirements with minimal, focused programs.

## Tool call 9: rejected by MARST

**Quick review.** *What it is:* 10 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* 5 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:6: error: missing semicolon, 'else', or 'end' after statement`); identifiers used without a declaration in scope (`prog.alg:9: error: identifier 'kk' not declared (see line 7)`).

File: [call09.tarn](F_tarn-s04/call09.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  random := restart
kam kk;
kk := 0;
emits(1, "hi\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  random := restart
integer kk;
kk := 0;
outstring(1, "hi\n")
end
```

</details>

MARST messages:

```
prog.alg:6: error: missing semicolon, 'else', or 'end' after statement
prog.alg:9: error: missing semicolon after procedure declaration
prog.alg:9: error: unexpected eof
prog.alg:9: error: missing 'end' bracket
prog.alg:9: error: identifier 'kk' not declared (see line 7)
prog.alg:9: error: 5 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:6: error: missing semicolon, 'ko', or 'eki' after statement
prog.tarn:9: error: missing semicolon after procedure declaration
prog.tarn:9: error: unexpected eof
prog.tarn:9: error: missing 'eki' bracket
prog.tarn:9: error: identifier 'kk' not declared (see line 7)
prog.tarn:9: error: 5 errors detected on the first pass; translation terminated
```


**Model:**

> The pattern is becoming clearer — my procedure bodies weren't properly closed compounds. Let me probe the exact structure needed.

## Tool call 10: ran, output not correct

**Quick review.** *What it is:* 11 lines, 1 procedure; no `own` variable (the state lives outside the function, which the task forbids); no sort with a comparison parameter detected. *Main pitfalls:* printed 0 numbers, 0 of 40 right.

File: [call10.tarn](F_tarn-s04/call10.tarn)

```tarn
ova
kam mib f(p, q);
  kam p, q;
  ova kam w;
  w := p
  eki;
kam kk;
kk := 0;
emits(1, "ok\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure f(p, q);
  integer p, q;
  begin integer w;
  w := p
  end;
integer kk;
kk := 0;
outstring(1, "ok\n")
end
```

</details>

Program output:

```
ok
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
ok
```


**Model:**

> The structure works. Now let me assemble the complete program.

## Tool call 11: rejected by MARST

**Quick review.** *What it is:* 30 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; recursive sort, comparison passed as a procedure parameter. *Main pitfalls:* 20 MARST errors; declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'Boolean' in invalid position`); identifiers used without a declaration in scope (`prog.alg:29: error: identifier 'less' not declared (see line 8)`).

File: [call11.tarn](F_tarn-s04/call11.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;
hep mib less(x, y);
  kam x, y;
  less := x < y;
hep mib comp2(x, y);
  kam x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v;
  tiv i := 2 nep 1 lum n ra ova
    v := a[i];
    j := i - 1;
  shift: zu (j >= 1) & before(v, a[j]) ba ova a[j+1] := a[j]; j := j - 1; fes shift eki;
    a[j+1] := v
  eki;
kam kk;
kam gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
sortn(A, 20, less);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
sortn(A, 20, comp2);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 end else begin rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate end;
Boolean procedure less(x, y);
  integer x, y;
  less := x < y;
Boolean procedure comp2(x, y);
  integer x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
procedure sortn(a, n, before);
  integer array a; integer n; Boolean procedure before;
  begin integer i, j, v;
  for i := 2 step 1 until n do begin
    v := a[i];
    j := i - 1;
  shift: if (j >= 1) & before(v, a[j]) then begin a[j+1] := a[j]; j := j - 1; goto shift end;
    a[j+1] := v
  end;
integer kk;
integer array A[1:20];
random(true);
for kk := 1 step 1 until 20 do A[kk] := random(false);
sortn(A, 20, less);
for kk := 1 step 1 until 20 do outinteger(1, A[kk]) end;
sortn(A, 20, comp2);
for kk := 1 step 1 until 20 do outinteger(1, A[kk]) end;
end
```

</details>

MARST messages:

```
prog.alg:6: error: declarator 'Boolean' in invalid position
prog.alg:7: error: declarator 'integer' in invalid position
prog.alg:9: error: declarator 'Boolean' in invalid position
prog.alg:10: error: declarator 'integer' in invalid position
prog.alg:12: error: declarator 'procedure' in invalid position
prog.alg:13: error: declarator 'integer' in invalid position
prog.alg:13: error: declarator 'integer' in invalid position
prog.alg:13: error: declarator 'Boolean' in invalid position
prog.alg:21: error: declarator 'integer' in invalid position
prog.alg:22: error: declarator 'integer' in invalid position
prog.alg:29: warning: unlabelled dummy statement
prog.alg:29: error: identifier 'less' not declared (see line 8)
prog.alg:29: error: identifier 'x' not declared (see line 8)
prog.alg:29: error: identifier 'y' not declared (see line 8)
prog.alg:29: error: identifier 'comp2' not declared (see line 11)
prog.alg:29: error: identifier 'n' not declared (see line 15)
prog.alg:29: error: identifier 'a' not declared (see line 16)
prog.alg:29: error: identifier 'before' not declared (see line 18)
prog.alg:29: error: identifier 'kk' not declared (see line 24)
prog.alg:29: error: identifier 'A' not declared (see line 24)
prog.alg:29: error: identifier 'sortn' not declared (see line 25)
prog.alg:29: error: 20 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:6: error: declarator 'hep' in invalid position
prog.tarn:7: error: declarator 'kam' in invalid position
prog.tarn:9: error: declarator 'hep' in invalid position
prog.tarn:10: error: declarator 'kam' in invalid position
prog.tarn:12: error: declarator 'mib' in invalid position
prog.tarn:13: error: declarator 'kam' in invalid position
prog.tarn:13: error: declarator 'kam' in invalid position
prog.tarn:13: error: declarator 'hep' in invalid position
prog.tarn:21: error: declarator 'kam' in invalid position
prog.tarn:22: error: declarator 'kam' in invalid position
prog.tarn:29: warning: unlabelled dummy statement
prog.tarn:29: error: identifier 'less' not declared (see line 8)
prog.tarn:29: error: identifier 'x' not declared (see line 8)
prog.tarn:29: error: identifier 'y' not declared (see line 8)
prog.tarn:29: error: identifier 'comp2' not declared (see line 11)
prog.tarn:29: error: identifier 'n' not declared (see line 15)
prog.tarn:29: error: identifier 'a' not declared (see line 16)
prog.tarn:29: error: identifier 'before' not declared (see line 18)
prog.tarn:29: error: identifier 'kk' not declared (see line 24)
prog.tarn:29: error: identifier 'A' not declared (see line 24)
prog.tarn:29: error: identifier 'sortn' not declared (see line 25)
prog.tarn:29: error: 20 errors detected on the first pass; translation terminated
```


**Model:**

> Let me bisect exactly where the parse fails with the minimal program containing the conditional-expression body of `random`.

## Tool call 12: rejected by MARST

**Quick review.** *What it is:* 9 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* 4 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:8: error: missing semicolon after procedure declaration`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'integer' in invalid position`).

File: [call12.tarn](F_tarn-s04/call12.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := 2; random := rndstate eki;
kam kk;
emits(1, "ok\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then begin rndstate := 1; random := 1 end else begin rndstate := 2; random := rndstate end;
integer kk;
outstring(1, "ok\n")
end
```

</details>

MARST messages:

```
prog.alg:6: error: declarator 'integer' in invalid position
prog.alg:8: error: missing semicolon after procedure declaration
prog.alg:8: error: unexpected eof
prog.alg:8: error: missing 'end' bracket
prog.alg:8: error: 4 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:6: error: declarator 'kam' in invalid position
prog.tarn:8: error: missing semicolon after procedure declaration
prog.tarn:8: error: unexpected eof
prog.tarn:8: error: missing 'eki' bracket
prog.tarn:8: error: 4 errors detected on the first pass; translation terminated
```


## Tool call 13: rejected by MARST

**Quick review.** *What it is:* 10 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* 4 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:9: error: missing semicolon after procedure declaration`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:7: error: declarator 'integer' in invalid position`).

File: [call13.tarn](F_tarn-s04/call13.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  rndstate := 1;
  random := rndstate;
kam kk;
emits(1, "ok\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  rndstate := 1;
  random := rndstate;
integer kk;
outstring(1, "ok\n")
end
```

</details>

MARST messages:

```
prog.alg:7: error: declarator 'integer' in invalid position
prog.alg:9: error: missing semicolon after procedure declaration
prog.alg:9: error: unexpected eof
prog.alg:9: error: missing 'end' bracket
prog.alg:9: error: 4 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:7: error: declarator 'kam' in invalid position
prog.tarn:9: error: missing semicolon after procedure declaration
prog.tarn:9: error: unexpected eof
prog.tarn:9: error: missing 'eki' bracket
prog.tarn:9: error: 4 errors detected on the first pass; translation terminated
```


## Tool call 14: rejected by MARST

**Quick review.** *What it is:* 10 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* 3 MARST errors; declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:4: error: declarator 'own' in invalid position`); identifiers used without a declaration in scope (`prog.alg:9: error: identifier 'rndstate' not declared (see line 5)`).

File: [call14.tarn](F_tarn-s04/call14.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  sul kam rndstate;
  rndstate := 1;
  random := rndstate;
kam kk;
emits(1, "ok\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  own integer rndstate;
  rndstate := 1;
  random := rndstate;
integer kk;
outstring(1, "ok\n")
end
```

</details>

MARST messages:

```
prog.alg:4: error: declarator 'own' in invalid position
prog.alg:7: error: declarator 'integer' in invalid position
prog.alg:9: error: identifier 'rndstate' not declared (see line 5)
prog.alg:9: error: 3 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:4: error: declarator 'sul' in invalid position
prog.tarn:7: error: declarator 'kam' in invalid position
prog.tarn:9: error: identifier 'rndstate' not declared (see line 5)
prog.tarn:9: error: 3 errors detected on the first pass; translation terminated
```


## Tool call 15: ran, output not correct

**Quick review.** *What it is:* 13 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* printed 1 numbers, 0 of 40 right; first wrong: #1 is 3, expected 3882.

File: [call15.tarn](F_tarn-s04/call15.tarn)

```tarn
ova
kam mib f(p);
  kam p;
  ova sul kam w;
  w := p;
  f := w
eki;
kam kk;
kk := f(3);
emitn(1, kk);
emits(1, "\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure f(p);
  integer p;
  begin own integer w;
  w := p;
  f := w
end;
integer kk;
kk := f(3);
outinteger(1, kk);
outstring(1, "\n")
end
```

</details>

Program output:

```
3
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
3
```


**Harness:** You have used all your tool calls. Reply now with your final program.

**Harness:** You ran out of output space. Be brief: either call the tool or reply with your final program.

## Final answer: rejected by MARST

**Quick review.** *What it is:* 32 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; recursive sort, comparison passed as a procedure parameter. *Main pitfalls:* 5 MARST errors; declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:21: error: declarator 'integer' in invalid position`); identifiers used without a declaration in scope (`prog.alg:31: error: identifier 'kk' not declared (see line 24)`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:30: error: invalid start of program or precompiled procedure`).

File: [final.tarn](F_tarn-s04/final.tarn)

```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba rndstate := 1 ko rndstate := (25173 * rndstate + 13849) % 65536;
  random := rndstate
eki;
hep mib less(x, y);
  kam x, y;
  less := x < y;
hep mib comp2(x, y);
  kam x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v;
  tiv i := 2 nep 1 lum n ra ova v := a[i]; j := i - 1;
  shift: zu (j >= 1) & before(v, a[j]) ba ova a[j+1] := a[j]; j := j - 1; fes shift eki;
    a[j+1] := v
  eki;
kam kk;
kam gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
sortn(A, 20, less);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
emits(1, "\n");
sortn(A, 20, comp2);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
emits(1, "\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random(restart);
  Boolean restart;
  begin own integer rndstate;
  if restart then rndstate := 1 else rndstate := (25173 * rndstate + 13849) % 65536;
  random := rndstate
end;
Boolean procedure less(x, y);
  integer x, y;
  less := x < y;
Boolean procedure comp2(x, y);
  integer x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
procedure sortn(a, n, before);
  integer array a; integer n; Boolean procedure before;
  begin integer i, j, v;
  for i := 2 step 1 until n do begin v := a[i]; j := i - 1;
  shift: if (j >= 1) & before(v, a[j]) then begin a[j+1] := a[j]; j := j - 1; goto shift end;
    a[j+1] := v
  end;
integer kk;
integer array A[1:20];
random(true);
for kk := 1 step 1 until 20 do A[kk] := random(false);
sortn(A, 20, less);
for kk := 1 step 1 until 20 do outinteger(1, A[kk]) end;
outstring(1, "\n");
sortn(A, 20, comp2);
for kk := 1 step 1 until 20 do outinteger(1, A[kk]) end;
outstring(1, "\n")
end
```

</details>

MARST messages:

```
prog.alg:21: error: declarator 'integer' in invalid position
prog.alg:22: error: declarator 'integer' in invalid position
prog.alg:30: warning: semicolon found after program
prog.alg:30: error: invalid start of program or precompiled procedure
prog.alg:31: error: identifier 'kk' not declared (see line 24)
prog.alg:31: error: identifier 'A' not declared (see line 24)
prog.alg:31: error: 5 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole final reply</summary>

````markdown
```tarn
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba rndstate := 1 ko rndstate := (25173 * rndstate + 13849) % 65536;
  random := rndstate
eki;
hep mib less(x, y);
  kam x, y;
  less := x < y;
hep mib comp2(x, y);
  kam x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v;
  tiv i := 2 nep 1 lum n ra ova v := a[i]; j := i - 1;
  shift: zu (j >= 1) & before(v, a[j]) ba ova a[j+1] := a[j]; j := j - 1; fes shift eki;
    a[j+1] := v
  eki;
kam kk;
kam gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
sortn(A, 20, less);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
emits(1, "\n");
sortn(A, 20, comp2);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
emits(1, "\n")
eki
```
````

</details>
