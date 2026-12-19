begin
integer n , count ;
integer array col [ 1 : 9 ] , up [ 2 : 19 ] , down [ - 9 : 8 ] ;

procedure place ( row ) ; value row ;
string row ;
integer row ;
begin
integer c ;
begin if 1 < n then for c := 1 , c + 1 while c < n do
if col [ c ] = 0 & up [ row + c ] = 0 & down [ row - c ] = 0 then
begin
col [ c ] := 1 ;
up [ row + c ] := 1 ;
down [ row - c ] := 1 ;
if row = n then count := count + 1 ;
if row < n then place ( row + 1 ) ;
col [ c ] := 0 ;
up [ row + c ] := 0 ;
down [ row - c ] := 0
end end
end ;

begin if 1 < 10 then for n := 1 , n + 1 while n < 10 do col [ n ] := 0 end ;
begin if 2 < 20 then for n := 2 , n + 1 while n < 20 do up [ n ] := 0 end ;
begin if - 9 < 9 then for n := - 9 , n + 1 while n < 9 do down [ n ] := 0 end ;

begin if 1 < 10 then for n := 1 , n + 1 while n < 10 do
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
