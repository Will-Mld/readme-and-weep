# T3 N-queens · Haiku 5.5 · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** correct · time 14 s · 2,686 output tokens

Condition A: implementation notes only. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 42 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
begin
  integer n, k, count;
  Boolean array colf[1:10], d1[1:20], d2[1:20];

  procedure place(row, m);
    value row, m;
    integer row, m;
  begin
    integer c;
    if row > m then
      count := count + 1
    else
      for c := 1 step 1 until m do
        if !colf[c] & !d1[row + c] & !d2[row - c + 10] then
        begin
          colf[c] := true;
          d1[row + c] := true;
          d2[row - c + 10] := true;
          place(row + 1, m);
          colf[c] := false;
          d1[row + c] := false;
          d2[row - c + 10] := false
        end
  end;

  for n := 1 step 1 until 10 do
  begin
    for k := 1 step 1 until 10 do
      colf[k] := false;
    for k := 1 step 1 until 20 do
    begin
      d1[k] := false;
      d2[k] := false
    end;
    count := 0;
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
  integer n, k, count;
  Boolean array colf[1:10], d1[1:20], d2[1:20];

  procedure place(row, m);
    value row, m;
    integer row, m;
  begin
    integer c;
    if row > m then
      count := count + 1
    else
      for c := 1 step 1 until m do
        if !colf[c] & !d1[row + c] & !d2[row - c + 10] then
        begin
          colf[c] := true;
          d1[row + c] := true;
          d2[row - c + 10] := true;
          place(row + 1, m);
          colf[c] := false;
          d1[row + c] := false;
          d2[row - c + 10] := false
        end
  end;

  for n := 1 step 1 until 10 do
  begin
    for k := 1 step 1 until 10 do
      colf[k] := false;
    for k := 1 step 1 until 20 do
    begin
      d1[k] := false;
      d2[k] := false
    end;
    count := 0;
    place(1, n);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
```
````

</details>
