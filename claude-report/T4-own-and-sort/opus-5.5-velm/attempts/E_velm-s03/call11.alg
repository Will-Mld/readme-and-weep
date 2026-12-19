begin
integer array a [ 1 : 20 ] ; integer k ;
integer procedure random ( restart ) ; Boolean restart ;
begin own integer s ; integer t ;
if restart then s := 1 else
begin t := ( 25173 * s ) + 13849 ; s := t - ( ( t % 65536 ) * 65536 ) end ;
random := s end ;
integer procedure m ( x ) ; integer x ; m := x - ( ( x % 100 ) * 100 ) ;
Boolean procedure less ( x , y ) ; integer x , y ; less := x < y ;
Boolean procedure cmp ( x , y ) ; integer x , y ;
begin integer p , q ; p := m ( x ) ; q := m ( y ) ;
cmp := ( p < q ) | ( ( p = q ) & ( x > y ) ) end ;
procedure sort ( a , n , before ) ; integer array a ; integer n ; Boolean procedure before ;
begin integer i , j , t ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ i ] ) then begin t := a [ i ] ; a [ i ] := a [ j ] ; a [ j ] := t end end end
end ;
procedure show ; begin integer i ; begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do begin outinteger ( 1 , a [ i ] ) ; outstring ( 1 , "\n" ) end end end ;
k := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin a [ k ] := random ( false ) ; outinteger ( 1 , a [ k ] ) end end ; outstring ( 1 , "\n\n" ) ;
sort ( a , 20 , less ) ; show ;
sort ( a , 20 , cmp ) ; show
end
