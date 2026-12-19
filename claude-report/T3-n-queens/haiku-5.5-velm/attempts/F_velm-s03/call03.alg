begin
integer n , m , k , cnt ;
integer array cl [ 0 : 29 ] , d1 [ 0 : 29 ] , d2 [ 0 : 29 ] ;
procedure place ( r ) ; value r ; integer r ;
begin integer c ;
if r > n then cnt := cnt + 1 else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
if cl [ c ] = 0 & d1 [ r + c ] = 0 & d2 [ r - ( c + n ) ] = 0 then
begin cl [ c ] := 1 ; d1 [ r + c ] := 1 ; d2 [ r - ( c + n ) ] := 1 ; place ( r + 1 ) ; cl [ c ] := 0 ; d1 [ r + c ] := 0 ; d2 [ r - ( c + n ) ] := 0 end end
end ;
begin if 1 < 11 then for m := 1 , m + 1 while m < 11 do begin
n := m ; cnt := 0 ;
begin if 0 < 30 then for k := 0 , k + 1 while k < 30 do begin cl [ k ] := 0 ; d1 [ k ] := 0 ; d2 [ k ] := 0 end end ;
place ( 1 ) ;
outinteger ( 1 , m ) ; outterminator ( 1 ) ; outinteger ( 1 , cnt ) ; outstring ( 1 , "\n" )
end end
end
