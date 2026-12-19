begin
real i , n ;
real array a [ 1 : 20 ] ;

real procedure random ( restart ) ;
Boolean restart ;
begin
own real state ;
real t ;
if restart then state := 1
else begin
t := ( 25173 * state ) + 13849 ;
state := t - ( ( t % 65536 ) * 65536 )
end ;
random := state
end ;

real procedure mod ( x , y ) ;
real x , y ;
mod := x - ( ( x % y ) * y ) ;

Boolean procedure less ( x , y ) ;
real x , y ;
less := x < y ;

Boolean procedure lessmod ( x , y ) ;
real x , y ;
begin
real p , q ;
p := mod ( x , 100 ) ;
q := mod ( y , 100 ) ;
lessmod := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

procedure sort ( a , n , before ) ;
real n ; real array a ; Boolean procedure before ;
begin
real i , j , t ;
for i := 1 , i + 1 while i < n do
for j := i + 1 , j + 1 while j <= n do
if before ( a [ j ] , a [ i ] ) then
begin
t := a [ i ] ; a [ i ] := a [ j ] ; a [ j ] := t
end
end ;

procedure print ( a , n ) ;
real n ; real array a ;
begin
real i ;
for i := 1 , i + 1 while i <= n do
begin
outinteger ( 1 , a [ i ] ) ; outstring ( 1 , "\n" )
end
end ;

n := 20 ;
i := random ( true ) ;
for i := 1 , i + 1 while i <= n do a [ i ] := random ( false ) ;
sort ( a , n , less ) ;
print ( a , n ) ;
sort ( a , n , lessmod ) ;
print ( a , n )
end
