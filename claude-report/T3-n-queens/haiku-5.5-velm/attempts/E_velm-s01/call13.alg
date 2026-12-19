begin
real n , count , i ;
array q [ 1 : 9 ] ;
procedure try ( row ) ; value row ;
real row ;
begin
real c , j , good ;
if row > n then count := count + 1 else
begin if 1 < n then for c := 1 , c + 1 while c < n do
begin
good := 1 ;
begin if 1 < ( row - 1 ) then for j := 1 , j + 1 while j < ( row - 1 ) do
if q [ j ] = c | abs ( q [ j ] - c ) = ( row - j ) then good := 0 end ;
if good = 1 then
begin q [ row ] := c ; try ( row + 1 ) end
end end ;
end ;
begin if 1 < 10 then for n := 1 , n + 1 while n < 10 do
begin
count := 0 ;
try ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
