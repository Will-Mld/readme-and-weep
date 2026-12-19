begin
real n , count , r ;
array q [ 1 : 9 ] ;
procedure try ;
begin
real c , j , good ;
if r > n then count := count + 1 else
begin if 1 < n then for c := 1 , c + 1 while c < n do
begin
good := 1 ;
begin if 1 < ( r - 1 ) then for j := 1 , j + 1 while j < ( r - 1 ) do
if q [ j ] = c | iabs ( q [ j ] - c ) = ( r - j ) then good := 0 end ;
if good = 1 then
begin
q [ r ] := c ;
r := r + 1 ;
try ;
r := r - 1
end
end end ;
end ;
begin if 1 < 10 then for n := 1 , n + 1 while n < 10 do
begin
r := 1 ;
count := 0 ;
try ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
