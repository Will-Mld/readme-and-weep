begin
integer n , count ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
Boolean array col [ 1 : ( n + 1 ) - 1 ] , up [ 1 : ( ( 2 * n ) + 1 ) - 1 ] , down [ 1 : ( ( 2 * n ) + 1 ) - 1 ] ;
integer i ;
procedure place ( r ) ; value r ; integer r ;
begin
integer c ;
if r > n then count := count + 1
else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
if col [ c ] & up [ r + c ] & down [ ( r - c ) + n ] then
begin
col [ c ] := up [ r + c ] := down [ ( r - c ) + n ] := false ;
place ( r + 1 ) ;
col [ c ] := up [ r + c ] := down [ ( r - c ) + n ] := true
end end
end ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do col [ i ] := true end ;
begin if 1 < ( ( 2 * n ) + 1 ) then for i := 1 , i + 1 while i < ( ( 2 * n ) + 1 ) do up [ i ] := down [ i ] := true end ;
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
