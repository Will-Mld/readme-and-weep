begin
integer n , count ;

procedure place ( row , size ) ;

integer row , size ;
begin
integer c ;
if row > size then
count := count + 1
else
begin if 1 < size then for c := 1 , c + 1 while c < size do
if ! used [ c ] & ! up [ row + c ] & ! down [ row - c ] then
begin
used [ c ] := up [ row + c ] := down [ row - c ] := true ;
place ( row + 1 , size ) ;
used [ c ] := up [ row + c ] := down [ row - c ] := false
end end
end ;

Boolean array used [ 1 : 9 ] , up [ 2 : 19 ] , down [ - 9 : 8 ] ;

begin if 1 < 10 then for n := 1 , n + 1 while n < 10 do used [ n ] := false end ;
begin if 2 < 20 then for n := 2 , n + 1 while n < 20 do up [ n ] := false end ;
begin if - 9 < 9 then for n := - 9 , n + 1 while n < 9 do down [ n ] := false end ;

begin if 1 < 10 then for n := 1 , n + 1 while n < 10 do
begin
count := 0 ;
place ( 1 , n ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
