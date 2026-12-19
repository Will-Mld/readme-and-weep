begin
integer array b [ 1 : 20 ] ;
integer i , dummy ;

integer procedure random ( restart ) ; value restart ;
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

procedure sort ( a , n , before ) ; value n ;
integer n ; integer array a ; Boolean procedure before ;
begin
integer i , j , w ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ i ] ) then
begin
w := a [ i ] ;
a [ i ] := a [ j ] ;
a [ j ] := w
end end end
end ;

Boolean procedure less ( x , y ) ; value x , y ;
integer x , y ;
less := x < y ;

Boolean procedure modless ( x , y ) ; value x , y ;
integer x , y ;
begin
integer mx , my ;
mx := x - ( ( x % 100 ) * 100 ) ;
my := y - ( ( y % 100 ) * 100 ) ;
modless := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
end ;

dummy := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do b [ i ] := random ( false ) end ;

sort ( b , 20 , less ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
begin
outinteger ( 1 , b [ i ] ) ;
outstring ( 1 , "\n" )
end end ;

sort ( b , 20 , modless ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
begin
outinteger ( 1 , b [ i ] ) ;
outstring ( 1 , "\n" )
end end
end
