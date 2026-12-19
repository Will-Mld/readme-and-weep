begin
real n , count ;
array col [ 1 : 9 ] , up [ 2 : 19 ] , down [ - 9 : 8 ] ;
real i ;

procedure place ( row , size ) ;

real row , size ;
begin
real c ;
begin if 1 < size then for c := 1 , c + 1 while c < size do
if col [ c ] = 0 then
begin
if up [ row + c ] = 0 then
begin
if down [ row - c ] = 0 then
begin
if row = size then
count := count + 1
else
begin
col [ c ] := 1 ;
up [ row + c ] := 1 ;
down [ row - c ] := 1 ;
place ( row + 1 , size ) ;
col [ c ] := 0 ;
up [ row + c ] := 0 ;
down [ row - c ] := 0
end
end
end
end end
end ;

begin if 1 < 10 then for i := 1 , i + 1 while i < 10 do col [ i ] := 0 end ;
begin if 2 < 20 then for i := 2 , i + 1 while i < 20 do up [ i ] := 0 end ;
begin if - 9 < 9 then for i := - 9 , i + 1 while i < 9 do down [ i ] := 0 end ;

begin if 1 < 10 then for n := 1 , n + 1 while n < 10 do
begin
count := 0 ;
place ( 1 , n ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
