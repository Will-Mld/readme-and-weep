# H4 Shortest paths × Haiku 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**Mixed** (C 2/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C `C_spec_full` | full Revised Report + notes | 2/3 |  | wrong output 1 | 62 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [C_spec_full-s03](attempts/C_spec_full-s03.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 154 lines, 5 procedures.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  integer array r[0:90];
  integer array Wt[1:10,1:10];
  integer array D[1:10,1:10];
  integer array dA[1:10];
  integer array dB[1:10];
  integer array hk[1:200];
  integer array hn[1:200];
  integer array vis[1:10];
  integer hs, INF, t, k, u, v, i, j, s, tt, cnt, x, rv, m, tot;

  integer procedure lenA(p,q); value p,q; integer p,q;
    lenA:=Wt[p,q];

  integer procedure lenB(p,q); value p,q; integer p,q;
    lenB:=Wt[p,q]*Wt[p,q]+3*p+q;

  procedure hpush(kk,nn); value kk,nn; integer kk,nn;
  begin
    integer i,p,tk,tn;
    hs:=hs+1; i:=hs; hk[i]:=kk; hn[i]:=nn;
up: if i>1 then
    begin
      p:=i%2;
      if hk[p]>hk[i] then
      begin
        tk:=hk[p]; hk[p]:=hk[i]; hk[i]:=tk;
        tn:=hn[p]; hn[p]:=hn[i]; hn[i]:=tn;
        i:=p;
        goto up
      end
    end
  end hpush;

  procedure hpop(kq,nq); integer kq,nq;
  begin
    integer i,l,c,tk,tn;
    kq:=hk[1]; nq:=hn[1];
    hk[1]:=hk[hs]; hn[1]:=hn[hs]; hs:=hs-1;
    i:=1;
down: l:=2*i;
    if l<=hs then
    begin
      c:=l;
      if l+1<=hs then if hk[l+1]<hk[l] then c:=l+1;
      if hk[c]<hk[i] then
      begin
        tk:=hk[c]; hk[c]:=hk[i]; hk[i]:=tk;
        tn:=hn[c]; hn[c]:=hn[i]; hn[i]:=tn;
        i:=c;
        goto down
      end
    end
  end hpop;

  procedure dijkstra(len,dv); integer procedure len; integer array dv;
  begin
    integer i,v,uu,kk,nw;
    for i:=1 step 1 until 10 do
    begin
      dv[i]:=INF; vis[i]:=0
    end;
    dv[1]:=0;
    hs:=0;
    hpush(0,1);
L2: if hs>0 then
    begin
      hpop(kk,uu);
      if vis[uu]=0 then
      begin
        vis[uu]:=1;
        for v:=1 step 1 until 10 do
          if Wt[uu,v]>0 then
          begin
            nw:=dv[uu]+len(uu,v);
            if nw<dv[v] then
            begin
              dv[v]:=nw;
              hpush(nw,v)
            end
          end
      end;
      goto L2
    end
  end dijkstra;

  INF:=100000000;
  r[0]:=2024;
  for t:=1 step 1 until 90 do
  begin
    x:=75*r[t-1]+74;
    r[t]:=x-65537*(x%65537)
  end;

  for i:=1 step 1 until 10 do
    for j:=1 step 1 until 10 do
      Wt[i,j]:=0;

  k:=0;
  for u:=1 step 1 until 10 do
    for v:=1 step 1 until 10 do
      if u!=v then
      begin
        k:=k+1;
        rv:=r[k];
        m:=rv-5*(rv%5);
        if m<=1 then Wt[u,v]:=rv-17*(rv%17)+1
      end;

  dijkstra(lenA,dA);
  for i:=1 step 1 until 10 do
  begin
    if dA[i]>=INF then outinteger(1,-1) else outinteger(1,dA[i])
  end;
  outstring(1,"\n");

  dijkstra(lenB,dB);
  for i:=1 step 1 until 10 do
  begin
    if dB[i]>=INF then outinteger(1,-1) else outinteger(1,dB[i])
  end;
  outstring(1,"\n");

  for i:=1 step 1 until 10 do
    for j:=1 step 1 until 10 do
      if i=j then D[i,j]:=0
      else if Wt[i,j]>0 then D[i,j]:=lenB(i,j)
      else D[i,j]:=INF;

  for k:=1 step 1 until 10 do
    for i:=1 step 1 until 10 do
      for j:=1 step 1 until 10 do
        if D[i,k]<INF then
          if D[k,j]<INF then
            if D[i,k]+D[k,j]<D[i,j] then D[i,j]:=D[i,k]+D[k,j];

  for s:=1 step 1 until 10 do
  begin
    tot:=0;
    for tt:=1 step 1 until 10 do
      if D[s,tt]<INF then tot:=tot+D[s,tt];
    outinteger(1,tot)
  end;
  outstring(1,"\n");

  cnt:=0;
  for s:=1 step 1 until 10 do
    for tt:=1 step 1 until 10 do
      if s!=tt then
        if D[s,tt]<INF then cnt:=cnt+1;
  outinteger(1,cnt);
  outstring(1,"\n")
end
```

Output:

```
0 10 14 15 25 13 12 19 16 14 
0 105 150 164 293 126 122 215 172 157 
1504 615 957 0 492 811 913 1293 1467 1697 
81
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 159 lines, 5 procedures | none found by the automatic checks |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | wrong output | wrong | 141 lines, 5 procedures | printed 31 numbers, 3 of 31 right; first wrong: #2 is -1, expected 10 | misread-task: 'r % 5 = 0' used as mod (% is quotient): all edges lost, output -1 |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 154 lines, 5 procedures | none found by the automatic checks |  |
