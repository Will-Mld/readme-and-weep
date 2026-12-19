# T2 Man or boy · Haiku 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** correct · time 20 s · 4,104 output tokens

Condition C: full Revised Report + notes. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 21 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
integer procedure A(k, x1, x2, x3, x4, x5);
value k;
integer k, x1, x2, x3, x4, x5;
begin
  integer procedure B;
  begin
    k := k - 1;
    B := A(k, B, x1, x2, x3, x4)
  end;
  if k <= 0 then A := x4 + x5
  else A := B
end;
integer n;
for n := 0 step 1 until 10 do
begin
  outinteger(1, A(n, 2, -3, 1, -1, 4));
  outstring(1, "\n")
end
end
```

Program output:

```
3 
0 
-2 
-1 
1 
1 
2 
1 
-8 
-31 
-75
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
integer procedure A(k, x1, x2, x3, x4, x5);
value k;
integer k, x1, x2, x3, x4, x5;
begin
  integer procedure B;
  begin
    k := k - 1;
    B := A(k, B, x1, x2, x3, x4)
  end;
  if k <= 0 then A := x4 + x5
  else A := B
end;
integer n;
for n := 0 step 1 until 10 do
begin
  outinteger(1, A(n, 2, -3, 1, -1, 4));
  outstring(1, "\n")
end
end
```
````

</details>
