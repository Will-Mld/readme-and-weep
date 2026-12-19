begin
real n , count ;
real array q [ 0 : 11 ] ;
procedure place ( r ) ; value r ; real r ;
begin
real c , j ;
Boolean ok ;
if r > n then count := count + 1
else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
begin
ok := true ;
begin if 1 < r then for j := 1 , j + 1 while j < r do
if q [ j ] = c | iabs ( q [ j ] - c ) = ( r - j ) then ok := false end ;
if ok then
begin
q [ r ] := c ;
place ( r + 1 )
end
end end
end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ; outinteger ( 1 , count ) ; outstring ( 1 , "\n" )
end end
end
