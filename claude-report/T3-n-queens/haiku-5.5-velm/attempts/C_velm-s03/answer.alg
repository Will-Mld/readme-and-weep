begin
integer n , cnt , i ;
integer array col [ 0 : 19 ] , d1 [ 0 : 19 ] , d2 [ 0 : 19 ] ;
procedure place ( r ) ; value r ; integer r ;
begin
integer c ;
if r = n then cnt := cnt + 1
else
begin
begin if 0 < n then for c := 0 , c + 1 while c < n do
begin
if ( col [ c ] = 0 ) & ( d1 [ r + c ] = 0 ) & ( d2 [ ( r - c ) + ( n - 1 ) ] = 0 ) then
begin
col [ c ] := 1 ; d1 [ r + c ] := 1 ; d2 [ ( r - c ) + ( n - 1 ) ] := 1 ;
place ( r + 1 ) ;
col [ c ] := 0 ; d1 [ r + c ] := 0 ; d2 [ ( r - c ) + ( n - 1 ) ] := 0
end
end end
end
end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do begin col [ i ] := 0 ; d1 [ i ] := 0 ; d2 [ i ] := 0 end end ;
cnt := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , cnt ) ;
outstring ( 1 , "\n" )
end end
end
