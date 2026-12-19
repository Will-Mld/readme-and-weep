begin
integer n , count ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
array col [ 1 : ( n + 1 ) - 1 ] , diagsum [ 2 : ( ( 2 * n ) + 1 ) - 1 ] , diagdif [ 1 - n : n - 1 ] ;
integer i ;
procedure place ( r ) ; value r ;
integer r ;
begin
integer c ;
if r > n then
count := count + 1
else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
if ( col [ c ] = 0 ) & ( diagsum [ r + c ] = 0 ) & ( diagdif [ r - c ] = 0 ) then
begin
col [ c ] := 1 ;
diagsum [ r + c ] := 1 ;
diagdif [ r - c ] := 1 ;
place ( r + 1 ) ;
col [ c ] := 0 ;
diagsum [ r + c ] := 0 ;
diagdif [ r - c ] := 0
end end
end ;

begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
col [ i ] := 0 end ;
begin if 2 < ( ( 2 * n ) + 1 ) then for i := 2 , i + 1 while i < ( ( 2 * n ) + 1 ) do
diagsum [ i ] := 0 end ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then 1 - n else i + 1 ) while qxc1x0 ( i < n ) do
diagdif [ i ] := 0 end ;
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
