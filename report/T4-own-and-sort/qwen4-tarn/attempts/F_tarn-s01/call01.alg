begin
integer procedure random(restart);
Boolean restart;
own integer st;
if restart then begin st:=1 **end else begin st:=(25173*st+13849)%65536 **end;
random:=st
end random;
integer procedure sort(a, n, b);
array a; integer n; Boolean b;
integer i, j, v;
for i:=2 step 1 until n do begin v:=a[i]; j:=i-1;
    for j:=i-1 while j>=1 & b(a[j],v) do begin a[j+1]:=a[j]; j:=j-1 **end;
    a[j+1]:=v
**end
end sort;
integer procedure less(x, y); integer x, y; less:= x<y **end less;
integer procedure lessmod(x, y); integer x, y; lessmod:= (x%100 < y%100) | (x%100==y%100 & x>y) **end lessmod;
integer array A[1:20];
integer k;
random(qxtrue);
for k:=1 step 1 until 20 do A[k]:=random(qxfalse);
sort(A, 20, less);
for k:=1 step 1 until 20 do outinteger(1, A[k]); outstring(1, "\n");
sort(A, 20, lessmod);
for k:=1 step 1 until 20 do outinteger(1, A[k]); outstring(1, "\n");
end
