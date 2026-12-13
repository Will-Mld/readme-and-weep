begin integer i, j, cnt, n, k, steps;
array col[1:10];
n:=4;
cnt:=0; i:=1; j:=1; steps:=0;
try: outstring(1, "T"); outinteger(1, i); outinteger(1, j); steps:=steps+1; steps>100 then goto done;
     if j>n then begin i:=i-1; if i<1 then goto done; j:=col[i]+1; outinteger(1, i); outinteger(1, j); steps:=steps+1; steps>100 then goto done; end try;
     k:=1;
chk: outstring(1, "c"); outinteger(1, k); outinteger(1, col[k]); outinteger(1, j); steps:=steps+1; steps>100 then goto done;
     if k>=i then goto placed;
     if col[k]=j | abs(col[k]-j)=i-k then begin j:=j+1; goto try end;
     k:=k+1; goto chk;
placed: outstring(1, "P"); outinteger(1, i); outinteger(1, j); col[i]:=j; steps:=steps+1; steps>100 then goto done;
        if i=n then begin cnt:=cnt+1; j:=j+1; goto try end;
        i:=i+1; j:=1; goto try;
done: outinteger(1, cnt); outstring(1, "\n")
end
