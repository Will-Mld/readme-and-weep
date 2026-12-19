begin
integer n , count ;
integer array q [ 1 : 10 ] ;

procedure place ( r ) ; integer r ;
begin
integer c , k ;
Boolean ok ;
if r > n then count := count + 1
else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
begin
ok := true ;
begin if 1 < r then for k := 1 , k + 1 while k < r do
if ( q [ k ] = c ) | ( iabs ( q [ k ] - c ) = ( r - k ) ) then ok := false end ;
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
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
