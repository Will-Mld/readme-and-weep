begin
integer array a[1:3,1:4]; integer array b[1:4,1:3]; integer ii;
real procedure Sum(lo,hi,F); integer lo,hi; real procedure F;
    begin real s; integer k; s:=0;
    for k:=lo step 1 until hi do s:=s+F(k);
    Sum:=s end Sum;
real procedure fa(k); integer k; fa:=k*k;
real procedure fb(j); integer j; fb:=a[ii,j]*b[j,ii];
real procedure f3(i); integer i; begin ii:=i; f3:=Sum(1,4,fb) end f3;
real procedure f2(k); integer k; f2:=1.0/k;
real procedure f4(n); integer n; f4:=1.0/(n*(n+1));
integer i,j;
for i:=1 step 1 until 3 do for j:=1 step 1 until 4 do begin a[i,j]:=i+j; b[j,i]:=j-i end;
outreal(1,Sum(1,10,fa)); outstring(1,"\n");
outreal(1,Sum(1,100,f2)); outstring(1,"\n");
outreal(1,Sum(1,3,f3)); outstring(1,"\n");
outreal(1,Sum(1,50,f4)); outstring(1,"\n")
end
