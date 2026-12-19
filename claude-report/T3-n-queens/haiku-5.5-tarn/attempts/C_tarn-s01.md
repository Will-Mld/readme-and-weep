# T3 N-queens · Haiku 5.5 · C_tarn · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s01.reasoning.md) · [Program files](C_tarn-s01/)

**Result:** correct · time 34 s · 7,295 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 24 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s01/answer.tarn)

```tarn
ova
kam n, count, i;
hep gos colu[0:10], dg1[0:20], dg2[0:20];
mib place (r); yor r; kam r;
ova kam c;
  zu r>n ba count:=count+1 ko
  tiv c:=1 nep 1 lum n ra
    zu colu[c] & dg1[r+c] & dg2[r-c+n] ba ova
      colu[c]:=kuz; dg1[r+c]:=kuz; dg2[r-c+n]:=kuz;
      place(r+1);
      colu[c]:=jiv; dg1[r+c]:=jiv; dg2[r-c+n]:=jiv
    eki
eki;
tiv i:=0 nep 1 lum 10 ra colu[i]:=jiv;
tiv i:=0 nep 1 lum 20 ra ova dg1[i]:=jiv; dg2[i]:=jiv eki;
tiv n:=1 nep 1 lum 10 ra ova
  count:=0;
  place(1);
  emitn(1,n);
  emitn(1,count);
  emits(1,"\n")
eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer n, count, i;
Boolean array colu[0:10], dg1[0:20], dg2[0:20];
procedure place (r); value r; integer r;
begin integer c;
  if r>n then count:=count+1 else
  for c:=1 step 1 until n do
    if colu[c] & dg1[r+c] & dg2[r-c+n] then begin
      colu[c]:=false; dg1[r+c]:=false; dg2[r-c+n]:=false;
      place(r+1);
      colu[c]:=true; dg1[r+c]:=true; dg2[r-c+n]:=true
    end
end;
for i:=0 step 1 until 10 do colu[i]:=true;
for i:=0 step 1 until 20 do begin dg1[i]:=true; dg2[i]:=true end;
for n:=1 step 1 until 10 do begin
  count:=0;
  place(1);
  outinteger(1,n);
  outinteger(1,count);
  outstring(1,"\n")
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
kam n, count, i;
hep gos colu[0:10], dg1[0:20], dg2[0:20];
mib place (r); yor r; kam r;
ova kam c;
  zu r>n ba count:=count+1 ko
  tiv c:=1 nep 1 lum n ra
    zu colu[c] & dg1[r+c] & dg2[r-c+n] ba ova
      colu[c]:=kuz; dg1[r+c]:=kuz; dg2[r-c+n]:=kuz;
      place(r+1);
      colu[c]:=jiv; dg1[r+c]:=jiv; dg2[r-c+n]:=jiv
    eki
eki;
tiv i:=0 nep 1 lum 10 ra colu[i]:=jiv;
tiv i:=0 nep 1 lum 20 ra ova dg1[i]:=jiv; dg2[i]:=jiv eki;
tiv n:=1 nep 1 lum 10 ra ova
  count:=0;
  place(1);
  emitn(1,n);
  emitn(1,count);
  emits(1,"\n")
eki
eki
```
````

</details>
