begin
integer n , count ;
Boolean array col [ 1 : 9 ] , up [ 2 : 19 ] , down [ - 9 : 8 ] ;
integer i ;

procedure place ( r ) ; integer r ;
begin
integer c ;
if r > n then count := count + 1
else
begin if 1 < n then for c := 1 , c + 1 while c < n do
if col [ c ] & up [ r + c ] & down [ r - c ] then
begin
col [ c ] := up [ r + c ] := down [ r - c ] := false ;
place ( r + 1 ) ;
col [ c ] := up [ r + c ] := down [ r - c ] := true
end end
end ;

begin if 1 < 10 then for i := 1 , i + 1 while i < 10 do col [ i ] := true end ;
begin if 2 < 20 then for i := 2 , i + 1 while i < 20 do up [ i ] := true end ;
begin if - 9 < 9 then for i := - 9 , i + 1 while i < 9 do down [ i ] := true end ;
begin if 1 < 10 then for n := 1 , n + 1 while n < 10 do
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
