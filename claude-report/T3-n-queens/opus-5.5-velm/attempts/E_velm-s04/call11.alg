begin
integer n , count ;
Boolean array a [ 1 : 9 ] , b [ 2 : 19 ] , c [ - 9 : 8 ] ;
procedure place ( r ) ; value r ; string r ; integer r ;
begin
integer j ;
if r > n then count := count + 1
else begin if 1 < n then for j := 1 , j + 1 while j < n do
if a [ j ] & b [ r + j ] & c [ r - j ] then
begin
a [ j ] := b [ r + j ] := c [ r - j ] := false ;
place ( r + 1 ) ;
a [ j ] := b [ r + j ] := c [ r - j ] := true
end end
end ;
integer k ;
begin if 1 < 10 then for k := 1 , k + 1 while k < 10 do a [ k ] := true end ;
begin if 2 < 20 then for k := 2 , k + 1 while k < 20 do b [ k ] := true end ;
begin if - 9 < 9 then for k := - 9 , k + 1 while k < 9 do c [ k ] := true end ;
begin if 1 < 10 then for n := 1 , n + 1 while n < 10 do
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ; outinteger ( 1 , count ) ; outstring ( 1 , "\n" )
end end
end
