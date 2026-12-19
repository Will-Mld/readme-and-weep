# T1 Jensen sum · Haiku 5.5 · C_tarn · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s01.reasoning.md) · [Program files](C_tarn-s01/)

**Result:** correct · time 42 s · 9,506 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 23 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s01/answer.tarn)

```tarn
ova
kam i, j, n;
dol s1, s2, s3, s4;
kam gos a[1:3, 1:4], b[1:4, 1:3];
dol mib Summ (k, lo, hi, term); yor lo, hi;
kam k, lo, hi; dol term;
ova dol acc;
acc:=0;
tiv k:=lo nep 1 lum hi ra acc:=acc+term;
Summ:=acc
eki;
tiv i:=1 nep 1 lum 3 ra tiv j:=1 nep 1 lum 4 ra a[i,j]:=i+j;
tiv j:=1 nep 1 lum 4 ra tiv i:=1 nep 1 lum 3 ra b[j,i]:=j-i;
s1:=Summ(i,1,10,i*i);
s2:=Summ(i,1,100,1/i);
s3:=Summ(i,1,3,Summ(j,1,4,a[i,j]*b[j,i]));
s4:=Summ(n,1,50,1/(n*(n+1)));
emitn(1,entier(s1+0.5)); emits(1,"\n");
emitr(1,s2); emits(1,"\n");
emitn(1,entier(s3+0.5)); emits(1,"\n");
emitr(1,s4); emits(1,"\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i, j, n;
real s1, s2, s3, s4;
integer array a[1:3, 1:4], b[1:4, 1:3];
real procedure Summ (k, lo, hi, term); value lo, hi;
integer k, lo, hi; real term;
begin real acc;
acc:=0;
for k:=lo step 1 until hi do acc:=acc+term;
Summ:=acc
end;
for i:=1 step 1 until 3 do for j:=1 step 1 until 4 do a[i,j]:=i+j;
for j:=1 step 1 until 4 do for i:=1 step 1 until 3 do b[j,i]:=j-i;
s1:=Summ(i,1,10,i*i);
s2:=Summ(i,1,100,1/i);
s3:=Summ(i,1,3,Summ(j,1,4,a[i,j]*b[j,i]));
s4:=Summ(n,1,50,1/(n*(n+1)));
outinteger(1,entier(s1+0.5)); outstring(1,"\n");
outreal(1,s2); outstring(1,"\n");
outinteger(1,entier(s3+0.5)); outstring(1,"\n");
outreal(1,s4); outstring(1,"\n")
end
```

</details>

Program output:

```
385 
5.18737751764 
34 
0.980392156863
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```tarn
ova
kam i, j, n;
dol s1, s2, s3, s4;
kam gos a[1:3, 1:4], b[1:4, 1:3];
dol mib Summ (k, lo, hi, term); yor lo, hi;
kam k, lo, hi; dol term;
ova dol acc;
acc:=0;
tiv k:=lo nep 1 lum hi ra acc:=acc+term;
Summ:=acc
eki;
tiv i:=1 nep 1 lum 3 ra tiv j:=1 nep 1 lum 4 ra a[i,j]:=i+j;
tiv j:=1 nep 1 lum 4 ra tiv i:=1 nep 1 lum 3 ra b[j,i]:=j-i;
s1:=Summ(i,1,10,i*i);
s2:=Summ(i,1,100,1/i);
s3:=Summ(i,1,3,Summ(j,1,4,a[i,j]*b[j,i]));
s4:=Summ(n,1,50,1/(n*(n+1)));
emitn(1,entier(s1+0.5)); emits(1,"\n");
emitr(1,s2); emits(1,"\n");
emitn(1,entier(s3+0.5)); emits(1,"\n");
emitr(1,s4); emits(1,"\n")
eki
```
````

</details>
