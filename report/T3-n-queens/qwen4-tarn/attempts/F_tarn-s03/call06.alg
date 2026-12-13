begin integer i, j, cnt, n, k;
array col[1:10];
n:=3;
cnt:=0; i:=1; j:=1;
try: if j>n then begin i:=i-1; if i<1 then goto done; j:=col[i]+1; end try;
     k:=1;
chk: if k>=i then goto placed;
     if col[k]=j | abs(col[k]-j)=i-k then begin j:=j+1; goto try end;
     k:=k+1; goto chk;
placed: if i=n then begin cnt:=cnt+1; outinteger(1,j); j:=j+1; goto try end;
        i:=i+1; j:=1; goto try;
done:
outinteger(1, n); outinteger(1, cnt); outstring(1, "\n")
end
