begin
  integer array ed, wt, fw [1:10, 1:10];
  integer array dsA, dsB, dsC, fin [1:10];
  integer array hk, hn [1:200];
  integer hs, topk, topn, INF, r, x, u, v, m5, i, j, k, s, t, total, npairs;

  integer procedure lenA(p, q);
    value p, q; integer p, q;
    lenA := wt[p, q];

  integer procedure lenB(p, q);
    value p, q; integer p, q;
    lenB := wt[p, q] * wt[p, q] + 3 * p + q;

  procedure hpush(kk, nn);
    value kk, nn; integer kk, nn;
  begin
    integer i, p, tk, tn;
    hs := hs + 1;
    i := hs;
    hk[i] := kk; hn[i] := nn;
up: if i > 1 then
    begin
      p := i % 2;
      if hk[p] > hk[i] then
      begin
        tk := hk[p]; hk[p] := hk[i]; hk[i] := tk;
        tn := hn[p]; hn[p] := hn[i]; hn[i] := tn;
        i := p;
        goto up
      end
    end
  end;

  procedure hpop;
  begin
    integer i, c, tk, tn;
    topk := hk[1]; topn := hn[1];
    hk[1] := hk[hs]; hn[1] := hn[hs];
    hs := hs - 1;
    i := 1;
down: c := 2 * i;
    if c <= hs then
    begin
      if c + 1 <= hs then
        if hk[c + 1] < hk[c] then c := c + 1;
      if hk[c] < hk[i] then
      begin
        tk := hk[c]; hk[c] := hk[i]; hk[i] := tk;
        tn := hn[c]; hn[c] := hn[i]; hn[i] := tn;
        i := c;
        goto down
      end
    end
  end;

  procedure dijk(L, dist);
    integer procedure L;
    integer array dist;
  begin
    integer i, cd, cu, nv, nd;
    for i := 1 step 1 until 10 do
    begin
      dist[i] := INF;
      fin[i] := 0
    end;
    dist[1] := 0;
    hs := 0;
    hpush(0, 1);
again: if hs > 0 then
    begin
      hpop;
      cd := topk; cu := topn;
      if fin[cu] = 0 then
      begin
        fin[cu] := 1;
        for nv := 1 step 1 until 10 do
          if ed[cu, nv] = 1 then
          begin
            nd := cd + L(cu, nv);
            if nd < dist[nv] then
            begin
              dist[nv] := nd;
              hpush(nd, nv)
            end
          end
      end;
      goto again
    end
  end;

  INF := 1000000000;
  for u := 1 step 1 until 10 do
    for v := 1 step 1 until 10 do
    begin
      ed[u, v] := 0;
      wt[u, v] := 0
    end;

  r := 2024;
  for u := 1 step 1 until 10 do
    for v := 1 step 1 until 10 do
      if u != v then
      begin
        x := 75 * r + 74;
        r := x - (x % 65537) * 65537;
        m5 := r - (r % 5) * 5;
        if m5 <= 1 then
        begin
          ed[u, v] := 1;
          wt[u, v] := r - (r % 17) * 17 + 1
        end
      end;

  dijk(lenA, dsA);
  dijk(lenB, dsB);
  for i := 1 step 1 until 10 do
    if dsA[i] = INF then dsA[i] := -1;
  for i := 1 step 1 until 10 do
    if dsB[i] = INF then dsB[i] := -1;

  for i := 1 step 1 until 10 do outinteger(1, dsA[i]);
  outstring(1, "\n");
  for i := 1 step 1 until 10 do outinteger(1, dsB[i]);
  outstring(1, "\n");

  for i := 1 step 1 until 10 do
    for j := 1 step 1 until 10 do
      if i = j then fw[i, j] := 0
      else if ed[i, j] = 1 then fw[i, j] := lenB(i, j)
      else fw[i, j] := INF;

  for k := 1 step 1 until 10 do
    for i := 1 step 1 until 10 do
      for j := 1 step 1 until 10 do
        if fw[i, k] < INF then
          if fw[k, j] < INF then
            if fw[i, k] + fw[k, j] < fw[i, j] then
              fw[i, j] := fw[i, k] + fw[k, j];

  for s := 1 step 1 until 10 do
  begin
    total := 0;
    for t := 1 step 1 until 10 do
      if fw[s, t] < INF then total := total + fw[s, t];
    dsC[s] := total
  end;
  for s := 1 step 1 until 10 do outinteger(1, dsC[s]);
  outstring(1, "\n");

  npairs := 0;
  for s := 1 step 1 until 10 do
    for t := 1 step 1 until 10 do
      if s != t then
        if fw[s, t] < INF then npairs := npairs + 1;
  outinteger(1, npairs);
  outstring(1, "\n")
end
