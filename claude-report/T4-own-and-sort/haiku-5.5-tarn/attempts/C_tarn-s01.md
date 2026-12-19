# T4 own + sort · Haiku 5.5 · C_tarn · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s01.reasoning.md) · [Program files](C_tarn-s01/)

**Result:** correct · time 70 s · 16,272 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 33 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s01/answer.tarn)

```tarn
ova
kam gos a[1:20]; kam k, r;
kam mib random(restart); yor restart; hep restart;
ova sul kam state; kam t;
zu restart ba ova state:=1; random:=1 eki
ko ova t:=25173*state+13849; state:=t-(t%65536)*65536; random:=state eki
eki;
mib sort(a, n, before); yor n; kam gos a; kam n; hep mib before;
ova kam p, q, v;
p:=2;
outer: zu p>n ba fes done;
v:=a[p]; q:=p-1;
inner: zu q<1 ba fes place;
zu before(v,a[q]) ba ova a[q+1]:=a[q]; q:=q-1; fes inner eki;
place: a[q+1]:=v;
p:=p+1; fes outer;
done:
eki;
hep mib less(x,y); yor x,y; kam x,y;
less:=x<y;
hep mib before2(x,y); yor x,y; kam x,y;
ova kam mx, my;
mx:=x-(x%100)*100; my:=y-(y%100)*100;
before2:=(mx<my)|((mx=my)&(x>y))
eki;
r:=random(jiv);
tiv k:=1 nep 1 lum 20 ra a[k]:=random(kuz);
sort(a,20,less);
tiv k:=1 nep 1 lum 20 ra ova emitn(1,a[k]); emits(1,"\n") eki;
sort(a,20,before2);
tiv k:=1 nep 1 lum 20 ra ova emitn(1,a[k]); emits(1,"\n") eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer array a[1:20]; integer k, r;
integer procedure random(restart); value restart; Boolean restart;
begin own integer state; integer t;
if restart then begin state:=1; random:=1 end
else begin t:=25173*state+13849; state:=t-(t%65536)*65536; random:=state end
end;
procedure sort(a, n, before); value n; integer array a; integer n; Boolean procedure before;
begin integer p, q, v;
p:=2;
outer: if p>n then goto done;
v:=a[p]; q:=p-1;
inner: if q<1 then goto place;
if before(v,a[q]) then begin a[q+1]:=a[q]; q:=q-1; goto inner end;
place: a[q+1]:=v;
p:=p+1; goto outer;
done:
end;
Boolean procedure less(x,y); value x,y; integer x,y;
less:=x<y;
Boolean procedure before2(x,y); value x,y; integer x,y;
begin integer mx, my;
mx:=x-(x%100)*100; my:=y-(y%100)*100;
before2:=(mx<my)|((mx=my)&(x>y))
end;
r:=random(true);
for k:=1 step 1 until 20 do a[k]:=random(false);
sort(a,20,less);
for k:=1 step 1 until 20 do begin outinteger(1,a[k]); outstring(1,"\n") end;
sort(a,20,before2);
for k:=1 step 1 until 20 do begin outinteger(1,a[k]); outstring(1,"\n") end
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
kam gos a[1:20]; kam k, r;
kam mib random(restart); yor restart; hep restart;
ova sul kam state; kam t;
zu restart ba ova state:=1; random:=1 eki
ko ova t:=25173*state+13849; state:=t-(t%65536)*65536; random:=state eki
eki;
mib sort(a, n, before); yor n; kam gos a; kam n; hep mib before;
ova kam p, q, v;
p:=2;
outer: zu p>n ba fes done;
v:=a[p]; q:=p-1;
inner: zu q<1 ba fes place;
zu before(v,a[q]) ba ova a[q+1]:=a[q]; q:=q-1; fes inner eki;
place: a[q+1]:=v;
p:=p+1; fes outer;
done:
eki;
hep mib less(x,y); yor x,y; kam x,y;
less:=x<y;
hep mib before2(x,y); yor x,y; kam x,y;
ova kam mx, my;
mx:=x-(x%100)*100; my:=y-(y%100)*100;
before2:=(mx<my)|((mx=my)&(x>y))
eki;
r:=random(jiv);
tiv k:=1 nep 1 lum 20 ra a[k]:=random(kuz);
sort(a,20,less);
tiv k:=1 nep 1 lum 20 ra ova emitn(1,a[k]); emits(1,"\n") eki;
sort(a,20,before2);
tiv k:=1 nep 1 lum 20 ra ova emitn(1,a[k]); emits(1,"\n") eki
eki
```
````

</details>
