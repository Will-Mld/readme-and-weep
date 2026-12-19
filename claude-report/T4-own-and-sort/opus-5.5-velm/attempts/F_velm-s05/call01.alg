begin
integer array a [ 1 : 20 ] ;
integer i , dummy ;

integer procedure mod ( x , m ) ; value x , m ; integer x , m ;
mod := x - ( ( x % m ) * m ) ;

integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin
own integer state ;
if restart then state := 1
else state := mod ( ( 25173 * state ) + 13849 , 65536 ) ;
random := state
end ;

procedure sort ( a , n , before ) ; value n ; integer n ; integer array a ; Boolean procedure before ;
begin
integer i , j , x ;
begin if 2 < ( n + 1 ) then for i := 2 , i + 1 while i < ( n + 1 ) do
begin
x := a [ i ] ;
j := i - 1 ;
loop :
if j >= 1 then
begin
if before ( x , a [ j ] ) then
begin
a [ j + 1 ] := a [ j ] ;
j := j - 1 ;
goto loop
end
end ;
a [ j + 1 ] := x
end end
end ;

Boolean procedure less ( x , y ) ; value x , y ; integer x , y ;
less := x < y ;

Boolean procedure lessmod ( x , y ) ; value x , y ; integer x , y ;
begin
integer p , q ;
p := mod ( x , 100 ) ;
q := mod ( y , 100 ) ;
lessmod := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

procedure print ;
begin
integer k ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do
begin
outinteger ( 1 , a [ k ] ) ;
outstring ( 1 , "\n" )
end end
end ;

dummy := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do a [ i ] := random ( false ) end ;
sort ( a , 20 , less ) ;
print ;
sort ( a , 20 , lessmod ) ;
print
end
