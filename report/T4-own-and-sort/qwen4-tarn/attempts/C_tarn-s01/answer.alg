begin integer array A[1:20];
integer junk;

integer procedure random(restart); Boolean restart;
    begin own integer st;
    st:=if restart then 1 else (25173*st+13849)%65536;
    random:=st
end;

Boolean procedure Less(x,y); Boolean x,y; Less:=x<y;

Boolean procedure ModLess(x,y); integer x,y;
    ModLess:=(x%100<y%100) | ((x%100==y%100) & (x>y));

procedure Sort(arr,sz,ord); integer array arr; integer sz; procedure ord;
    begin integer i,j,v,t;
    for i:=2 step 1 until sz do begin
        v:=arr[i];
        j:=i;
        for t:=0 while j>1 & ord(v,arr[j-1]) do begin arr[j]:=arr[j-1]; j:=j-1
        end;
        arr[j]:=v
    end
end;

junk:=random(true);

for q:=1 step 1 until 20 do A[q]:=random(false);

Sort(A,20,Less);
for q:=1 step 1 until 20 do begin outinteger(1,A[q]); outstring(1,"\n") end;

Sort(A,20,ModLess);
for q:=1 step 1 until 20 do begin outinteger(1,A[q]); outstring(1,"\n") end

end
