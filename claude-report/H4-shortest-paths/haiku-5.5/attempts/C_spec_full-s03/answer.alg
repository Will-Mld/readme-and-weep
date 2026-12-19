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
