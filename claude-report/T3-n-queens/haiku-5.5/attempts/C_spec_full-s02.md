# T3 N-queens · Haiku 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** correct · time 17 s · 3,561 output tokens

Condition C: full Revised Report + notes. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 33 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
  integer n, c, cnt;
  boolean array cols[1:10], dA[2:20], dB[-9:9];

  procedure place(r, m); value r, m; integer r, m;
  begin
    integer k;
    if r > m then cnt := cnt + 1
    else
    begin
      for k := 1 step 1 until m do
        if !cols[k] & !dA[r+k] & !dB[r-k] then
        begin
          cols[k] := true; dA[r+k] := true; dB[r-k] := true;
          place(r+1, m);
          cols[k] := false; dA[r+k] := false; dB[r-k] := false
        end
    end
  end place;

  for n := 1 step 1 until 10 do
  begin
    cnt := 0;
    for c := 1 step 1 until 10 do cols[c] := false;
    for c := 2 step 1 until 20 do dA[c] := false;
    for c := -9 step 1 until 9 do dB[c] := false;
    place(1, n);
    outinteger(1, n);
    outinteger(1, cnt);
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
  integer n, c, cnt;
  boolean array cols[1:10], dA[2:20], dB[-9:9];

  procedure place(r, m); value r, m; integer r, m;
  begin
    integer k;
    if r > m then cnt := cnt + 1
    else
    begin
      for k := 1 step 1 until m do
        if !cols[k] & !dA[r+k] & !dB[r-k] then
        begin
          cols[k] := true; dA[r+k] := true; dB[r-k] := true;
          place(r+1, m);
          cols[k] := false; dA[r+k] := false; dB[r-k] := false
        end
    end
  end place;

  for n := 1 step 1 until 10 do
  begin
    cnt := 0;
    for c := 1 step 1 until 10 do cols[c] := false;
    for c := 2 step 1 until 20 do dA[c] := false;
    for c := -9 step 1 until 9 do dB[c] := false;
    place(1, n);
    outinteger(1, n);
    outinteger(1, cnt);
    outstring(1, "\n")
  end
end
```
````

</details>
