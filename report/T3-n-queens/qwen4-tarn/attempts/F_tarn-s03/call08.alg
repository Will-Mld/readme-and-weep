begin integer i, j, cnt, n, k;
array col[1:10];
for n:=1 step 1 until 10 do begin
  cnt:=0; i:=1; j:=1
  try: if j>n then begin i:=i-1; if i<1 then goto done; j:=col[i]+1; end try;
       k:=1
  chk: if k<i then begin if col[k]=j | abs(col[k]-j)=i-k then begin j:=j+1; goto try end; k:=k+1; goto chk end;
       col[i]:=j
       if i=n then begin cnt:=cnt+1; j:=j+1; goto try end
       if i<n then begin i:=i+1; j:=1; goto try end
  done:
  end;
  outinteger(1, n); outinteger(1, cnt); outstring(1, "\n")
end
