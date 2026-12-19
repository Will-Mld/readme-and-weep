# T4 own + sort · Sonnet 5.5 · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** correct · time 14 s · 1,783 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 84 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova
  kam gos data[1:20];
  kam i, dummy;

  kam mib random(restart);
    yor restart;
    hep restart;
  ova
    sul kam state;
    kam t;
    zu restart ba
      state := 1
    ko
    ova
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    eki;
    random := state
  eki;

  mib sort(a, n, before);
    yor n;
    kam gos a;
    kam n;
    hep mib before;
  ova
    kam p, j, v;
    tiv p := 2 nep 1 lum n ra
    ova
      v := a[p];
      j := p - 1;
    again:
      zu j >= 1 ba
      ova
        zu before(v, a[j]) ba
        ova
          a[j+1] := a[j];
          j := j - 1;
          fes again
        eki
      eki;
      a[j+1] := v
    eki
  eki;

  hep mib ascending(x, y);
    yor x, y;
    kam x, y;
  ascending := x < y;

  hep mib bylastdigits(x, y);
    yor x, y;
    kam x, y;
  ova
    kam mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    bylastdigits := mx < my | mx = my & x > y
  eki;

  mib print(a, n);
    yor n;
    kam gos a;
    kam n;
  ova
    kam k;
    tiv k := 1 nep 1 lum n ra
    ova
      emitn(1, a[k]);
      emits(1, "\n")
    eki
  eki;

  dummy := random(jiv);
  tiv i := 1 nep 1 lum 20 ra
    data[i] := random(kuz);

  sort(data, 20, ascending);
  print(data, 20);

  sort(data, 20, bylastdigits);
  print(data, 20)
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
  integer array data[1:20];
  integer i, dummy;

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
  end;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer p, j, v;
    for p := 2 step 1 until n do
    begin
      v := a[p];
      j := p - 1;
    again:
      if j >= 1 then
      begin
        if before(v, a[j]) then
        begin
          a[j+1] := a[j];
          j := j - 1;
          goto again
        end
      end;
      a[j+1] := v
    end
  end;

  Boolean procedure ascending(x, y);
    value x, y;
    integer x, y;
  ascending := x < y;

  Boolean procedure bylastdigits(x, y);
    value x, y;
    integer x, y;
  begin
    integer mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    bylastdigits := mx < my | mx = my & x > y
  end;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, a[k]);
      outstring(1, "\n")
    end
  end;

  dummy := random(true);
  for i := 1 step 1 until 20 do
    data[i] := random(false);

  sort(data, 20, ascending);
  print(data, 20);

  sort(data, 20, bylastdigits);
  print(data, 20)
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
This program has not been compiled or run, since I have no tools here to do that.

```tarn
ova
  kam gos data[1:20];
  kam i, dummy;

  kam mib random(restart);
    yor restart;
    hep restart;
  ova
    sul kam state;
    kam t;
    zu restart ba
      state := 1
    ko
    ova
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    eki;
    random := state
  eki;

  mib sort(a, n, before);
    yor n;
    kam gos a;
    kam n;
    hep mib before;
  ova
    kam p, j, v;
    tiv p := 2 nep 1 lum n ra
    ova
      v := a[p];
      j := p - 1;
    again:
      zu j >= 1 ba
      ova
        zu before(v, a[j]) ba
        ova
          a[j+1] := a[j];
          j := j - 1;
          fes again
        eki
      eki;
      a[j+1] := v
    eki
  eki;

  hep mib ascending(x, y);
    yor x, y;
    kam x, y;
  ascending := x < y;

  hep mib bylastdigits(x, y);
    yor x, y;
    kam x, y;
  ova
    kam mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    bylastdigits := mx < my | mx = my & x > y
  eki;

  mib print(a, n);
    yor n;
    kam gos a;
    kam n;
  ova
    kam k;
    tiv k := 1 nep 1 lum n ra
    ova
      emitn(1, a[k]);
      emits(1, "\n")
    eki
  eki;

  dummy := random(jiv);
  tiv i := 1 nep 1 lum 20 ra
    data[i] := random(kuz);

  sort(data, 20, ascending);
  print(data, 20);

  sort(data, 20, bylastdigits);
  print(data, 20)
eki
```
````

</details>
