begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ;
if restart then state := 1 else state := ( 25173 * ( state + 13849 ) ) % 65536 ;
random := state
end ;
Boolean procedure less ( x , y ) ; value x , y ; integer x , y ;
less := x < y ;
Boolean procedure bymod ( x , y ) ; value x , y ; integer x , y ;
begin integer mx , my ;
mx := x - ( ( x % 100 ) * 100 ) ;
my := y - ( ( y % 100 ) * 100 ) ;
bymod := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
end ;
procedure sort ( a , n , before ) ; value n ; array a ; integer n ; Boolean procedure before ;
begin integer i , j , m , t ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin
m := i ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ m ] ) then m := j end ;
t := a [ i ] ; a [ i ] := a [ m ] ; a [ m ] := t
end end
end ;
integer array arr [ 1 : 20 ] ;
integer k , v ;
v := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do arr [ k ] := random ( false ) end ;
sort ( arr , 20 , less ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , arr [ k ] ) ; outstring ( 1 , "\n" ) end end ;
sort ( arr , 20 , bymod ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , arr [ k ] ) ; outstring ( 1 , "\n" ) end end
end
