begin
integer n , i , count ;
Boolean array col [ 0 : 9 ] , up [ 0 : 19 ] , down [ 0 : 19 ] ;

procedure place ( r , n ) ; value r , n ; integer r , n ;
begin
integer c ;
if r = n then
count := count + 1
else
begin if 0 < n then for c := 0 , c + 1 while c < n do
if ! col [ c ] & ! up [ r + c ] & ! down [ ( r - c ) + n ] then
begin
col [ c ] := up [ r + c ] := down [ ( r - c ) + n ] := true ;
place ( r + 1 , n ) ;
col [ c ] := up [ r + c ] := down [ ( r - c ) + n ] := false
end end
end ;

begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do col [ i ] := false end ;
begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do up [ i ] := down [ i ] := false end ;

begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
place ( 0 , n ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
