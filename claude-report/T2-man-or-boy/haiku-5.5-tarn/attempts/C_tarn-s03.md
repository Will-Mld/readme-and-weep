# T2 Man or boy · Haiku 5.5 · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** rejected by the translator · time 45 s · 9,979 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `haiku`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 8 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name. *Main pitfalls:* 3 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:7: error: missing semicolon after procedure declaration`).

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova kam k, r;
kam mib A(k, x1, x2, x3, x4, x5); yor k; kam k, x1, x2, x3, x4, x5;
ova kam mib B; ova k := k - 1; B := A(k, B, x1, x2, x3, x4) eki;
ova zu k <= 0 ba A := x4 + x5 ko A := B eki;
tiv k := 0 nep 1 lum 10 ra
ova r := A(k, 2, -3, 1, -1, 4); emitn(1, r); emits(1, "\n") eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer k, r;
integer procedure A(k, x1, x2, x3, x4, x5); value k; integer k, x1, x2, x3, x4, x5;
begin integer procedure B; begin k := k - 1; B := A(k, B, x1, x2, x3, x4) end;
begin if k <= 0 then A := x4 + x5 else A := B end;
for k := 0 step 1 until 10 do
begin r := A(k, 2, -3, 1, -1, 4); outinteger(1, r); outstring(1, "\n") end
end
```

</details>

MARST messages:

```
prog.alg:7: error: missing semicolon after procedure declaration
prog.alg:7: error: unexpected eof
prog.alg:7: error: missing 'end' bracket
prog.alg:7: error: 3 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```tarn
ova kam k, r;
kam mib A(k, x1, x2, x3, x4, x5); yor k; kam k, x1, x2, x3, x4, x5;
ova kam mib B; ova k := k - 1; B := A(k, B, x1, x2, x3, x4) eki;
ova zu k <= 0 ba A := x4 + x5 ko A := B eki;
tiv k := 0 nep 1 lum 10 ra
ova r := A(k, 2, -3, 1, -1, 4); emitn(1, r); emits(1, "\n") eki
eki
```
````

</details>
