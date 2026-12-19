begin
integer array v [ 1 : 20 ] ;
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
state := t - ( ( t % 65536 ) * 65536 )
end ;
random := state
end ;

Boolean procedure ascending ( x , y ) ; value x , y ;
integer x , y ;
ascending := x < y ;

Boolean procedure bymod ( x , y ) ; value x , y ;
integer x , y ;
begin
integer p , q ;
p := x - ( ( x % 100 ) * 100 ) ;
q := y - ( ( y % 100 ) * 100 ) ;
bymod := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

procedure sort ( a , n , before ) ; value n ;
integer array a ;
integer n ;
Boolean procedure before ;
begin
integer m ;
begin if 2 < ( n + 1 ) then for m := 2 , m + 1 while m < ( n + 1 ) do
begin
integer key , j ;
key := a [ m ] ;
j := m - 1 ;
next :
if j > 0 then
begin
if before ( key , a [ j ] ) then
begin
a [ j + 1 ] := a [ j ] ;
j := j - 1 ;
goto next
end
end ;
a [ j + 1 ] := key
end end
end ;

procedure print ( a , n ) ; value n ;
integer array a ;
integer n ;
begin
integer m ;
begin if 1 < ( n + 1 ) then for m := 1 , m + 1 while m < ( n + 1 ) do
begin
outinteger ( 1 , a [ m ] ) ;
outstring ( 1 , "\n" )
end end
end ;

k := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
v [ i ] := random ( false ) end ;

sort ( v , 20 , ascending ) ;
print ( v , 20 ) ;

sort ( v , 20 , bymod ) ;
print ( v , 20 )
end
