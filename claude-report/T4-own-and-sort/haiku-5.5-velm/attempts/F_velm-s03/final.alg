begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then begin state := 1 ; random := 1 end
else begin t := ( 25173 * state ) + 13849 ; state := t - ( 65536 * ( t % 65536 ) ) ; random := state end
end ;
procedure sort ( a , n , before ) ; value n ; integer array a ; integer n ; Boolean procedure before ;
begin integer i , j , t ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ i ] ) then begin t := a [ i ] ; a [ i ] := a [ j ] ; a [ j ] := t end end end
end ;
Boolean procedure lessf ( x , y ) ; value x , y ; integer x , y ;
lessf := x < y ;
Boolean procedure modf ( x , y ) ; value x , y ; integer x , y ;
modf := ( ( x - ( 100 * ( x % 100 ) ) ) < ( y - ( 100 * ( y % 100 ) ) ) ) | ( ( ( x - ( 100 * ( x % 100 ) ) ) = ( y - ( 100 * ( y % 100 ) ) ) ) & ( x > y ) ) ;
integer array a [ 1 : 20 ] ; integer k , dummy ;
dummy := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do a [ k ] := random ( false ) end ;
sort ( a , 20 , lessf ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end ;
sort ( a , 20 , modf ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end
end
