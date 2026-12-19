begin
real n , count , row , k ;
real array cols [ 1 : 9 ] , up [ 2 : 19 ] , down [ - 9 : 8 ] ;

procedure place ;
begin
real c ;
if row > n then
count := count + 1
else
begin if 1 < n then for c := 1 , c + 1 while c < n do
if ( cols [ c ] + ( up [ row + c ] + down [ row - c ] ) ) = 0 then
begin
cols [ c ] := 1 ;
up [ row + c ] := 1 ;
down [ row - c ] := 1 ;
row := row + 1 ;
place ;
row := row - 1 ;
cols [ c ] := 0 ;
up [ row + c ] := 0 ;
down [ row - c ] := 0
end end
end ;

begin if 1 < 10 then for k := 1 , k + 1 while k < 10 do cols [ k ] := 0 end ;
begin if 2 < 20 then for k := 2 , k + 1 while k < 20 do up [ k ] := 0 end ;
begin if - 9 < 9 then for k := - 9 , k + 1 while k < 9 do down [ k ] := 0 end ;

begin if 1 < 10 then for n := 1 , n + 1 while n < 10 do
begin
count := 0 ;
row := 1 ;
place ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
