begin
integer procedure random ( restart ) ; value restart ;
Boolean restart ;
begin
own integer state ;
integer t ;
if restart then
state := 1
else
begin
t := ( 25173 * state ) + 13849 ;
state := t - ( 65536 * ( t % 65536 ) )
end ;
random := state
end ;

procedure sort ( a , n , before ) ; value n ;
array a ;
integer n ;
Boolean procedure before ;
begin
integer i ;
begin if 2 < ( n + 1 ) then for i := 2 , i + 1 while i < ( n + 1 ) do
begin
integer j , v ;
v := a [ i ] ;
j := i - 1 ;
shift :
if j > 0 then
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

Boolean procedure less ( x , y ) ; value x , y ;
integer x , y ;
less := x < y ;

Boolean procedure bymod ( x , y ) ; value x , y ;
integer x , y ;
begin
integer mx , my ;
mx := x - ( 100 * ( x % 100 ) ) ;
my := y - ( 100 * ( y % 100 ) ) ;
bymod := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
end ;

procedure print ( a , n ) ; value n ;
array a ;
integer n ;
begin
integer i ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin
outinteger ( 1 , a [ i ] ) ;
outstring ( 1 , "\n" )
end end
end ;

array numbers [ 1 : 20 ] ;
integer k , first ;

first := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do
numbers [ k ] := random ( false ) end ;

sort ( numbers , 20 , less ) ;
print ( numbers , 20 ) ;

sort ( numbers , 20 , bymod ) ;
print ( numbers , 20 )
end
