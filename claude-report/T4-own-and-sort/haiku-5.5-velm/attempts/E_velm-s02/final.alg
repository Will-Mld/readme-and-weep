begin
real procedure random ( restart ) ; value restart ;
integer restart ;
begin
own real state ;
if restart then begin state := 1 ; random := 1 end
else begin state := ( 25173 * ( state + 13849 ) ) - ( ( ( 25173 * ( state + 13849 ) ) % 65536 ) * 65536 ) ; random := state end
end ;

procedure sort ( a , n , before ) ; value n ;
real array a ;
real n ;
integer procedure before ;
begin
real i , j , t ;
begin if 1 < ( n - 1 ) then for i := 1 , i + 1 while i < ( n - 1 ) do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < n ) do
if before ( a [ j ] , a [ i ] ) then
begin t := a [ i ] ; a [ i ] := a [ j ] ; a [ j ] := t end end end
end ;

integer procedure lt ( x , y ) ; value x , y ;
real x , y ;
lt := x < y ;

integer procedure lt2 ( x , y ) ; value x , y ;
real x , y ;
begin
real mx , my ;
mx := x - ( ( x % 100 ) * 100 ) ;
my := y - ( ( y % 100 ) * 100 ) ;
if mx < my then lt2 := ( 1 = 1 )
else if mx = my then lt2 := x > y
else lt2 := ( 1 = 0 )
end ;

begin
real k , v ;
real array a [ 1 : 19 ] ;
v := random ( 1 = 1 ) ;
begin if 1 < 20 then for k := 1 , k + 1 while k < 20 do a [ k ] := random ( 1 = 0 ) end ;
sort ( a , 20 , lt ) ;
begin if 1 < 20 then for k := 1 , k + 1 while k < 20 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end ;
sort ( a , 20 , lt2 ) ;
begin if 1 < 20 then for k := 1 , k + 1 while k < 20 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end
end
end
