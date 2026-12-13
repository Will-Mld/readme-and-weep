begin
integer procedure random(restart); Boolean restart;
  begin own integer state;
    if restart then begin state:=1; random:=1; end else begin state:=(25173*state+13849)%65536; random:=state; end
  end;
end random;

Boolean procedure less(x,y); integer x,y; begin less:=x<y; end;
Boolean procedure modless(x,y); integer x,y; begin modless:=(x%100<y%100)|(x%100=y%100&x>y); end;

procedure sort(a,n,before); integer array a; integer n; Boolean before;
  begin integer i,j,key;
    for i:=2 step 1 until n do begin key:=a[i]; j:=i-1;
      if j>=1 & before(key,a[j]) then begin a[j+1]:=a[j]; j:=j-1; end else a[j+1]:=key;
    end
  end;
end sort;

integer A[1:20]; integer k,junk; Boolean p;
junk:=random(true);
for k:=1 step 1 until 20 do A[k]:=random(false);
sort(A,20,less);
for k:=1 step 1 until 20 do outinteger(1,A[k]);
outstring("\n");
sort(A,20,modless);
for k:=1 step 1 until 20 do outinteger(1,A[k]);
outstring("\n");
end
