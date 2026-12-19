begin
integer array v [ 1 : 20 ] ;
integer i , dummy ;

integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin
own integer state ;
integer t ;
if restart then
state := 1
else
begin
t := ( 25173 * state ) + 13849 ;
state := t - ( ( t % 65536 ) * 65536 )
end ;
random := state
end ;

procedure sort ( a , n , before ) ; value n ; integer array a ; integer n ; Boolean procedure before ;
begin
integer i , j , w ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin if 1 < ( ( n + 1 ) - i ) then for j := 1 , j + 1 while j < ( ( n + 1 ) - i ) do
if before ( a [ j + 1 ] , a [ j ] ) then
begin
w := a [ j ] ;
a [ j ] := a [ j + 1 ] ;
a [ j + 1 ] := w
end end end
end ;

Boolean procedure less ( x , y ) ; value x , y ; integer x , y ;
less := x < y ;

Boolean procedure bymod ( x , y ) ; value x , y ; integer x , y ;
begin
integer p , q ;
p := x - ( ( x % 100 ) * 100 ) ;
q := y - ( ( y % 100 ) * 100 ) ;
bymod := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

procedure print ;
begin
integer k ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do
begin
outinteger ( 1 , v [ k ] ) ;
outstring ( 1 , "\n" )
end end
end ;

dummy := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do v [ i ] := random ( false ) end ;
sort ( v , 20 , less ) ;
print ;
sort ( v , 20 , bymod ) ;
print
end
