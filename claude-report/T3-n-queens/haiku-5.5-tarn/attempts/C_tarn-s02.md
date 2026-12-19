# T3 N-queens · Haiku 5.5 · C_tarn · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s02.reasoning.md) · [Program files](C_tarn-s02/)

**Result:** correct · time 34 s · 7,316 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 23 lines, 1 procedure; recursive place. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s02/answer.tarn)

```tarn
ova
kam n, cnt;
gos c[1:10];
mib place (row); yor row; kam row;
ova kam col, r; hep ok;
zu row>n ba cnt:=cnt+1 ko
tiv col:=1 nep 1 lum n ra
ova
    ok:=jiv;
    tiv r:=1 nep 1 lum row-1 ra zu c[r]=col | iabs(c[r]-col)=row-r ba ok:=kuz;
    zu ok ba ova c[row]:=col; place(row+1) eki
eki
eki;
tiv n:=1 nep 1 lum 10 ra
ova
    cnt:=0;
    place(1);
    emitn(1, n);
    emitn(1, cnt);
    emits(1, "\n")
eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer n, cnt;
array c[1:10];
procedure place (row); value row; integer row;
begin integer col, r; Boolean ok;
if row>n then cnt:=cnt+1 else
for col:=1 step 1 until n do
begin
    ok:=true;
    for r:=1 step 1 until row-1 do if c[r]=col | iabs(c[r]-col)=row-r then ok:=false;
    if ok then begin c[row]:=col; place(row+1) end
end
end;
for n:=1 step 1 until 10 do
begin
    cnt:=0;
    place(1);
    outinteger(1, n);
    outinteger(1, cnt);
    outstring(1, "\n")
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


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```tarn
ova
kam n, cnt;
gos c[1:10];
mib place (row); yor row; kam row;
ova kam col, r; hep ok;
zu row>n ba cnt:=cnt+1 ko
tiv col:=1 nep 1 lum n ra
ova
    ok:=jiv;
    tiv r:=1 nep 1 lum row-1 ra zu c[r]=col | iabs(c[r]-col)=row-r ba ok:=kuz;
    zu ok ba ova c[row]:=col; place(row+1) eki
eki
eki;
tiv n:=1 nep 1 lum 10 ra
ova
    cnt:=0;
    place(1);
    emitn(1, n);
    emitn(1, cnt);
    emits(1, "\n")
eki
eki
```
````

</details>
