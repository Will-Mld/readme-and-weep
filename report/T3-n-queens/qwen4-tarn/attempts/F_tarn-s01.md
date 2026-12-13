# T3 N-queens · qwen4:35b-a3b · F_tarn · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/F_tarn.txt) · [Model's reasoning](F_tarn-s01.reasoning.md) · [Program files](F_tarn-s01/)

**Result:** correct · time 17.4 min · 15,916 output tokens · 7 tool calls · last test run was correct

Condition F-Tarn: the Tarn report + notes + the tool. Run `disguise1`, seed 1017.

## The conversation

The first message is the prompt (linked above). Every program the model sent to the tool is shown with a quick review, followed by what the tool answered (exactly what the model saw).

## Tool call 1: rejected by MARST

**Quick review.** *What it is:* 21 lines, 1 procedure; recursive Place; Boolean arrays. *Main pitfalls:* 12 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:5: error: invalid use of delimiter 'else' as expression operand`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:7: error: invalid character '�'`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap).

File: [call01.tarn](F_tarn-s01/call01.tarn)

```tarn
ova kam n, cnt, c;
hep gos used[1:10], d1[1:20], d2[1:19];
mib Place(row); kam row;
ova kam cc;
zu row>n ba cnt:=cnt+1 **ko**
tiv cc:=1 nep 1 lum n ra ova
  zu ¬used[cc] & ¬d1[cc+row] & ¬d2[row-cc+10] ba ova
    used[cc]:=jiv; d1[cc+row]:=jiv; d2[row-cc+10]:=jiv;
    Place(row+1);
    used[cc]:=kuz; d1[cc+row]:=kuz; d2[row-cc+10]:=kuz
  **eki**
**eki**;
tiv c:=1 nep 1 lum 10 ra used[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d1[c]:=kuz;
tiv c:=1 nep 1 lum 19 ra d2[c]:=kuz;
tiv n:=1 nep 1 lum 10 ra ova
  cnt:=0;
  Place(1);
  emitn(1,n); emitn(1,cnt); emits(1,"\n")
**eki**
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer n, cnt, c;
Boolean array used[1:10], d1[1:20], d2[1:19];
procedure Place(row); integer row;
begin integer cc;
if row>n then cnt:=cnt+1 **else**
for cc:=1 step 1 until n do begin
  if ¬used[cc] & ¬d1[cc+row] & ¬d2[row-cc+10] then begin
    used[cc]:=true; d1[cc+row]:=true; d2[row-cc+10]:=true;
    Place(row+1);
    used[cc]:=false; d1[cc+row]:=false; d2[row-cc+10]:=false
  **end**
**end**;
for c:=1 step 1 until 10 do used[c]:=false;
for c:=1 step 1 until 20 do d1[c]:=false;
for c:=1 step 1 until 19 do d2[c]:=false;
for n:=1 step 1 until 10 do begin
  cnt:=0;
  Place(1);
  outinteger(1,n); outinteger(1,cnt); outstring(1,"\n")
**end**
```

</details>

MARST messages:

```
prog.alg:5: error: invalid use of delimiter 'else' as expression operand
prog.alg:6: error: invalid use of delimiter 'for' as expression operand
prog.alg:6: error: missing semicolon, 'else', or 'end' after statement
prog.alg:7: error: invalid character '�'
prog.alg:7: error: invalid character '�'
prog.alg:7: error: invalid character '�'
prog.alg:7: error: invalid character '�'
prog.alg:7: error: invalid character '�'
prog.alg:7: error: invalid character '�'
prog.alg:11: error: invalid use of delimiter 'end' as expression operand
prog.alg:11: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:12: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:20: error: missing semicolon, 'else', or 'end' after statement
prog.alg:20: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:20: warning: comment sequence following 'end' terminated by eof
prog.alg:20: error: missing 'end' bracket
prog.alg:20: error: 12 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:5: error: invalid use of delimiter 'ko' as expression operand
prog.tarn:6: error: invalid use of delimiter 'tiv' as expression operand
prog.tarn:6: error: missing semicolon, 'ko', or 'eki' after statement
prog.tarn:7: error: invalid character '�'
prog.tarn:7: error: invalid character '�'
prog.tarn:7: error: invalid character '�'
prog.tarn:7: error: invalid character '�'
prog.tarn:7: error: invalid character '�'
prog.tarn:7: error: invalid character '�'
prog.tarn:11: error: invalid use of delimiter 'eki' as expression operand
prog.tarn:11: warning: comment sequence following 'eki' contains delimiter(s)
prog.tarn:12: warning: comment sequence following 'eki' contains delimiter(s)
prog.tarn:20: error: missing semicolon, 'ko', or 'eki' after statement
prog.tarn:20: warning: comment sequence following 'eki' contains delimiter(s)
prog.tarn:20: warning: comment sequence following 'eki' terminated by eof
prog.tarn:20: error: missing 'eki' bracket
prog.tarn:20: error: 12 errors detected on the first pass; translation terminated
```


**Model:**

> The `**` for exponentiation collides with `**ko**`-style delimiters, and `¬` isn't ASCII. Keywords should be plain words; let me fix that.

## Tool call 2: rejected by MARST

**Quick review.** *What it is:* 21 lines, 1 procedure; recursive Place; Boolean arrays. *Main pitfalls:* 4 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:20: error: missing 'end' bracket`).

File: [call02.tarn](F_tarn-s01/call02.tarn)

```tarn
ova kam n, cnt, c;
hep gos used[1:10], d1[1:20], d2[1:19];
mib Place(row); kam row;
ova kam cc;
zu row>n ba cnt:=cnt+1 ko
tiv cc:=1 nep 1 lum n ra ova
  zu !used[cc] & !d1[cc+row] & !d2[row-cc+10] ba ova
    used[cc]:=jiv; d1[cc+row]:=jiv; d2[row-cc+10]:=jiv;
    Place(row+1);
    used[cc]:=kuz; d1[cc+row]:=kuz; d2[row-cc+10]:=kuz
  eki
eki;
tiv c:=1 nep 1 lum 10 ra used[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d1[c]:=kuz;
tiv c:=1 nep 1 lum 19 ra d2[c]:=kuz;
tiv n:=1 nep 1 lum 10 ra ova
  cnt:=0;
  Place(1);
  emitn(1,n); emitn(1,cnt); emits(1,"\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer n, cnt, c;
Boolean array used[1:10], d1[1:20], d2[1:19];
procedure Place(row); integer row;
begin integer cc;
if row>n then cnt:=cnt+1 else
for cc:=1 step 1 until n do begin
  if !used[cc] & !d1[cc+row] & !d2[row-cc+10] then begin
    used[cc]:=true; d1[cc+row]:=true; d2[row-cc+10]:=true;
    Place(row+1);
    used[cc]:=false; d1[cc+row]:=false; d2[row-cc+10]:=false
  end
end;
for c:=1 step 1 until 10 do used[c]:=false;
for c:=1 step 1 until 20 do d1[c]:=false;
for c:=1 step 1 until 19 do d2[c]:=false;
for n:=1 step 1 until 10 do begin
  cnt:=0;
  Place(1);
  outinteger(1,n); outinteger(1,cnt); outstring(1,"\n")
end
```

</details>

MARST messages:

```
prog.alg:20: error: missing 'end' bracket
prog.alg:20: error: missing semicolon after procedure declaration
prog.alg:20: error: unexpected eof
prog.alg:20: error: missing 'end' bracket
prog.alg:20: error: 4 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:20: error: missing 'eki' bracket
prog.tarn:20: error: missing semicolon after procedure declaration
prog.tarn:20: error: unexpected eof
prog.tarn:20: error: missing 'eki' bracket
prog.tarn:20: error: 4 errors detected on the first pass; translation terminated
```


**Model:**

> The top-level `ova` on line 1 is never closed. Let me add the final `eki`.

## Tool call 3: rejected by MARST

**Quick review.** *What it is:* 22 lines, 1 procedure; recursive Place; Boolean arrays. *Main pitfalls:* 3 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:21: error: missing semicolon after procedure declaration`).

File: [call03.tarn](F_tarn-s01/call03.tarn)

```tarn
ova kam n, cnt, c;
hep gos used[1:10], d1[1:20], d2[1:20];
mib Place(row); kam row;
ova kam cc;
zu row>n ba cnt:=cnt+1 ko
tiv cc:=1 nep 1 lum n ra ova
  zu !used[cc] & !d1[cc+row] & !d2[row-cc+10] ba ova
    used[cc]:=jiv; d1[cc+row]:=jiv; d2[row-cc+10]:=jiv;
    Place(row+1);
    used[cc]:=kuz; d1[cc+row]:=kuz; d2[row-cc+10]:=kuz
  eki
eki;
tiv c:=1 nep 1 lum 10 ra used[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d1[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d2[c]:=kuz;
tiv n:=1 nep 1 lum 10 ra ova
  cnt:=0;
  Place(1);
  emitn(1,n); emitn(1,cnt); emits(1,"\n")
eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer n, cnt, c;
Boolean array used[1:10], d1[1:20], d2[1:20];
procedure Place(row); integer row;
begin integer cc;
if row>n then cnt:=cnt+1 else
for cc:=1 step 1 until n do begin
  if !used[cc] & !d1[cc+row] & !d2[row-cc+10] then begin
    used[cc]:=true; d1[cc+row]:=true; d2[row-cc+10]:=true;
    Place(row+1);
    used[cc]:=false; d1[cc+row]:=false; d2[row-cc+10]:=false
  end
end;
for c:=1 step 1 until 10 do used[c]:=false;
for c:=1 step 1 until 20 do d1[c]:=false;
for c:=1 step 1 until 20 do d2[c]:=false;
for n:=1 step 1 until 10 do begin
  cnt:=0;
  Place(1);
  outinteger(1,n); outinteger(1,cnt); outstring(1,"\n")
end
end
```

</details>

MARST messages:

```
prog.alg:21: error: missing semicolon after procedure declaration
prog.alg:21: error: unexpected eof
prog.alg:21: error: missing 'end' bracket
prog.alg:21: error: 3 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:21: error: missing semicolon after procedure declaration
prog.tarn:21: error: unexpected eof
prog.tarn:21: error: missing 'eki' bracket
prog.tarn:21: error: 3 errors detected on the first pass; translation terminated
```


**Model:**

> Let me isolate the issue with a minimal program.

## Tool call 4: rejected by MARST

**Quick review.** *What it is:* 7 lines, 1 procedure; no recursive procedure. *Main pitfalls:* 4 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:4: error: invalid use of delimiter 'end' as expression operand`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap).

File: [call04.tarn](F_tarn-s01/call04.tarn)

```tarn
ova kam n;
mib P(row); kam row;
ova kam cc;
n:=n+1 **eki** P
emitn(1,n); P(1); emitn(1,n)
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer n;
procedure P(row); integer row;
begin integer cc;
n:=n+1 **end** P
outinteger(1,n); P(1); outinteger(1,n)
end
```

</details>

MARST messages:

```
prog.alg:4: error: invalid use of delimiter 'end' as expression operand
prog.alg:4: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:6: error: missing semicolon after procedure declaration
prog.alg:6: error: unexpected eof
prog.alg:6: error: missing 'end' bracket
prog.alg:6: error: 4 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:4: error: invalid use of delimiter 'eki' as expression operand
prog.tarn:4: warning: comment sequence following 'eki' contains delimiter(s)
prog.tarn:6: error: missing semicolon after procedure declaration
prog.tarn:6: error: unexpected eof
prog.tarn:6: error: missing 'eki' bracket
prog.tarn:6: error: 4 errors detected on the first pass; translation terminated
```


**Model:**

> I accidentally typed `**eki**` with asterisks. Keywords must be plain words.

## Tool call 5: rejected by MARST

**Quick review.** *What it is:* 21 lines, 1 procedure; recursive Place; Boolean arrays. *Main pitfalls:* 4 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:20: error: missing 'end' bracket`).

File: [call05.tarn](F_tarn-s01/call05.tarn)

```tarn
ova kam n, cnt, c;
hep gos used[1:10], d1[1:20], d2[1:20];
mib Place(row); kam row;
ova kam cc;
zu row>n ba cnt:=cnt+1 ko
tiv cc:=1 nep 1 lum n ra ova
  zu !used[cc] & !d1[cc+row] & !d2[row-cc+10] ba ova
    used[cc]:=jiv; d1[cc+row]:=jiv; d2[row-cc+10]:=jiv;
    Place(row+1);
    used[cc]:=kuz; d1[cc+row]:=kuz; d2[row-cc+10]:=kuz
  eki
eki;
tiv c:=1 nep 1 lum 10 ra used[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d1[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d2[c]:=kuz;
tiv n:=1 nep 1 lum 10 ra ova
  cnt:=0;
  Place(1);
  emitn(1,n); emitn(1,cnt); emits(1,"\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer n, cnt, c;
Boolean array used[1:10], d1[1:20], d2[1:20];
procedure Place(row); integer row;
begin integer cc;
if row>n then cnt:=cnt+1 else
for cc:=1 step 1 until n do begin
  if !used[cc] & !d1[cc+row] & !d2[row-cc+10] then begin
    used[cc]:=true; d1[cc+row]:=true; d2[row-cc+10]:=true;
    Place(row+1);
    used[cc]:=false; d1[cc+row]:=false; d2[row-cc+10]:=false
  end
end;
for c:=1 step 1 until 10 do used[c]:=false;
for c:=1 step 1 until 20 do d1[c]:=false;
for c:=1 step 1 until 20 do d2[c]:=false;
for n:=1 step 1 until 10 do begin
  cnt:=0;
  Place(1);
  outinteger(1,n); outinteger(1,cnt); outstring(1,"\n")
end
```

</details>

MARST messages:

```
prog.alg:20: error: missing 'end' bracket
prog.alg:20: error: missing semicolon after procedure declaration
prog.alg:20: error: unexpected eof
prog.alg:20: error: missing 'end' bracket
prog.alg:20: error: 4 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:20: error: missing 'eki' bracket
prog.tarn:20: error: missing semicolon after procedure declaration
prog.tarn:20: error: unexpected eof
prog.tarn:20: error: missing 'eki' bracket
prog.tarn:20: error: 4 errors detected on the first pass; translation terminated
```


**Model:**

> There's an imbalance in the brackets: I opened four `ova`s (lines 1, 4, 6, 7), but closed only three `eki`s. One more `eki` is needed.

## Tool call 6: rejected by MARST

**Quick review.** *What it is:* 22 lines, 1 procedure; recursive Place; Boolean arrays. *Main pitfalls:* 3 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:21: error: missing semicolon after procedure declaration`).

File: [call06.tarn](F_tarn-s01/call06.tarn)

```tarn
ova kam n, cnt, c;
hep gos used[1:10], d1[1:20], d2[1:20];
mib Place(row); kam row;
ova kam cc;
zu row>n ba cnt:=cnt+1 ko
tiv cc:=1 nep 1 lum n ra ova
  zu !used[cc] & !d1[cc+row] & !d2[row-cc+10] ba ova
    used[cc]:=jiv; d1[cc+row]:=jiv; d2[row-cc+10]:=jiv;
    Place(row+1);
    used[cc]:=kuz; d1[cc+row]:=kuz; d2[row-cc+10]:=kuz
  eki
eki;
tiv c:=1 nep 1 lum 10 ra used[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d1[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d2[c]:=kuz;
tiv n:=1 nep 1 lum 10 ra ova
  cnt:=0;
  Place(1);
  emitn(1,n); emitn(1,cnt); emits(1,"\n")
eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer n, cnt, c;
Boolean array used[1:10], d1[1:20], d2[1:20];
procedure Place(row); integer row;
begin integer cc;
if row>n then cnt:=cnt+1 else
for cc:=1 step 1 until n do begin
  if !used[cc] & !d1[cc+row] & !d2[row-cc+10] then begin
    used[cc]:=true; d1[cc+row]:=true; d2[row-cc+10]:=true;
    Place(row+1);
    used[cc]:=false; d1[cc+row]:=false; d2[row-cc+10]:=false
  end
end;
for c:=1 step 1 until 10 do used[c]:=false;
for c:=1 step 1 until 20 do d1[c]:=false;
for c:=1 step 1 until 20 do d2[c]:=false;
for n:=1 step 1 until 10 do begin
  cnt:=0;
  Place(1);
  outinteger(1,n); outinteger(1,cnt); outstring(1,"\n")
end
end
```

</details>

MARST messages:

```
prog.alg:21: error: missing semicolon after procedure declaration
prog.alg:21: error: unexpected eof
prog.alg:21: error: missing 'end' bracket
prog.alg:21: error: 3 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.tarn:21: error: missing semicolon after procedure declaration
prog.tarn:21: error: unexpected eof
prog.tarn:21: error: missing 'eki' bracket
prog.tarn:21: error: 3 errors detected on the first pass; translation terminated
```


**Model:**

> Let me carefully restructure with matched brackets — I'll make the recursion body a single compound statement.

## Tool call 7: ran, output correct

**Quick review.** *What it is:* 21 lines, 1 procedure; recursive Place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [call07.tarn](F_tarn-s01/call07.tarn)

```tarn
ova kam n, cnt, c;
hep gos used[1:10], d1[1:20], d2[1:20];
mib Place(row); kam row;
ova kam cc;
zu row>n ba cnt:=cnt+1 ko
tiv cc:=1 nep 1 lum n ra zu !used[cc] & !d1[cc+row] & !d2[row-cc+10] ba ova
  used[cc]:=jiv; d1[cc+row]:=jiv; d2[row-cc+10]:=jiv;
  Place(row+1);
  used[cc]:=kuz; d1[cc+row]:=kuz; d2[row-cc+10]:=kuz
eki
eki;
tiv c:=1 nep 1 lum 10 ra used[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d1[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d2[c]:=kuz;
tiv n:=1 nep 1 lum 10 ra ova
  cnt:=0;
  Place(1);
  emitn(1,n); emitn(1,cnt); emits(1,"\n")
eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer n, cnt, c;
Boolean array used[1:10], d1[1:20], d2[1:20];
procedure Place(row); integer row;
begin integer cc;
if row>n then cnt:=cnt+1 else
for cc:=1 step 1 until n do if !used[cc] & !d1[cc+row] & !d2[row-cc+10] then begin
  used[cc]:=true; d1[cc+row]:=true; d2[row-cc+10]:=true;
  Place(row+1);
  used[cc]:=false; d1[cc+row]:=false; d2[row-cc+10]:=false
end
end;
for c:=1 step 1 until 10 do used[c]:=false;
for c:=1 step 1 until 20 do d1[c]:=false;
for c:=1 step 1 until 20 do d2[c]:=false;
for n:=1 step 1 until 10 do begin
  cnt:=0;
  Place(1);
  outinteger(1,n); outinteger(1,cnt); outstring(1,"\n")
end
end
```

</details>

Program output:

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


**Tool answered:**

```
The program compiled and ran.
Standard output:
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


## Final answer: correct

**Quick review.** *What it is:* 21 lines, 1 procedure; recursive Place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [final.tarn](F_tarn-s01/final.tarn)

```tarn
ova kam n, cnt, c;
hep gos used[1:10], d1[1:20], d2[1:20];
mib Place(row); kam row;
ova kam cc;
zu row>n ba cnt:=cnt+1 ko
tiv cc:=1 nep 1 lum n ra zu !used[cc] & !d1[cc+row] & !d2[row-cc+10] ba ova
  used[cc]:=jiv; d1[cc+row]:=jiv; d2[row-cc+10]:=jiv;
  Place(row+1);
  used[cc]:=kuz; d1[cc+row]:=kuz; d2[row-cc+10]:=kuz
eki
eki;
tiv c:=1 nep 1 lum 10 ra used[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d1[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d2[c]:=kuz;
tiv n:=1 nep 1 lum 10 ra ova
  cnt:=0;
  Place(1);
  emitn(1,n); emitn(1,cnt); emits(1,"\n")
eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer n, cnt, c;
Boolean array used[1:10], d1[1:20], d2[1:20];
procedure Place(row); integer row;
begin integer cc;
if row>n then cnt:=cnt+1 else
for cc:=1 step 1 until n do if !used[cc] & !d1[cc+row] & !d2[row-cc+10] then begin
  used[cc]:=true; d1[cc+row]:=true; d2[row-cc+10]:=true;
  Place(row+1);
  used[cc]:=false; d1[cc+row]:=false; d2[row-cc+10]:=false
end
end;
for c:=1 step 1 until 10 do used[c]:=false;
for c:=1 step 1 until 20 do d1[c]:=false;
for c:=1 step 1 until 20 do d2[c]:=false;
for n:=1 step 1 until 10 do begin
  cnt:=0;
  Place(1);
  outinteger(1,n); outinteger(1,cnt); outstring(1,"\n")
end
end
```

</details>

Program output:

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


<details><summary>The model's whole final reply</summary>

````markdown
The output matches the known sequence of queen counts (1, 0, 0, 2, 10, 4, 40, 92, 352, 724). The program is correct.

```tarn
ova kam n, cnt, c;
hep gos used[1:10], d1[1:20], d2[1:20];
mib Place(row); kam row;
ova kam cc;
zu row>n ba cnt:=cnt+1 ko
tiv cc:=1 nep 1 lum n ra zu !used[cc] & !d1[cc+row] & !d2[row-cc+10] ba ova
  used[cc]:=jiv; d1[cc+row]:=jiv; d2[row-cc+10]:=jiv;
  Place(row+1);
  used[cc]:=kuz; d1[cc+row]:=kuz; d2[row-cc+10]:=kuz
eki
eki;
tiv c:=1 nep 1 lum 10 ra used[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d1[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d2[c]:=kuz;
tiv n:=1 nep 1 lum 10 ra ova
  cnt:=0;
  Place(1);
  emitn(1,n); emitn(1,cnt); emits(1,"\n")
eki
eki
```
````

</details>
