# T3 N-queens · Haiku 5.5 · C_spec_full · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s03.reasoning.md) · [Program files](C_spec_full-s03/)

**Result:** correct · time 19 s · 4,019 output tokens

Condition C: full Revised Report + notes. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 37 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s03/answer.alg)

```algol
begin
  integer n, count, i;
  Boolean array colused[1:10], d1[2:20], d2[-10:10];

  procedure place(r, n); value r, n; integer r, n;
  begin
    integer c;
    if r > n then count := count + 1
    else
    begin
      for c := 1 step 1 until n do
        if !colused[c] & !d1[r+c] & !d2[r-c] then
        begin
          colused[c] := true;
          d1[r+c] := true;
          d2[r-c] := true;
          place(r+1, n);
          colused[c] := false;
          d1[r+c] := false;
          d2[r-c] := false
        end
    end
  end place;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    for i := 1 step 1 until 10 do colused[i] := false;
    for i := 2 step 1 until 20 do d1[i] := false;
    for i := -10 step 1 until 10 do d2[i] := false;
    place(1, n);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
```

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
```algol
begin
  integer n, count, i;
  Boolean array colused[1:10], d1[2:20], d2[-10:10];

  procedure place(r, n); value r, n; integer r, n;
  begin
    integer c;
    if r > n then count := count + 1
    else
    begin
      for c := 1 step 1 until n do
        if !colused[c] & !d1[r+c] & !d2[r-c] then
        begin
          colused[c] := true;
          d1[r+c] := true;
          d2[r-c] := true;
          place(r+1, n);
          colused[c] := false;
          d1[r+c] := false;
          d2[r-c] := false
        end
    end
  end place;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    for i := 1 step 1 until 10 do colused[i] := false;
    for i := 2 step 1 until 20 do d1[i] := false;
    for i := -10 step 1 until 10 do d2[i] := false;
    place(1, n);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
```
````

</details>
