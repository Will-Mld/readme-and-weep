begin
array a [ 1 : 20 ] ;
integer i , ignore ;
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then state := 1 else begin t := 25173 * ( state + 13849 ) ; state := t - ( 65536 * ( t % 65536 ) ) end ;
random := state
end ;
Boolean procedure lessxy ( x , y ) ; value x , y ; integer x , y ;
begin lessxy := x < y end ;
Boolean procedure greater ( x , y ) ; value x , y ; integer x , y ;
begin integer mx , my ;
mx := x - ( 100 * ( x % 100 ) ) ;
my := y - ( 100 * ( y % 100 ) ) ;
greater := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
end ;
procedure sortarr ( a , n , before ) ; value n ; array a ; integer n ; Boolean procedure before ;
begin integer i , j , m , tmp ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin
m := i ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do if before ( a [ j ] , a [ m ] ) then m := j end ;
tmp := a [ i ] ; a [ i ] := a [ m ] ; a [ m ] := tmp
end end
end ;
ignore := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do a [ i ] := random ( false ) end ;
sortarr ( a , 20 , lessxy ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do begin outinteger ( 1 , a [ i ] ) ; outstring ( 1 , "\n" ) end end ;
sortarr ( a , 20 , greater ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do begin outinteger ( 1 , a [ i ] ) ; outstring ( 1 , "\n" ) end end
end
