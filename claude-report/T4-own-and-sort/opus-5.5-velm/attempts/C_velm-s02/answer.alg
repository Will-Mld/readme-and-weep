begin
integer array v [ 1 : 20 ] ;
integer i , first ;

integer procedure mod ( a , m ) ; value a , m ; integer a , m ;
mod := a - ( ( a % m ) * m ) ;

integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin
own integer state ;
if restart then state := 1
else state := mod ( ( 25173 * state ) + 13849 , 65536 ) ;
random := state
end ;

procedure sort ( a , n , before ) ; value n ;
integer array a ; integer n ; Boolean procedure before ;
begin
integer i , j , x ;
begin if 2 < ( n + 1 ) then for i := 2 , i + 1 while i < ( n + 1 ) do
begin
x := a [ i ] ;
j := i - 1 ;
loop :
if j > 0 then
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

Boolean procedure lastdigits ( x , y ) ; value x , y ; integer x , y ;
begin
integer mx , my ;
mx := mod ( x , 100 ) ;
my := mod ( y , 100 ) ;
lastdigits := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
end ;

procedure printall ( a , n ) ; value n ; integer array a ; integer n ;
begin
integer i ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin
outinteger ( 1 , a [ i ] ) ;
outstring ( 1 , "\n" )
end end
end ;

first := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
v [ i ] := random ( false ) end ;

sort ( v , 20 , less ) ;
printall ( v , 20 ) ;
sort ( v , 20 , lastdigits ) ;
printall ( v , 20 )
end
