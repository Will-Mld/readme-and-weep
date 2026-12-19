begin
  integer p, i, j, k, t, s, q, d, ip, f, det, tr, tot, dr, da, db, dx, dy, dz, du, dv, il, g0, g1;
  integer array xs[0:36];
  integer array A[1:6,1:6], W2[1:6,1:6], Lm[1:6,1:6], C[1:6,1:6];
  integer array bv[1:6], yv[1:6], sv[1:6], ir[1:6];
  integer array X[0:10], Y[0:10], Z[0:10];
  integer array UU[0:10], VV[0:10], PA[0:10], PB[0:10], PR[0:10], W[0:10], R[0:10];

  integer procedure md(x); value x; integer x;
  begin
    integer rr;
    rr:=x-p*(x%p);
    if rr<0 then rr:=rr+p;
    md:=rr
  end;

  integer procedure pw(b,e); value b,e; integer b,e;
  begin
    integer rr,ss,kk;
    rr:=1; ss:=b; kk:=e;
  lp: if kk=0 then goto fin;
    if kk-2*(kk%2)=1 then rr:=md(rr*ss);
    ss:=md(ss*ss);
    kk:=kk%2;
    goto lp;
  fin: pw:=rr
  end;

  integer procedure inv(a); value a; integer a;
  begin
    inv:=pw(a,p-2)
  end;

  procedure pmult;
  begin
    integer ii,jj2;
    for ii:=0 step 1 until 10 do Z[ii]:=0;
    for ii:=0 step 1 until dx do
      for jj2:=0 step 1 until dy do
        Z[ii+jj2]:=md(Z[ii+jj2]+X[ii]*Y[jj2]);
    dz:=dx+dy
  end;

  procedure absorb;
  begin
    integer ii;
    for ii:=0 step 1 until 10 do X[ii]:=Z[ii];
    dx:=dz
  end;

  procedure setone;
  begin
    integer ii;
    for ii:=0 step 1 until 10 do X[ii]:=0;
    X[0]:=1; dx:=0
  end;

  procedure lin(c); value c; integer c;
  begin
    Y[0]:=c; Y[1]:=1; dy:=1;
    pmult; absorb
  end;

  procedure prem;
  begin
    integer d2,k2,q2,il2;
    for k2:=0 step 1 until 10 do W[k2]:=PA[k2];
    il2:=inv(PB[db]);
    for d2:=da step -1 until db do
    begin
      q2:=md(W[d2]*il2);
      for k2:=0 step 1 until db do
        W[d2-db+k2]:=md(W[d2-db+k2]-q2*PB[k2])
    end;
    for k2:=0 step 1 until 10 do
      if k2<db then PR[k2]:=W[k2] else PR[k2]:=0;
    dr:=db-1;
  sc: if dr<0 then goto sf;
    if PR[dr]!=0 then goto sf;
    dr:=dr-1;
    goto sc;
  sf: dr:=dr
  end;

  procedure solve;
  begin
    integer ii,kk,ss;
    for ii:=1 step 1 until 6 do
    begin
      ss:=bv[ii];
      for kk:=1 step 1 until ii-1 do
        ss:=md(ss-Lm[ii,kk]*yv[kk]);
      yv[ii]:=ss
    end;
    for ii:=6 step -1 until 1 do
    begin
      ss:=yv[ii];
      for kk:=ii+1 step 1 until 6 do
        ss:=md(ss-W2[ii,kk]*sv[kk]);
      sv[ii]:=md(ss*inv(W2[ii,ii]))
    end
  end;

  p:=32003;

  (* matrix A: entries x_1..x_36 row by row *)
  xs[0]:=12345;
  for t:=1 step 1 until 36 do
    xs[t]:=md(xs[t-1]*xs[t-1]+7*xs[t-1]+3);
  for i:=1 step 1 until 6 do
    for j:=1 step 1 until 6 do
      A[i,j]:=xs[6*(i-1)+j];

  (* Gaussian elimination without pivoting: A = L*U *)
  for i:=1 step 1 until 6 do
    for j:=1 step 1 until 6 do
    begin
      W2[i,j]:=A[i,j]; Lm[i,j]:=0
    end;
  for k:=1 step 1 until 6 do
  begin
    ip:=inv(W2[k,k]);
    Lm[k,k]:=1;
    for i:=k+1 step 1 until 6 do
    begin
      f:=md(W2[i,k]*ip);
      Lm[i,k]:=f;
      for j:=k step 1 until 6 do
        W2[i,j]:=md(W2[i,j]-f*W2[k,j])
    end
  end;

  (* 1. determinant *)
  det:=1;
  for k:=1 step 1 until 6 do
    det:=md(det*W2[k,k]);
  outinteger(1,det); outstring(1,"\n");

  (* 2. solution of A*x = b *)
  for i:=1 step 1 until 6 do
    bv[i]:=md(3*i*i+7*i+1);
  solve;
  for i:=1 step 1 until 6 do
    outinteger(1,sv[i]);
  outstring(1,"\n");

  (* 3. first row of the inverse of A *)
  for j:=1 step 1 until 6 do
  begin
    for i:=1 step 1 until 6 do
      if i=j then bv[i]:=1 else bv[i]:=0;
    solve;
    ir[j]:=sv[1]
  end;
  for j:=1 step 1 until 6 do
    outinteger(1,ir[j]);
  outstring(1,"\n");

  (* 4. C = A*A: trace and sum of all entries *)
  for i:=1 step 1 until 6 do
    for j:=1 step 1 until 6 do
    begin
      s:=0;
      for k:=1 step 1 until 6 do
        s:=md(s+A[i,k]*A[k,j]);
      C[i,j]:=s
    end;
  tr:=0; tot:=0;
  for i:=1 step 1 until 6 do
  begin
    tr:=md(tr+C[i,i]);
    for j:=1 step 1 until 6 do
      tot:=md(tot+C[i,j])
  end;
  outinteger(1,tr); outinteger(1,tot); outstring(1,"\n");

  (* 5. diagonal of U *)
  for i:=1 step 1 until 6 do
    outinteger(1,W2[i,i]);
  outstring(1,"\n");

  (* polynomials *)
  setone; lin(32000); lin(7); lin(31991); lin(4);
  du:=dx;
  for i:=0 step 1 until 10 do UU[i]:=X[i];

  setone; lin(32000); lin(31991); lin(32001);
  Y[0]:=9; Y[1]:=5; Y[2]:=1; dy:=2;
  pmult; absorb;
  dv:=dx;
  for i:=0 step 1 until 10 do VV[i]:=X[i];

  (* 6. remainder of P on division by U *)
  for i:=0 step 1 until 9 do
    R[i]:=md(29*i*i*i+17*i+5);
  for d:=9 step -1 until 4 do
  begin
    q:=R[d];
    for k:=0 step 1 until 4 do
      R[d-4+k]:=md(R[d-4+k]-q*UU[k])
  end;
  for i:=0 step 1 until 3 do
    outinteger(1,R[i]);
  outstring(1,"\n");

  (* 7. gcd of U and V by the Euclidean algorithm *)
  da:=dv;
  for i:=0 step 1 until 10 do PA[i]:=VV[i];
  db:=du;
  for i:=0 step 1 until 10 do PB[i]:=UU[i];
gl: if db<0 then goto gd;
  prem;
  da:=db;
  for i:=0 step 1 until 10 do PA[i]:=PB[i];
  db:=dr;
  for i:=0 step 1 until 10 do PB[i]:=PR[i];
  goto gl;
gd: il:=inv(PA[da]);
  g0:=md(PA[0]*il);
  g1:=md(PA[1]*il);
  outinteger(1,g0); outinteger(1,g1); outstring(1,"\n");

  (* 8. coefficients of U*V *)
  for i:=0 step 1 until 10 do
  begin
    X[i]:=UU[i]; Y[i]:=VV[i]
  end;
  dx:=du; dy:=dv;
  pmult;
  for i:=0 step 1 until 9 do
    outinteger(1,Z[i]);
  outstring(1,"\n")
end
