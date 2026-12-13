begin integer i, n;
n:=4;
i:=1;
top: if i<=n then begin outinteger(1, i); i:=i+1; goto top end;
outinteger(1, 99); outstring(1, "\n")
end
