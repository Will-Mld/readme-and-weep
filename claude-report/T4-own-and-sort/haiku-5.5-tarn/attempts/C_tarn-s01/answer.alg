begin
integer array a[1:20]; integer k, r;
integer procedure random(restart); value restart; Boolean restart;
begin own integer state; integer t;
if restart then begin state:=1; random:=1 end
else begin t:=25173*state+13849; state:=t-(t%65536)*65536; random:=state end
end;
procedure sort(a, n, before); value n; integer array a; integer n; Boolean procedure before;
begin integer p, q, v;
p:=2;
outer: if p>n then goto done;
v:=a[p]; q:=p-1;
inner: if q<1 then goto place;
if before(v,a[q]) then begin a[q+1]:=a[q]; q:=q-1; goto inner end;
place: a[q+1]:=v;
p:=p+1; goto outer;
done:
end;
Boolean procedure less(x,y); value x,y; integer x,y;
less:=x<y;
Boolean procedure before2(x,y); value x,y; integer x,y;
begin integer mx, my;
mx:=x-(x%100)*100; my:=y-(y%100)*100;
before2:=(mx<my)|((mx=my)&(x>y))
end;
r:=random(true);
for k:=1 step 1 until 20 do a[k]:=random(false);
sort(a,20,less);
for k:=1 step 1 until 20 do begin outinteger(1,a[k]); outstring(1,"\n") end;
sort(a,20,before2);
for k:=1 step 1 until 20 do begin outinteger(1,a[k]); outstring(1,"\n") end
end
