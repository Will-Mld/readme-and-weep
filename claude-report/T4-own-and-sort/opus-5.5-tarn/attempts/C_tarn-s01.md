# T4 own + sort · Opus 5.5 · C_tarn · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s01.reasoning.md) · [Program files](C_tarn-s01/)

**Result:** correct · time 14 s · 1,430 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 60 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.tarn](C_tarn-s01/answer.tarn)

```tarn
ova
  kam i, dummy;
  kam gos v[1:20];

  kam mib random(restart); yor restart; hep restart;
  ova
    sul kam state;
    kam t;
    zu restart ba state := 1
    ko ova
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    eki;
    random := state
  eki;

  mib sort(a, n, before); yor n;
    kam gos a; kam n; hep mib before;
  ova
    kam p, q, w;
    tiv p := 1 nep 1 lum n - 1 ra
      tiv q := p + 1 nep 1 lum n ra
        zu before(a[q], a[p]) ba
        ova
          w := a[p];
          a[p] := a[q];
          a[q] := w
        eki
  eki;

  hep mib less(x, y); yor x, y; kam x, y;
    less := x < y;

  hep mib lastdigits(x, y); yor x, y; kam x, y;
  ova
    kam mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    lastdigits := (mx < my) | ((mx = my) & (x > y))
  eki;

  mib print(a, n); yor n;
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
  sort(v, 20, lastdigits);
  print(v, 20)
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
  integer i, dummy;
  integer array v[1:20];

  integer procedure random(restart); value restart; Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then state := 1
    else begin
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    end;
    random := state
  end;

  procedure sort(a, n, before); value n;
    integer array a; integer n; Boolean procedure before;
  begin
    integer p, q, w;
    for p := 1 step 1 until n - 1 do
      for q := p + 1 step 1 until n do
        if before(a[q], a[p]) then
        begin
          w := a[p];
          a[p] := a[q];
          a[q] := w
        end
  end;

  Boolean procedure less(x, y); value x, y; integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y); value x, y; integer x, y;
  begin
    integer mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    lastdigits := (mx < my) | ((mx = my) & (x > y))
  end;

  procedure print(a, n); value n;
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
  sort(v, 20, lastdigits);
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
The state lives in `random` as an own (`sul`) variable. The largest intermediate value, 25173 × 65535 + 13849, is about 1.65 × 10⁹, so it fits in a 32-bit integer. I haven't compiled or run the program. `emitn` writes a space after each number, so each output line ends with a trailing space.

```tarn
ova
  kam i, dummy;
  kam gos v[1:20];

  kam mib random(restart); yor restart; hep restart;
  ova
    sul kam state;
    kam t;
    zu restart ba state := 1
    ko ova
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    eki;
    random := state
  eki;

  mib sort(a, n, before); yor n;
    kam gos a; kam n; hep mib before;
  ova
    kam p, q, w;
    tiv p := 1 nep 1 lum n - 1 ra
      tiv q := p + 1 nep 1 lum n ra
        zu before(a[q], a[p]) ba
        ova
          w := a[p];
          a[p] := a[q];
          a[q] := w
        eki
  eki;

  hep mib less(x, y); yor x, y; kam x, y;
    less := x < y;

  hep mib lastdigits(x, y); yor x, y; kam x, y;
  ova
    kam mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    lastdigits := (mx < my) | ((mx = my) & (x > y))
  eki;

  mib print(a, n); yor n;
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
  sort(v, 20, lastdigits);
  print(v, 20)
eki
```
````

</details>
