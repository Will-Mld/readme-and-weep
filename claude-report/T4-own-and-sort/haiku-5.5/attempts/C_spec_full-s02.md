# T4 own + sort · Haiku 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** correct · time 27 s · 5,771 output tokens

Condition C: full Revised Report + notes. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 61 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
  integer array a[1:20];
  integer i, dummy;

  integer procedure random(restart);
    value restart; Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      begin state:=1; random:=1 end
    else
      begin
        t:=25173*state+13849;
        state:=t-65536*(t%65536);
        random:=state
      end
  end random;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less:=x<y;

  Boolean procedure byLast(x, y);
    value x, y; integer x, y;
  begin
    integer mx, my;
    mx:=x-100*(x%100);
    my:=y-100*(y%100);
    if mx<my then byLast:=true
    else if mx=my then byLast:=x>y
    else byLast:=false
  end byLast;

  procedure sort(a, n, before);
    value n;
    integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, t;
    for i:=2 step 1 until n do
    begin
      t:=a[i]; j:=i-1;
      L: if j>=1 then
           if before(t, a[j]) then
           begin a[j+1]:=a[j]; j:=j-1; goto L end;
      a[j+1]:=t
    end
  end sort;

  dummy:=random(true);
  for i:=1 step 1 until 20 do a[i]:=random(false);

  sort(a, 20, less);
  for i:=1 step 1 until 20 do
  begin outinteger(1, a[i]); outstring(1, "\n") end;

  sort(a, 20, byLast);
  for i:=1 step 1 until 20 do
  begin outinteger(1, a[i]); outstring(1, "\n") end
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
```algol
begin
  integer array a[1:20];
  integer i, dummy;

  integer procedure random(restart);
    value restart; Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      begin state:=1; random:=1 end
    else
      begin
        t:=25173*state+13849;
        state:=t-65536*(t%65536);
        random:=state
      end
  end random;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less:=x<y;

  Boolean procedure byLast(x, y);
    value x, y; integer x, y;
  begin
    integer mx, my;
    mx:=x-100*(x%100);
    my:=y-100*(y%100);
    if mx<my then byLast:=true
    else if mx=my then byLast:=x>y
    else byLast:=false
  end byLast;

  procedure sort(a, n, before);
    value n;
    integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, t;
    for i:=2 step 1 until n do
    begin
      t:=a[i]; j:=i-1;
      L: if j>=1 then
           if before(t, a[j]) then
           begin a[j+1]:=a[j]; j:=j-1; goto L end;
      a[j+1]:=t
    end
  end sort;

  dummy:=random(true);
  for i:=1 step 1 until 20 do a[i]:=random(false);

  sort(a, 20, less);
  for i:=1 step 1 until 20 do
  begin outinteger(1, a[i]); outstring(1, "\n") end;

  sort(a, 20, byLast);
  for i:=1 step 1 until 20 do
  begin outinteger(1, a[i]); outstring(1, "\n") end
end
```
````

</details>
