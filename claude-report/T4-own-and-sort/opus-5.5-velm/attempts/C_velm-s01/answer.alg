begin
integer i , first ;
integer array v [ 1 : 20 ] ;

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
integer array a ; integer n ; Boolean procedure before ;
begin
integer p , q , w ;
begin if 1 < n then for p := 1 , p + 1 while p < n do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for q := ( if qxp1x0 then p + 1 else q + 1 ) while qxc1x0 ( q < ( n + 1 ) ) do
if before ( a [ q ] , a [ p ] ) then
begin
w := a [ p ] ;
a [ p ] := a [ q ] ;
a [ q ] := w
end end end
end ;

Boolean procedure less ( x , y ) ; value x , y ;
integer x , y ;
begin
less := x < y
end ;

Boolean procedure modless ( x , y ) ; value x , y ;
integer x , y ;
begin
integer xm , ym ;
xm := x - ( ( x % 100 ) * 100 ) ;
ym := y - ( ( y % 100 ) * 100 ) ;
modless := ( xm < ym ) | ( ( xm = ym ) & ( x > y ) )
end ;

procedure print ( a , n ) ; value n ;
integer array a ; integer n ;
begin
integer k ;
begin if 1 < ( n + 1 ) then for k := 1 , k + 1 while k < ( n + 1 ) do
begin
outinteger ( 1 , a [ k ] ) ;
outstring ( 1 , "\n" )
end end
end ;

first := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do v [ i ] := random ( false ) end ;
sort ( v , 20 , less ) ;
print ( v , 20 ) ;
sort ( v , 20 , modless ) ;
print ( v , 20 )
end
