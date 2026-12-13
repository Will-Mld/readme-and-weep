begin
integer procedure foo(r);
value r;
Boolean r;
own integer state;
begin
if r then state := 1;
else begin
state := (25173*state+13849) - ((25173*state+13849) ÷ 65536)*65536;
end;
foo := state;
end
end
