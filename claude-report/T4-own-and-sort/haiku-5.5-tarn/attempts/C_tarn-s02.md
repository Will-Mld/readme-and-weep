# T4 own + sort · Haiku 5.5 · C_tarn · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s02.reasoning.md) · [Program files](C_tarn-s02/)

**Result:** correct · time 75 s · 17,340 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 27 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s02/answer.tarn)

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

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i, k, t;
integer array arr[1:20];
integer procedure random (restart); value restart; Boolean restart;
begin own integer state;
if restart then state:=1 else state:=(25173*state+13849)-65536*((25173*state+13849)%65536);
random:=state
end;
procedure sortarr (a, n, before); value n; integer array a; integer n; Boolean procedure before;
begin integer i, j, t;
for i:=1 step 1 until n-1 do for j:=1 step 1 until n-i do if before(a[j+1], a[j]) then begin t:=a[j]; a[j]:=a[j+1]; a[j+1]:=t end
end;
Boolean procedure cmp1 (x, y); value x, y; integer x, y;
cmp1:=(x<y);
Boolean procedure cmp2 (x, y); value x, y; integer x, y;
begin integer p, q;
p:=x-100*(x%100); q:=y-100*(y%100);
cmp2:=(p<q) | ((p=q) & (x>y))
end;
t:=random(true);
for k:=1 step 1 until 20 do arr[k]:=random(false);
sortarr(arr, 20, cmp1);
for k:=1 step 1 until 20 do begin outinteger(1, arr[k]); outstring(1, "\n") end;
sortarr(arr, 20, cmp2);
for k:=1 step 1 until 20 do begin outinteger(1, arr[k]); outstring(1, "\n") end
end
```

</details>

Program output:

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
[... 40 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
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
````

</details>
