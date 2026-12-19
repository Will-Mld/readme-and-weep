begin
integer i, j, n;
real s1, s2, s3, s4;
integer array a[1:3, 1:4], b[1:4, 1:3];
real procedure Summ (k, lo, hi, term); value lo, hi;
integer k, lo, hi; real term;
begin real acc;
acc:=0;
for k:=lo step 1 until hi do acc:=acc+term;
Summ:=acc
end;
for i:=1 step 1 until 3 do for j:=1 step 1 until 4 do a[i,j]:=i+j;
for j:=1 step 1 until 4 do for i:=1 step 1 until 3 do b[j,i]:=j-i;
s1:=Summ(i,1,10,i*i);
s2:=Summ(i,1,100,1/i);
s3:=Summ(i,1,3,Summ(j,1,4,a[i,j]*b[j,i]));
s4:=Summ(n,1,50,1/(n*(n+1)));
outinteger(1,entier(s1+0.5)); outstring(1,"\n");
outreal(1,s2); outstring(1,"\n");
outinteger(1,entier(s3+0.5)); outstring(1,"\n");
outreal(1,s4); outstring(1,"\n")
end
