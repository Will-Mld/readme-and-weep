# T4 own + sort · Opus 5.5 · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** correct · time 14 s · 1,505 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 67 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova
  kam gos a[1:20];
  kam i, dummy;

  kam mib mod(x, m); yor x, m; kam x, m;
    mod := x - (x % m) * m;

  kam mib random(restart); yor restart; hep restart;
  ova
    sul kam state;
    zu restart ba state := 1
    ko state := mod(25173 * state + 13849, 65536);
    random := state
  eki;

  mib sort(b, n, before); yor n;
    kam gos b; kam n; hep mib before;
  ova
    kam p, j, v;
    tiv p := 2 nep 1 lum n ra
    ova
      v := b[p];
      j := p - 1;
      loop:
      zu j >= 1 ba
      ova
        zu before(v, b[j]) ba
        ova
          b[j+1] := b[j];
          j := j - 1;
          fes loop
        eki
      eki;
      b[j+1] := v
    eki
  eki;

  hep mib less(x, y); yor x, y; kam x, y;
    less := x < y;

  hep mib lessmod(x, y); yor x, y; kam x, y;
  ova
    kam mx, my;
    mx := mod(x, 100);
    my := mod(y, 100);
    lessmod := (mx < my) | ((mx = my) & (x > y))
  eki;

  mib print(b, n); yor n;
    kam gos b; kam n;
  ova
    kam k;
    tiv k := 1 nep 1 lum n ra
    ova
      emitn(1, b[k]);
      emits(1, "\n")
    eki
  eki;

  dummy := random(jiv);
  tiv i := 1 nep 1 lum 20 ra a[i] := random(kuz);
  sort(a, 20, less);
  print(a, 20);
  sort(a, 20, lessmod);
  print(a, 20)
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
  integer array a[1:20];
  integer i, dummy;

  integer procedure mod(x, m); value x, m; integer x, m;
    mod := x - (x % m) * m;

  integer procedure random(restart); value restart; Boolean restart;
  begin
    own integer state;
    if restart then state := 1
    else state := mod(25173 * state + 13849, 65536);
    random := state
  end;

  procedure sort(b, n, before); value n;
    integer array b; integer n; Boolean procedure before;
  begin
    integer p, j, v;
    for p := 2 step 1 until n do
    begin
      v := b[p];
      j := p - 1;
      loop:
      if j >= 1 then
      begin
        if before(v, b[j]) then
        begin
          b[j+1] := b[j];
          j := j - 1;
          goto loop
        end
      end;
      b[j+1] := v
    end
  end;

  Boolean procedure less(x, y); value x, y; integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y); value x, y; integer x, y;
  begin
    integer mx, my;
    mx := mod(x, 100);
    my := mod(y, 100);
    lessmod := (mx < my) | ((mx = my) & (x > y))
  end;

  procedure print(b, n); value n;
    integer array b; integer n;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, b[k]);
      outstring(1, "\n")
    end
  end;

  dummy := random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sort(a, 20, less);
  print(a, 20);
  sort(a, 20, lessmod);
  print(a, 20)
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
  kam gos a[1:20];
  kam i, dummy;

  kam mib mod(x, m); yor x, m; kam x, m;
    mod := x - (x % m) * m;

  kam mib random(restart); yor restart; hep restart;
  ova
    sul kam state;
    zu restart ba state := 1
    ko state := mod(25173 * state + 13849, 65536);
    random := state
  eki;

  mib sort(b, n, before); yor n;
    kam gos b; kam n; hep mib before;
  ova
    kam p, j, v;
    tiv p := 2 nep 1 lum n ra
    ova
      v := b[p];
      j := p - 1;
      loop:
      zu j >= 1 ba
      ova
        zu before(v, b[j]) ba
        ova
          b[j+1] := b[j];
          j := j - 1;
          fes loop
        eki
      eki;
      b[j+1] := v
    eki
  eki;

  hep mib less(x, y); yor x, y; kam x, y;
    less := x < y;

  hep mib lessmod(x, y); yor x, y; kam x, y;
  ova
    kam mx, my;
    mx := mod(x, 100);
    my := mod(y, 100);
    lessmod := (mx < my) | ((mx = my) & (x > y))
  eki;

  mib print(b, n); yor n;
    kam gos b; kam n;
  ova
    kam k;
    tiv k := 1 nep 1 lum n ra
    ova
      emitn(1, b[k]);
      emits(1, "\n")
    eki
  eki;

  dummy := random(jiv);
  tiv i := 1 nep 1 lum 20 ra a[i] := random(kuz);
  sort(a, 20, less);
  print(a, 20);
  sort(a, 20, lessmod);
  print(a, 20)
eki
```
````

</details>
