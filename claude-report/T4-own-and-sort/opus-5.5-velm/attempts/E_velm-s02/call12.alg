begin
integer i ;
integer array a [ 1 : 19 ] ;

integer procedure random ( restart ) ; Boolean restart ;
begin
own integer state ;
if restart then state := 1
else begin
integer t ;
t := 25173 * ( state + 13849 ) ;
state := t - ( ( t % 65536 ) * 65536 )
end ;
random := state
end ;

i := random ( true ) ;
outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 20 then for i := 1 , i + 1 while i < 20 do a [ i ] := random ( false ) end ;
begin if 1 < 20 then for i := 1 , i + 1 while i < 20 do
begin
outinteger ( 1 , i ) ; outinteger ( 1 , a [ i ] ) ; outstring ( 1 , "\n" )
end end ;
outinteger ( 1 , 39022 ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 20 then for i := 1 , i + 1 while i < 20 do
begin
outinteger ( 1 , i ) ; outstring ( 1 , "\n" )
end end
end
