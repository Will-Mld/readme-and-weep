# T4 own + sort · Opus 5.5 · C_tarn · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s02.reasoning.md) · [Program files](C_tarn-s02/)

**Result:** correct · time 15 s · 1,544 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 75 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.tarn](C_tarn-s02/answer.tarn)

```tarn
ova
  kam gos v[1:20];
  kam i, dummy;

  kam mib random(restart);
    yor restart; hep restart;
  ova
    sul kam state;
    kam w;
    zu restart ba state := 1
    ko ova
      w := 25173 * state + 13849;
      state := w - (w % 65536) * 65536
    eki;
    random := state
  eki;

  mib sort(a, n, before);
    yor n;
    kam gos a; kam n; hep mib before;
  ova
    kam p, q, t;
    tiv p := 2 nep 1 lum n ra
    ova
      t := a[p];
      q := p - 1;
      shift:
      zu q >= 1 ba
      ova
        zu before(t, a[q]) ba
        ova
          a[q+1] := a[q];
          q := q - 1;
          fes shift
        eki
      eki;
      a[q+1] := t
    eki
  eki;

  hep mib less(x, y);
    yor x, y; kam x, y;
  ova
    less := x < y
  eki;

  hep mib lessmod(x, y);
    yor x, y; kam x, y;
  ova
    kam rx, ry;
    rx := x - (x % 100) * 100;
    ry := y - (y % 100) * 100;
    lessmod := (rx < ry) | ((rx = ry) & (x > y))
  eki;

  mib print(a, n);
    yor n;
    kam gos a; kam n;
  ova
    kam k;
    tiv k := 1 nep 1 lum n ra
    ova
      emitn(1, a[k]);
      emits(1, "\n")
    eki
  eki;

  dummy := random(jiv);
  tiv i := 1 nep 1 lum 20 ra v[i] := random(kuz);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, lessmod);
  print(v, 20)
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
  integer array v[1:20];
  integer i, dummy;

  integer procedure random(restart);
    value restart; Boolean restart;
  begin
    own integer state;
    integer w;
    if restart then state := 1
    else begin
      w := 25173 * state + 13849;
      state := w - (w % 65536) * 65536
    end;
    random := state
  end;

  procedure sort(a, n, before);
    value n;
    integer array a; integer n; Boolean procedure before;
  begin
    integer p, q, t;
    for p := 2 step 1 until n do
    begin
      t := a[p];
      q := p - 1;
      shift:
      if q >= 1 then
      begin
        if before(t, a[q]) then
        begin
          a[q+1] := a[q];
          q := q - 1;
          goto shift
        end
      end;
      a[q+1] := t
    end
  end;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
  begin
    less := x < y
  end;

  Boolean procedure lessmod(x, y);
    value x, y; integer x, y;
  begin
    integer rx, ry;
    rx := x - (x % 100) * 100;
    ry := y - (y % 100) * 100;
    lessmod := (rx < ry) | ((rx = ry) & (x > y))
  end;

  procedure print(a, n);
    value n;
    integer array a; integer n;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, a[k]);
      outstring(1, "\n")
    end
  end;

  dummy := random(true);
  for i := 1 step 1 until 20 do v[i] := random(false);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, lessmod);
  print(v, 20)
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
  kam gos v[1:20];
  kam i, dummy;

  kam mib random(restart);
    yor restart; hep restart;
  ova
    sul kam state;
    kam w;
    zu restart ba state := 1
    ko ova
      w := 25173 * state + 13849;
      state := w - (w % 65536) * 65536
    eki;
    random := state
  eki;

  mib sort(a, n, before);
    yor n;
    kam gos a; kam n; hep mib before;
  ova
    kam p, q, t;
    tiv p := 2 nep 1 lum n ra
    ova
      t := a[p];
      q := p - 1;
      shift:
      zu q >= 1 ba
      ova
        zu before(t, a[q]) ba
        ova
          a[q+1] := a[q];
          q := q - 1;
          fes shift
        eki
      eki;
      a[q+1] := t
    eki
  eki;

  hep mib less(x, y);
    yor x, y; kam x, y;
  ova
    less := x < y
  eki;

  hep mib lessmod(x, y);
    yor x, y; kam x, y;
  ova
    kam rx, ry;
    rx := x - (x % 100) * 100;
    ry := y - (y % 100) * 100;
    lessmod := (rx < ry) | ((rx = ry) & (x > y))
  eki;

  mib print(a, n);
    yor n;
    kam gos a; kam n;
  ova
    kam k;
    tiv k := 1 nep 1 lum n ra
    ova
      emitn(1, a[k]);
      emits(1, "\n")
    eki
  eki;

  dummy := random(jiv);
  tiv i := 1 nep 1 lum 20 ra v[i] := random(kuz);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, lessmod);
  print(v, 20)
eki
```
````

</details>
