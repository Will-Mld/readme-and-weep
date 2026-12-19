begin
integer n , count , i ;
array col [ 0 : 22 ] , d1 [ 0 : 22 ] , d2 [ 0 : 22 ] ;
procedure place ( r ) ; value r ; integer r ;
begin integer c ;
if r = n then count := count + 1
else begin if 0 < n then for c := 0 , c + 1 while c < n do
if ( col [ c ] = 0 ) & ( d1 [ r + c ] = 0 ) & ( d2 [ ( n + r ) - c ] = 0 ) then
begin col [ c ] := 1 ; d1 [ r + c ] := 1 ; d2 [ ( n + r ) - c ] := 1 ;
place ( r + 1 ) ;
col [ c ] := 0 ; d1 [ r + c ] := 0 ; d2 [ ( n + r ) - c ] := 0
end end ;
end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
begin if 0 < 23 then for i := 0 , i + 1 while i < 23 do begin col [ i ] := 0 ; d1 [ i ] := 0 ; d2 [ i ] := 0 end end ;
place ( 0 ) ;
outinteger ( 1 , n ) ; outinteger ( 1 , count ) ; outstring ( 1 , "\n" )
end end
end
