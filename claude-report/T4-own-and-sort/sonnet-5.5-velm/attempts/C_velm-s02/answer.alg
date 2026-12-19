begin
integer array a [ 1 : 20 ] ;
integer i , k ;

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
integer v , j ;
v := a [ i ] ;
j := i - 1 ;
L : if j >= 1 then
begin
if before ( v , a [ j ] ) then
begin
a [ j + 1 ] := a [ j ] ;
j := j - 1 ;
goto L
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
integer p , q ;
p := x - ( 100 * ( x % 100 ) ) ;
q := y - ( 100 * ( y % 100 ) ) ;
bymod := ( p < q ) | ( ( p = q ) & ( x > y ) )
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

k := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
a [ i ] := random ( false ) end ;

sort ( a , 20 , less ) ;
print ( a , 20 ) ;

sort ( a , 20 , bymod ) ;
print ( a , 20 )
end
