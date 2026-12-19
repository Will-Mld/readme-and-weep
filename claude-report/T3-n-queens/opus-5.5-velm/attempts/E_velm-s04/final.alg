begin
integer n , count , k ;
Boolean yes , no ;
Boolean array a [ 0 : 12 ] , b [ 0 : 24 ] , c [ - 12 : 12 ] ;
procedure place ( r ) ; integer r ;
begin
integer j ;
if r = ( n + 1 ) then count := count + 1
else begin if 1 < ( n + 1 ) then for j := 1 , j + 1 while j < ( n + 1 ) do
if j <= n & a [ j ] & b [ r + j ] & c [ r - j ] then
begin
a [ j ] := b [ r + j ] := c [ r - j ] := no ;
place ( r + 1 ) ;
a [ j ] := b [ r + j ] := c [ r - j ] := yes
end end
end ;
yes := 1 = 1 ;
no := 1 = 2 ;
begin if 0 < 12 then for k := 0 , k + 1 while k < 12 do a [ k ] := yes end ;
begin if 0 < 24 then for k := 0 , k + 1 while k < 24 do b [ k ] := yes end ;
begin if - 12 < 12 then for k := - 12 , k + 1 while k < 12 do c [ k ] := yes end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
if n <= 10 then
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ; outinteger ( 1 , count ) ; outstring ( 1 , "\n" )
end end
end
