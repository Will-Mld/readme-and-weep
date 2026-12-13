begin
integer procedure foo(r);
value r;
Boolean r;
begin
own integer state;
if r then state := 1; else state := (25173*state+13849) % 65536;
foo := state;
end
end
