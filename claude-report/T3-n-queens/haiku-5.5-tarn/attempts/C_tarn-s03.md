# T3 N-queens · Haiku 5.5 · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** correct · time 46 s · 10,675 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 24 lines, 1 procedure; recursive place. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova kam n, count, i;
kam gos cols[0:20], d1[0:20], d2[0:20];
mib place (r); yor r; kam r;
ova kam c;
  zu r>n ba count:=count+1 ko
  ova
    tiv c:=1 nep 1 lum n ra
      zu cols[c]=0 & d1[r+c]=0 & d2[r-c+9]=0 ba
      ova
        cols[c]:=1; d1[r+c]:=1; d2[r-c+9]:=1;
        place(r+1);
        cols[c]:=0; d1[r+c]:=0; d2[r-c+9]:=0
      eki
  eki
eki;
tiv n:=1 nep 1 lum 10 ra
ova
  count:=0;
  tiv i:=0 nep 1 lum 20 ra ova cols[i]:=0; d1[i]:=0; d2[i]:=0 eki;
  place(1);
  emitn(1,n); emitn(1,count); emits(1,"\n")
eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer n, count, i;
integer array cols[0:20], d1[0:20], d2[0:20];
procedure place (r); value r; integer r;
begin integer c;
  if r>n then count:=count+1 else
  begin
    for c:=1 step 1 until n do
      if cols[c]=0 & d1[r+c]=0 & d2[r-c+9]=0 then
      begin
        cols[c]:=1; d1[r+c]:=1; d2[r-c+9]:=1;
        place(r+1);
        cols[c]:=0; d1[r+c]:=0; d2[r-c+9]:=0
      end
  end
end;
for n:=1 step 1 until 10 do
begin
  count:=0;
  for i:=0 step 1 until 20 do begin cols[i]:=0; d1[i]:=0; d2[i]:=0 end;
  place(1);
  outinteger(1,n); outinteger(1,count); outstring(1,"\n")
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
ova kam n, count, i;
kam gos cols[0:20], d1[0:20], d2[0:20];
mib place (r); yor r; kam r;
ova kam c;
  zu r>n ba count:=count+1 ko
  ova
    tiv c:=1 nep 1 lum n ra
      zu cols[c]=0 & d1[r+c]=0 & d2[r-c+9]=0 ba
      ova
        cols[c]:=1; d1[r+c]:=1; d2[r-c+9]:=1;
        place(r+1);
        cols[c]:=0; d1[r+c]:=0; d2[r-c+9]:=0
      eki
  eki
eki;
tiv n:=1 nep 1 lum 10 ra
ova
  count:=0;
  tiv i:=0 nep 1 lum 20 ra ova cols[i]:=0; d1[i]:=0; d2[i]:=0 eki;
  place(1);
  emitn(1,n); emitn(1,count); emits(1,"\n")
eki
eki
```
````

</details>
