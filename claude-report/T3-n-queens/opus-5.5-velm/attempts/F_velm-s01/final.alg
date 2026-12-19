begin
integer n , count , i ;
Boolean array col , d1 , d2 [ 0 : 21 ] ;
procedure place ( r ) ; value r ; integer r ;
begin
integer c ;
if r > n then count := count + 1
else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
if ! col [ c ] & ! d1 [ r + c ] & ! d2 [ r + ( n - c ) ] then
begin
col [ c ] := d1 [ r + c ] := d2 [ r + ( n - c ) ] := true ;
place ( r + 1 ) ;
col [ c ] := d1 [ r + c ] := d2 [ r + ( n - c ) ] := false
end end
end ;

begin if 0 < 22 then for i := 0 , i + 1 while i < 22 do
col [ i ] := d1 [ i ] := d2 [ i ] := false end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
