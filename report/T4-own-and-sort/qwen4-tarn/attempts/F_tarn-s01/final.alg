begin
integer procedure mod(a, b);
integer a, b; begin mod:= a - b*(a%b) end;
integer procedure random(restart);
Boolean restart;
begin own integer st;
if restart then begin st:=1 end else begin st:=mod(25173*st+13849, 65536) end;
random:=st
end random;
integer procedure sort(a, n, b);
integer array a; integer n; Boolean procedure b;
begin integer i, j, p, v;
for i:=1 step 1 until n-1 do begin
    p:=i;
    for j:=i+1 step 1 until n do if b(a[j],a[p]) then p:=j;
    v:=a[i]; a[i]:=a[p]; a[p]:=v
end
end sort;
Boolean procedure less(x, y); integer x, y; begin less:= x<y end;
Boolean procedure lessmod(x, y); integer x, y; begin lessmod:= (mod(x,100) < mod(y,100)) | (mod(x,100) = mod(y,100) & x>y) end;
integer array A[1:20];
integer k;
random(true);
for k:=1 step 1 until 20 do A[k]:=random(false);
sort(A, 20, less);
for k:=1 step 1 until 20 do outinteger(1, A[k]); outstring(1, "\n");
sort(A, 20, lessmod);
for k:=1 step 1 until 20 do outinteger(1, A[k]); outstring(1, "\n");
end
