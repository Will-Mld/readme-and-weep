begin
integer i , n ;
integer array a [ 1 : 20 ] ;

integer procedure random ( restart ) ;
Boolean restart ;
begin
own integer state ;
integer t ;
if restart then state := 1
else begin
t := ( 25173 * state ) + 13849 ;
state := t - ( ( t % 65536 ) * 65536 )
end ;
random := state
end ;

integer procedure mod ( x , y ) ;
integer x , y ;
mod := x - ( ( x % y ) * y ) ;

Boolean procedure less ( x , y ) ;
integer x , y ;
less := x < y ;

Boolean procedure lessmod ( x , y ) ;
integer x , y ;
begin
integer p , q ;
p := mod ( x , 100 ) ;
q := mod ( y , 100 ) ;
lessmod := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

procedure sort ( a , n , before ) ;
integer n ; integer array a ; Boolean procedure before ;
begin
integer i , j , t ;
for i := 1 , i + 1 while i < n do
for j := i + 1 , j + 1 while j <= n do
if before ( a [ j ] , a [ i ] ) then
begin
t := a [ i ] ; a [ i ] := a [ j ] ; a [ j ] := t
end
end ;

procedure print ( a , n ) ;
integer n ; integer array a ;
begin
integer i ;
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
