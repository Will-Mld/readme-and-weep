begin
integer i , seed ;
integer array v [ 0 : 29 ] ;

integer procedure mod ( x , m ) ; value x , m ; integer x , m ;
begin
integer q , r ;
q := x % m ;
r := x - ( q * m ) ;
if r < 0 then r := r + m ;
if r >= m then r := r - m ;
mod := r
end ;

integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin
own integer s ;
if restart then s := 1 else s := mod ( ( 25173 * s ) + 13849 , 65536 ) ;
random := s
end ;

procedure sort ( a , n , before ) ; value n ; integer array a ; integer n ; Boolean procedure before ;
begin
integer p , j , t ;
begin if 0 < ( n + 1 ) then for p := 0 , p + 1 while p < ( n + 1 ) do
begin if 0 < ( n + 1 ) then for j := 0 , j + 1 while j < ( n + 1 ) do
if ( j >= 1 ) & ( j < n ) then
begin
if before ( a [ j + 1 ] , a [ j ] ) then
begin
t := a [ j ] ;
a [ j ] := a [ j + 1 ] ;
a [ j + 1 ] := t
end
end end end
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

procedure print ( a , n ) ; value n ; integer array a ; integer n ;
begin
integer j ;
begin if 0 < ( n + 2 ) then for j := 0 , j + 1 while j < ( n + 2 ) do
if ( j >= 1 ) & ( j <= n ) then
begin
outinteger ( 1 , a [ j ] ) ;
outstring ( 1 , "\n" )
end end
end ;

seed := random ( true ) ;
begin if 0 < 22 then for i := 0 , i + 1 while i < 22 do
if ( i >= 1 ) & ( i <= 20 ) then v [ i ] := random ( false ) end ;
sort ( v , 20 , less ) ;
print ( v , 20 ) ;
sort ( v , 20 , lessmod ) ;
print ( v , 20 )
end
