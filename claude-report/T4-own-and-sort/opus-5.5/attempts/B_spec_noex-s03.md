# T4 own + sort · Opus 5.5 · B_spec_noex · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Reasoning summary](B_spec_noex-s03.reasoning.md) · [Program files](B_spec_noex-s03/)

**Result:** correct · time 13 s · 1,396 output tokens

Condition B: Revised Report without its examples + notes. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 93 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](B_spec_noex-s03/answer.alg)

```algol
begin
  integer array v[1:20];
  integer k;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      state := 1
    else
      begin
        t := 25173 * state + 13849;
        state := t - (t % 65536) * 65536
      end;
    random := state
  end random;

  integer procedure rem(x, m);
    value x, m;
    integer x, m;
  begin
    rem := x - (x % m) * m
  end rem;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end less;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := rem(x, 100);
    q := rem(y, 100);
    modless := p < q | (p = q & x > y)
  end modless;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, key, w;
    for i := 2 step 1 until n do
    begin
      key := a[i];
      j := i - 1;
    shift:
      if j >= 1 then
      begin
        w := a[j];
        if before(key, w) then
        begin
          a[j + 1] := w;
          j := j - 1;
          goto shift
        end
      end;
      a[j + 1] := key
    end
  end sort;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end print;

  k := random(true);
  for k := 1 step 1 until 20 do
    v[k] := random(false);

  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, modless);
  print(v, 20)
end
```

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
The program uses an `own` variable for the generator state and an insertion sort that takes the ordering as a Boolean procedure parameter. I haven't compiled or run it. The largest intermediate value, 25173 × 65535 + 13849, fits in a 32-bit integer.

```algol
begin
  integer array v[1:20];
  integer k;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      state := 1
    else
      begin
        t := 25173 * state + 13849;
        state := t - (t % 65536) * 65536
      end;
    random := state
  end random;

  integer procedure rem(x, m);
    value x, m;
    integer x, m;
  begin
    rem := x - (x % m) * m
  end rem;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end less;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := rem(x, 100);
    q := rem(y, 100);
    modless := p < q | (p = q & x > y)
  end modless;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, key, w;
    for i := 2 step 1 until n do
    begin
      key := a[i];
      j := i - 1;
    shift:
      if j >= 1 then
      begin
        w := a[j];
        if before(key, w) then
        begin
          a[j + 1] := w;
          j := j - 1;
          goto shift
        end
      end;
      a[j + 1] := key
    end
  end sort;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end print;

  k := random(true);
  for k := 1 step 1 until 20 do
    v[k] := random(false);

  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, modless);
  print(v, 20)
end
```
````

</details>
