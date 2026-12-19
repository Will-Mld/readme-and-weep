begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then begin state := 1 ; random := 1 end
else begin t := 25173 * ( state + 13849 ) ; state := t - ( ( t % 65536 ) * 65536 ) ; random := state end
end ;
Boolean procedure lessf ( x , y ) ; value x , y ; integer x , y ;
lessf := x < y ;
Boolean procedure ordr ( x , y ) ; value x , y ; integer x , y ;
begin integer mx , my ;
mx := x - ( ( x % 100 ) * 100 ) ; my := y - ( ( y % 100 ) * 100 ) ;
ordr := ( mx < my ) | ( mx = my & x > y )
end ;
procedure sort ( a , n , before ) ; value n ; integer array a ; integer n ; Boolean procedure before ;
begin integer i , j , t ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin if 1 < ( n - ( i + 1 ) ) then for j := 1 , j + 1 while j < ( n - ( i + 1 ) ) do
if before ( a [ j + 1 ] , a [ j ] ) then begin t := a [ j ] ; a [ j ] := a [ j + 1 ] ; a [ j + 1 ] := t end end end
end ;
integer array a [ 1 : 20 ] ; integer k , r ;
r := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do a [ k ] := random ( false ) end ;
sort ( a , 20 , lessf ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end ;
sort ( a , 20 , ordr ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end
end
