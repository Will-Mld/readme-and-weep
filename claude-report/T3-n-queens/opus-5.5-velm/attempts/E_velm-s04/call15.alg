begin
integer n , count ;
Boolean array a [ 1 : 9 ] , b [ 2 : 19 ] , c [ - 9 : 8 ] ;
procedure place ( r ) ; integer r ;
begin
integer j ;
if r > n then count := count + 1
else begin if 1 < ( n + 1 ) then for j := 1 , j + 1 while j < ( n + 1 ) do
if a [ j ] & b [ r + j ] & c [ r - j ] then
begin
a [ j ] := b [ r + j ] := c [ r - j ] := false ;
place ( r + 1 ) ;
a [ j ] := b [ r + j ] := c [ r - j ] := true
end end
end ;
integer k ;
begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do a [ k ] := true end ;
begin if 2 < 21 then for k := 2 , k + 1 while k < 21 do b [ k ] := true end ;
begin if - 9 < 10 then for k := - 9 , k + 1 while k < 10 do c [ k ] := true end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ; outinteger ( 1 , count ) ; outstring ( 1 , "\n" )
end end
end
