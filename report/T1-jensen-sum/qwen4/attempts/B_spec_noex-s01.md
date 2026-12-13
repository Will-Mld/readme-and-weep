# T1 Jensen sum · qwen4:35b-a3b · B_spec_noex · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s01.reasoning.md) · [Program files](B_spec_noex-s01/)

**Result:** runtime error · time 27.2 min · 31,567 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 1017.

## Answer: runtime error

**Quick review.** *What it is:* 30 lines, 1 procedure; no generic summation by name detected; the double sum nests the procedure in its own argument. *Main pitfalls:* runtime error: fault: value of subscript expression not within declared bounds of array.

File: [answer.alg](B_spec_noex-s01/answer.alg)

```algol
begin
  integer gi, gj;
  integer array a[1:3, 1:4];
  integer array b[1:4, 1:3];
  integer i, j, r1, r3;
  real r2, r4;
  real procedure sum(term, lo, hi);
    value lo, hi;
    real term; integer lo, hi;
    begin
      real total; integer ctr;
      total := 0;
      for ctr := lo step 1 until hi do
        begin gi := ctr; total := total + term end;
      sum := total
    end;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do b[j,i] := j - i;
  r1 := sum(gi*gi, 1, 10);
  r2 := sum(1/gi, 1, 100);
  r3 := sum(sum(a[gi,gj]*b[gj,gi], 1, 4), 1, 3);
  r4 := sum(1/(gi*(gi+1)), 1, 50);
  outinteger(1, r1); outstring(1, "\n");
  outreal(1, r2); outstring(1, "\n");
  outinteger(1, r3); outstring(1, "\n");
  outreal(1, r4); outstring(1, "\n")
end
```

Program output:

```
--- stderr ---

fault: value of subscript expression not within declared bounds of array
procedure sum, file prog.alg, line 14
procedure sum, file prog.alg, line 14
main program, file prog.alg, line 23
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
## Reasoning

The key design point is the general summation procedure. It must accept the summand as an **expression in the summation index**, so the index variable is passed *call by name* and the summand is re‑evaluated for every value of the index.

To be safe I use two separate global index variables `gi`, `gj` (declared in the main block, hence non‑local to the procedure). The procedure keeps its loop counter in a *local* variable `ctr` (so nested activations never corrupt each other's counter) and mirrors it into the global `gi` before each evaluation of the summand. Every actual summand parameter is then written purely in terms of these global indices, so it is correct whether the implementation treats call‑by‑name textually or as a closure.

For the double sum the summation procedure is called once as the summand of another call, with the two levels using `gi` (outer) and `gj` (inner).

Results: 385, H₁₀₀ ≈ 5.18737751764, ΣΣ (j²−i²) = 34, 50/51 ≈ 0.980392156863.

```algol
begin
  integer gi, gj;
  integer array a[1:3, 1:4];
  integer array b[1:4, 1:3];
  integer i, j, r1, r3;
  real r2, r4;
  real procedure sum(term, lo, hi);
    value lo, hi;
    real term; integer lo, hi;
    begin
      real total; integer ctr;
      total := 0;
      for ctr := lo step 1 until hi do
        begin gi := ctr; total := total + term end;
      sum := total
    end;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do b[j,i] := j - i;
  r1 := sum(gi*gi, 1, 10);
  r2 := sum(1/gi, 1, 100);
  r3 := sum(sum(a[gi,gj]*b[gj,gi], 1, 4), 1, 3);
  r4 := sum(1/(gi*(gi+1)), 1, 50);
  outinteger(1, r1); outstring(1, "\n");
  outreal(1, r2); outstring(1, "\n");
  outinteger(1, r3); outstring(1, "\n");
  outreal(1, r4); outstring(1, "\n")
end
```
````

</details>
