begin
integer n , count , i ;
Boolean array col [ 1 : 10 ] , up [ 2 : 20 ] , down [ - 9 : 9 ] ;
procedure place ( r ) ; value r ; integer r ;
begin
integer c ;
if r > n then count := count + 1
else begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
if ! col [ c ] & ! up [ r + c ] & ! down [ r - c ] then
begin
col [ c ] := up [ r + c ] := down [ r - c ] := true ;
place ( r + 1 ) ;
col [ c ] := up [ r + c ] := down [ r - c ] := false
end end
end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do col [ i ] := false end ;
begin if 2 < 21 then for i := 2 , i + 1 while i < 21 do up [ i ] := false end ;
begin if - 9 < 10 then for i := - 9 , i + 1 while i < 10 do down [ i ] := false end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
