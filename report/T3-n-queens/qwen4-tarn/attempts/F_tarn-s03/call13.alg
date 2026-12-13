begin integer i, j, n;
array col[1:4];
n:=4; i:=1; j:=1;
top: if j>n then goto back;
     j:=j
back: outinteger(1, i); i:=i-1
end
