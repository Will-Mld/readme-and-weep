begin
integer n , count , k ;
array col [ 0 : 9 ] , d1 [ 0 : 19 ] , d2 [ 0 : 19 ] ;
procedure place ( r ) ; value r ; integer r ;
begin
integer c ;
if r = n then count := count + 1 else
begin
begin if 0 < n then for c := 0 , c + 1 while c < n do
if col [ c ] = 0 & d1 [ r + c ] = 0 & d2 [ r - ( c + 9 ) ] = 0 then
begin
col [ c ] := 1 ; d1 [ r + c ] := 1 ; d2 [ r - ( c + 9 ) ] := 1 ;
place ( r + 1 ) ;
col [ c ] := 0 ; d1 [ r + c ] := 0 ; d2 [ r - ( c + 9 ) ] := 0
end end
end
end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do col [ k ] := 0 end ;
begin if 0 < 19 then for k := 0 , k + 1 while k < 19 do begin d1 [ k ] := 0 ; d2 [ k ] := 0 end end ;
place ( 0 ) ;
outinteger ( 1 , n ) ; outinteger ( 1 , count ) ; outstring ( 1 , "\n" )
end end
end
