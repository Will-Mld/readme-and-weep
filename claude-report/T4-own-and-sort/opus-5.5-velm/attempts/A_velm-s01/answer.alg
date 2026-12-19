begin
real procedure random ( restart ) ;
integer restart ;
begin
own real state ;
if restart then
state := 1
else
state := 25173 * ( state + ( 13849
- ( ( ( 25173 * ( state + 13849 ) ) % 65536 ) * 65536 ) ) ) ;
random := state
end ;

real procedure mod ( x , y ) ;
real x , y ;
mod := x - ( ( x % y ) * y ) ;

integer procedure less ( x , y ) ;
real x , y ;
less := x < y ;

integer procedure lessmod ( x , y ) ;
real x , y ;
lessmod := mod ( x , 100 ) < mod ( y , 100 )
| ( mod ( x , 100 ) = mod ( y , 100 ) & x > y ) ;

procedure sort ( a , n , before ) ;
real n ; real array a ; integer procedure before ;
begin
real i , j , t ;
begin if 1 < ( n - 1 ) then for i := 1 , i + 1 while i < ( n - 1 ) do
begin if 1 < ( n - i ) then for j := 1 , j + 1 while j < ( n - i ) do
if before ( a [ j + 1 ] , a [ j ] ) then
begin
t := a [ j ] ;
a [ j ] := a [ j + 1 ] ;
a [ j + 1 ] := t
end end end
end ;

procedure print ( a , n ) ;
real n ; real array a ;
begin
real i ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin
outinteger ( 1 , a [ i ] ) ;
outstring ( 1 , "\n" )
end end
end ;

real array v [ 1 : 19 ] ;
real k ;

k := random ( true ) ;
begin if 1 < 20 then for k := 1 , k + 1 while k < 20 do
v [ k ] := random ( false ) end ;
sort ( v , 20 , less ) ;
print ( v , 20 ) ;
sort ( v , 20 , lessmod ) ;
print ( v , 20 )
end
