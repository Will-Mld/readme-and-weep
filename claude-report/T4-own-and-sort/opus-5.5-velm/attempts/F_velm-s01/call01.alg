begin
integer array v [ 1 : 20 ] ;
integer i ;

integer procedure random ( restart ) ; value restart ; Boolean restart ;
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

integer procedure mod100 ( x ) ; value x ; integer x ;
mod100 := x - ( ( x % 100 ) * 100 ) ;

Boolean procedure less ( x , y ) ; value x , y ; integer x , y ;
less := x < y ;

Boolean procedure lessmod ( x , y ) ; value x , y ; integer x , y ;
begin
integer p , q ;
p := mod100 ( x ) ;
q := mod100 ( y ) ;
lessmod := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

procedure sort ( a , n , before ) ; value n ; integer array a ; integer n ; Boolean procedure before ;
begin
integer k , j , x ;
begin if 2 < ( n + 1 ) then for k := 2 , k + 1 while k < ( n + 1 ) do
begin
x := a [ k ] ;
j := k - 1 ;
L : if j >= 1 then
begin
if before ( x , a [ j ] ) then
begin
a [ j + 1 ] := a [ j ] ;
j := j - 1 ;
goto L
end
end ;
a [ j + 1 ] := x
end end
end ;

procedure print ( a , n ) ; value n ; integer array a ; integer n ;
begin
integer k ;
begin if 1 < ( n + 1 ) then for k := 1 , k + 1 while k < ( n + 1 ) do
begin
outinteger ( 1 , a [ k ] ) ;
outstring ( 1 , "\n" )
end end
end ;

i := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do v [ i ] := random ( false ) end ;
sort ( v , 20 , less ) ;
print ( v , 20 ) ;
sort ( v , 20 , lessmod ) ;
print ( v , 20 )
end
