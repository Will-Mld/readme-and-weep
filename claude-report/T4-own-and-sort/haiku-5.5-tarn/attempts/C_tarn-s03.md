# T4 own + sort · Haiku 5.5 · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** correct · time 63 s · 15,123 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 33 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova
kam i, v;
kam gos arr[1:20];
kam mib random (restart); yor restart; hep restart;
ova sul kam state; kam t;
  zu restart ba ova state:=1; random:=1 eki
  ko ova t:=25173*state+13849; state:=t-65536*(t%65536); random:=state eki
eki;
mib sort (b, n, before); yor n;
kam gos b; kam n; hep mib before;
ova kam i, k, m, t;
  tiv i:=1 nep 1 lum n-1 ra
  ova
    m:=i;
    tiv k:=i+1 nep 1 lum n ra zu before(b[k], b[m]) ba m:=k;
    t:=b[i]; b[i]:=b[m]; b[m]:=t
  eki
eki;
hep mib lessf (x, y); yor x, y; kam x, y;
  lessf:=x<y;
hep mib modord (x, y); yor x, y; kam x, y;
ova kam rx, ry;
  rx:=x-100*(x%100); ry:=y-100*(y%100);
  modord:=(rx<ry) | ((rx=ry) & (x>y))
eki;
v:=random(jiv);
tiv i:=1 nep 1 lum 20 ra arr[i]:=random(kuz);
sort(arr, 20, lessf);
tiv i:=1 nep 1 lum 20 ra ova emitn(1, arr[i]); emits(1, "\n") eki;
sort(arr, 20, modord);
tiv i:=1 nep 1 lum 20 ra ova emitn(1, arr[i]); emits(1, "\n") eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i, v;
integer array arr[1:20];
integer procedure random (restart); value restart; Boolean restart;
begin own integer state; integer t;
  if restart then begin state:=1; random:=1 end
  else begin t:=25173*state+13849; state:=t-65536*(t%65536); random:=state end
end;
procedure sort (b, n, before); value n;
integer array b; integer n; Boolean procedure before;
begin integer i, k, m, t;
  for i:=1 step 1 until n-1 do
  begin
    m:=i;
    for k:=i+1 step 1 until n do if before(b[k], b[m]) then m:=k;
    t:=b[i]; b[i]:=b[m]; b[m]:=t
  end
end;
Boolean procedure lessf (x, y); value x, y; integer x, y;
  lessf:=x<y;
Boolean procedure modord (x, y); value x, y; integer x, y;
begin integer rx, ry;
  rx:=x-100*(x%100); ry:=y-100*(y%100);
  modord:=(rx<ry) | ((rx=ry) & (x>y))
end;
v:=random(true);
for i:=1 step 1 until 20 do arr[i]:=random(false);
sort(arr, 20, lessf);
for i:=1 step 1 until 20 do begin outinteger(1, arr[i]); outstring(1, "\n") end;
sort(arr, 20, modord);
for i:=1 step 1 until 20 do begin outinteger(1, arr[i]); outstring(1, "\n") end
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
kam i, v;
kam gos arr[1:20];
kam mib random (restart); yor restart; hep restart;
ova sul kam state; kam t;
  zu restart ba ova state:=1; random:=1 eki
  ko ova t:=25173*state+13849; state:=t-65536*(t%65536); random:=state eki
eki;
mib sort (b, n, before); yor n;
kam gos b; kam n; hep mib before;
ova kam i, k, m, t;
  tiv i:=1 nep 1 lum n-1 ra
  ova
    m:=i;
    tiv k:=i+1 nep 1 lum n ra zu before(b[k], b[m]) ba m:=k;
    t:=b[i]; b[i]:=b[m]; b[m]:=t
  eki
eki;
hep mib lessf (x, y); yor x, y; kam x, y;
  lessf:=x<y;
hep mib modord (x, y); yor x, y; kam x, y;
ova kam rx, ry;
  rx:=x-100*(x%100); ry:=y-100*(y%100);
  modord:=(rx<ry) | ((rx=ry) & (x>y))
eki;
v:=random(jiv);
tiv i:=1 nep 1 lum 20 ra arr[i]:=random(kuz);
sort(arr, 20, lessf);
tiv i:=1 nep 1 lum 20 ra ova emitn(1, arr[i]); emits(1, "\n") eki;
sort(arr, 20, modord);
tiv i:=1 nep 1 lum 20 ra ova emitn(1, arr[i]); emits(1, "\n") eki
eki
```
````

</details>
