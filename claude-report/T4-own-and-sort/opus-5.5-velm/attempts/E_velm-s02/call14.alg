begin
integer i ;
integer array a [ 1 : 19 ] ;

integer procedure random ( restart ) ; Boolean restart ;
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

integer procedure mod ( x , m ) ; integer x , m ;
mod := x - ( ( x % m ) * m ) ;

Boolean procedure less ( x , y ) ; integer x , y ;
less := x < y ;

Boolean procedure lastdigits ( x , y ) ; integer x , y ;
lastdigits := ( mod ( x , 100 ) < mod ( y , 100 ) )
| ( ( mod ( x , 100 ) = mod ( y , 100 ) ) & ( x > y ) ) ;

procedure sort ( a , n , before ) ; integer n ; integer array a ; Boolean procedure before ;
begin
integer i , j , t ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ i ] ) then
begin
t := a [ i ] ; a [ i ] := a [ j ] ; a [ j ] := t
end end end
end ;

procedure print ;
begin
integer i ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
begin
outinteger ( 1 , a [ i ] ) ; outstring ( 1 , "\n" )
end end
end ;

i := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do a [ i ] := random ( false ) end ;
sort ( a , 20 , less ) ;
print ;
sort ( a , 20 , lastdigits ) ;
print
end
