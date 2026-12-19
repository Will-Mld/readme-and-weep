# T2 Man or boy · Haiku 5.5 · C_tarn · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s02.reasoning.md) · [Program files](C_tarn-s02/)

**Result:** runtime error · time 44 s · 8,892 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `haiku`.

## Answer: runtime error

**Quick review.** *What it is:* 11 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name. *Main pitfalls:* runtime error: crashed without a message (typically a stack overflow from runaway recursion).

File: [answer.tarn](C_tarn-s02/answer.tarn)

```tarn
ova
kam mib A (k, x1, x2, x3, x4, x5); yor k; kam k, x1, x2, x3, x4, x5;
ova
kam mib B;
ova k:=k-1; B:=A(k,B,x1,x2,x3,x4); A:=B eki;
zu k<=0 ba A:=x4+x5 ko B
eki;
kam i;
tiv i:=0 nep 1 lum 10 ra ova emitn(1,A(i,2,-3,1,-1,4)); emits(1,"\n") eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure A (k, x1, x2, x3, x4, x5); value k; integer k, x1, x2, x3, x4, x5;
begin
integer procedure B;
begin k:=k-1; B:=A(k,B,x1,x2,x3,x4); A:=B end;
if k<=0 then A:=x4+x5 else B
end;
integer i;
for i:=0 step 1 until 10 do begin outinteger(1,A(i,2,-3,1,-1,4)); outstring(1,"\n") end
end
```

</details>

<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```tarn
ova
kam mib A (k, x1, x2, x3, x4, x5); yor k; kam k, x1, x2, x3, x4, x5;
ova
kam mib B;
ova k:=k-1; B:=A(k,B,x1,x2,x3,x4); A:=B eki;
zu k<=0 ba A:=x4+x5 ko B
eki;
kam i;
tiv i:=0 nep 1 lum 10 ra ova emitn(1,A(i,2,-3,1,-1,4)); emits(1,"\n") eki
eki
```
````

</details>
