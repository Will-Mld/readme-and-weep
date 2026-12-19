begin
integer n , count , k ;
Boolean array col [ 0 : 11 ] , up [ 0 : 39 ] , down [ 0 : 39 ] ;
procedure place ( row ) ; value row ; integer row ;
begin
integer r , c ;
r := row ;
if r > n then count := count + 1
else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
if ! ( col [ c ] | up [ r + c ] | down [ ( r + 20 ) - c ] ) then
begin
col [ c ] := true ; up [ r + c ] := true ; down [ ( r + 20 ) - c ] := true ;
place ( r + 1 ) ;
col [ c ] := false ; up [ r + c ] := false ; down [ ( r + 20 ) - c ] := false
end end
end ;
begin if 0 < 12 then for k := 0 , k + 1 while k < 12 do col [ k ] := false end ;
begin if 0 < 40 then for k := 0 , k + 1 while k < 40 do
begin up [ k ] := false ; down [ k ] := false end end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ; outinteger ( 1 , count ) ; outstring ( 1 , "\n" )
end end
end
