begin
procedure sortarr ( n , a , before ) ; value n ; integer n ; integer array a ; Boolean procedure before ;
begin integer i , j , t ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin if 1 < ( n - ( i + 1 ) ) then for j := 1 , j + 1 while j < ( n - ( i + 1 ) ) do
if before ( a [ j + 1 ] , a [ j ] ) then
begin t := a [ j ] ; a [ j ] := a [ j + 1 ] ; a [ j + 1 ] := t end end end
end ;

Boolean procedure ascending ( x , y ) ; value x , y ; integer x , y ;
ascending := x < y ;

Boolean procedure before2 ( x , y ) ; value x , y ; integer x , y ;
begin integer mx , my ;
mx := x - ( ( x % 100 ) * 100 ) ;
my := y - ( ( y % 100 ) * 100 ) ;
before2 := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
end ;

integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer x ;
if restart then begin state := 1 ; random := 1 end
else begin x := 25173 * ( state + 13849 ) ; state := x - ( ( x % 65536 ) * 65536 ) ; random := state end
end ;

integer array a [ 1 : 20 ] ; integer k ;
random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do a [ k ] := random ( false ) end ;
sortarr ( 20 , a , ascending ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end ;
sortarr ( 20 , a , before2 ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end
end
