# H4 Shortest paths · Haiku 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** wrong output · time 62 s · 14,834 output tokens

Condition C: full Revised Report + notes. Batch `hard-haiku`.

## Answer: wrong output

**Quick review.** *What it is:* 141 lines, 5 procedures. *Main pitfalls:* printed 31 numbers, 3 of 31 right; first wrong: #2 is -1, expected 10.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
  integer r, x, t, u, v, i, j, k, s, sm, cnt, INF, hn;
  integer array HK[1:300], HV[1:300];
  integer array Dd[1:10], DA[1:10], DB[1:10];
  integer array W[1:10,1:10], FW[1:10,1:10];
  Boolean array Ed[1:10,1:10];

  integer procedure LA(u, v); value u, v; integer u, v;
    LA := W[u, v];

  integer procedure LB(u, v); value u, v; integer u, v;
    LB := W[u, v] * W[u, v] + 3 * u + v;

  procedure hpush(k, v); value k, v; integer k, v;
  begin
    integer i, p, tk, tv;
    hn := hn + 1;
    i := hn;
    HK[i] := k;
    HV[i] := v;
L3: if i = 1 then goto L4;
    p := i % 2;
    if HK[p] <= HK[i] then goto L4;
    tk := HK[p]; HK[p] := HK[i]; HK[i] := tk;
    tv := HV[p]; HV[p] := HV[i]; HV[i] := tv;
    i := p;
    goto L3;
L4: end hpush;

  procedure hpop;
  begin
    integer i, c, tk, tv;
    HK[1] := HK[hn];
    HV[1] := HV[hn];
    hn := hn - 1;
    i := 1;
L5: c := 2 * i;
    if c > hn then goto L6;
    if c < hn then if HK[c+1] < HK[c] then c := c + 1;
    if HK[i] <= HK[c] then goto L6;
    tk := HK[i]; HK[i] := HK[c]; HK[c] := tk;
    tv := HV[i]; HV[i] := HV[c]; HV[c] := tv;
    i := c;
    goto L5;
L6: end hpop;

  procedure Dijk(lf); integer procedure lf;
  begin
    integer i, u, v, nd, cur;
    Boolean array Dn[1:10];
    for i := 1 step 1 until 10 do
    begin
      Dd[i] := INF;
      Dn[i] := false
    end;
    Dd[1] := 0;
    hn := 0;
    hpush(0, 1);
L1: if hn = 0 then goto L2;
    u := HV[1];
    hpop;
    if Dn[u] then goto L1;
    Dn[u] := true;
    cur := Dd[u];
    for v := 1 step 1 until 10 do
      if Ed[u, v] then
      begin
        nd := cur + lf(u, v);
        if nd < Dd[v] then
        begin
          Dd[v] := nd;
          hpush(nd, v)
        end
      end;
    goto L1;
L2: end Dijk;

  INF := 100000000;
  for i := 1 step 1 until 10 do
    for j := 1 step 1 until 10 do
      Ed[i, j] := false;

  r := 2024;
  for u := 1 step 1 until 10 do
    for v := 1 step 1 until 10 do
      if u != v then
      begin
        x := 75 * r + 74;
        r := x - (x % 65537) * 65537;
        Ed[u, v] := (r % 5 = 0) | (r % 5 = 1);
        W[u, v] := r % 17 + 1
      end;

  Dijk(LA);
  for i := 1 step 1 until 10 do
  begin
    DA[i] := Dd[i];
    if Dd[i] >= INF then DA[i] := -1
  end;
  for i := 1 step 1 until 10 do outinteger(1, DA[i]);
  outstring(1, "\n");

  Dijk(LB);
  for i := 1 step 1 until 10 do
  begin
    DB[i] := Dd[i];
    if Dd[i] >= INF then DB[i] := -1
  end;
  for i := 1 step 1 until 10 do outinteger(1, DB[i]);
  outstring(1, "\n");

  for i := 1 step 1 until 10 do
    for j := 1 step 1 until 10 do
      if i = j then FW[i, j] := 0
      else if Ed[i, j] then FW[i, j] := LB(i, j)
      else FW[i, j] := INF;

  for k := 1 step 1 until 10 do
    for i := 1 step 1 until 10 do
      for j := 1 step 1 until 10 do
        if FW[i, k] + FW[k, j] < FW[i, j] then
          FW[i, j] := FW[i, k] + FW[k, j];

  for s := 1 step 1 until 10 do
  begin
    sm := 0;
    for t := 1 step 1 until 10 do
      if FW[s, t] < INF then sm := sm + FW[s, t];
    outinteger(1, sm)
  end;
  outstring(1, "\n");

  cnt := 0;
  for s := 1 step 1 until 10 do
    for t := 1 step 1 until 10 do
      if s != t then
        if FW[s, t] < INF then cnt := cnt + 1;
  outinteger(1, cnt);
  outstring(1, "\n")
end
```

Program output:

```
0 -1 -1 -1 -1 -1 -1 -1 -1 -1 
0 -1 -1 -1 -1 -1 -1 -1 -1 -1 
0 0 0 0 0 0 0 0 0 0 
0
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer r, x, t, u, v, i, j, k, s, sm, cnt, INF, hn;
  integer array HK[1:300], HV[1:300];
  integer array Dd[1:10], DA[1:10], DB[1:10];
  integer array W[1:10,1:10], FW[1:10,1:10];
  Boolean array Ed[1:10,1:10];

  integer procedure LA(u, v); value u, v; integer u, v;
    LA := W[u, v];

  integer procedure LB(u, v); value u, v; integer u, v;
    LB := W[u, v] * W[u, v] + 3 * u + v;

  procedure hpush(k, v); value k, v; integer k, v;
  begin
    integer i, p, tk, tv;
    hn := hn + 1;
    i := hn;
    HK[i] := k;
    HV[i] := v;
L3: if i = 1 then goto L4;
    p := i % 2;
    if HK[p] <= HK[i] then goto L4;
    tk := HK[p]; HK[p] := HK[i]; HK[i] := tk;
    tv := HV[p]; HV[p] := HV[i]; HV[i] := tv;
    i := p;
    goto L3;
L4: end hpush;

  procedure hpop;
  begin
    integer i, c, tk, tv;
    HK[1] := HK[hn];
    HV[1] := HV[hn];
    hn := hn - 1;
    i := 1;
L5: c := 2 * i;
    if c > hn then goto L6;
    if c < hn then if HK[c+1] < HK[c] then c := c + 1;
    if HK[i] <= HK[c] then goto L6;
    tk := HK[i]; HK[i] := HK[c]; HK[c] := tk;
    tv := HV[i]; HV[i] := HV[c]; HV[c] := tv;
    i := c;
    goto L5;
L6: end hpop;

  procedure Dijk(lf); integer procedure lf;
  begin
    integer i, u, v, nd, cur;
    Boolean array Dn[1:10];
    for i := 1 step 1 until 10 do
    begin
      Dd[i] := INF;
      Dn[i] := false
    end;
    Dd[1] := 0;
    hn := 0;
    hpush(0, 1);
L1: if hn = 0 then goto L2;
    u := HV[1];
    hpop;
    if Dn[u] then goto L1;
    Dn[u] := true;
    cur := Dd[u];
    for v := 1 step 1 until 10 do
      if Ed[u, v] then
      begin
        nd := cur + lf(u, v);
        if nd < Dd[v] then
        begin
          Dd[v] := nd;
          hpush(nd, v)
        end
      end;
    goto L1;
L2: end Dijk;

  INF := 100000000;
  for i := 1 step 1 until 10 do
    for j := 1 step 1 until 10 do
      Ed[i, j] := false;

  r := 2024;
  for u := 1 step 1 until 10 do
    for v := 1 step 1 until 10 do
      if u != v then
      begin
        x := 75 * r + 74;
        r := x - (x % 65537) * 65537;
        Ed[u, v] := (r % 5 = 0) | (r % 5 = 1);
        W[u, v] := r % 17 + 1
      end;

  Dijk(LA);
  for i := 1 step 1 until 10 do
  begin
    DA[i] := Dd[i];
    if Dd[i] >= INF then DA[i] := -1
  end;
  for i := 1 step 1 until 10 do outinteger(1, DA[i]);
  outstring(1, "\n");

  Dijk(LB);
  for i := 1 step 1 until 10 do
  begin
    DB[i] := Dd[i];
    if Dd[i] >= INF then DB[i] := -1
  end;
  for i := 1 step 1 until 10 do outinteger(1, DB[i]);
  outstring(1, "\n");

  for i := 1 step 1 until 10 do
    for j := 1 step 1 until 10 do
      if i = j then FW[i, j] := 0
      else if Ed[i, j] then FW[i, j] := LB(i, j)
      else FW[i, j] := INF;

  for k := 1 step 1 until 10 do
    for i := 1 step 1 until 10 do
      for j := 1 step 1 until 10 do
        if FW[i, k] + FW[k, j] < FW[i, j] then
          FW[i, j] := FW[i, k] + FW[k, j];

  for s := 1 step 1 until 10 do
  begin
    sm := 0;
    for t := 1 step 1 until 10 do
      if FW[s, t] < INF then sm := sm + FW[s, t];
    outinteger(1, sm)
  end;
  outstring(1, "\n");

  cnt := 0;
  for s := 1 step 1 until 10 do
    for t := 1 step 1 until 10 do
      if s != t then
        if FW[s, t] < INF then cnt := cnt + 1;
  outinteger(1, cnt);
  outstring(1, "\n")
end
```
````

</details>
