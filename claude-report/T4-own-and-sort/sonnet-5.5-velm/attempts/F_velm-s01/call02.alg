begin
integer i , dummy ;
integer array a [ 1 : 20 ] ;

integer procedure random ( restart ) ; value restart ;
Boolean restart ;
begin
own integer state ;
if restart then state := 1
else begin
integer t ;
t := ( 25173 * state ) + 13849 ;
state := t - ( ( t % 65536 ) * 65536 )
end ;
random := state
end ;

Boolean procedure less ( x , y ) ; value x , y ;
integer x , y ;
less := x < y ;

Boolean procedure bymod ( x , y ) ; value x , y ;
integer x , y ;
begin
integer p , q ;
p := x - ( ( x % 100 ) * 100 ) ;
q := y - ( ( y % 100 ) * 100 ) ;
bymod := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

procedure sort ( a , n , before ) ; value n ;
integer array a ; integer n ; Boolean procedure before ;
begin
integer i , j , v ;
begin if 2 < ( n + 1 ) then for i := 2 , i + 1 while i < ( n + 1 ) do
begin
v := a [ i ] ;
j := i - 1 ;
shift :
if j >= 1 then
begin
if before ( v , a [ j ] ) then
begin
a [ j + 1 ] := a [ j ] ;
j := j - 1 ;
goto shift
end
end ;
a [ j + 1 ] := v
end end
end ;

dummy := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do a [ i ] := random ( false ) end ;
sort ( a , 20 , less ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
begin
outinteger ( 1 , a [ i ] ) ;
outstring ( 1 , "\n" )
end end ;
sort ( a , 20 , bymod ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
begin
outinteger ( 1 , a [ i ] ) ;
outstring ( 1 , "\n" )
end end
end
