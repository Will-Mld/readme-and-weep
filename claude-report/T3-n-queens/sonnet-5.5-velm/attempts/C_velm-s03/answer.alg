begin
integer n , count , k ;
Boolean array col [ 1 : 10 ] ;
Boolean array up [ 2 : 20 ] ;
Boolean array down [ - 9 : 9 ] ;

procedure place ( r ) ; value r ; integer r ;
begin
integer c ;
if r = ( n + 1 ) then
count := count + 1
else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
if ! col [ c ] & ! up [ r + c ] & ! down [ r - c ] then
begin
col [ c ] := true ;
up [ r + c ] := true ;
down [ r - c ] := true ;
place ( r + 1 ) ;
col [ c ] := false ;
up [ r + c ] := false ;
down [ r - c ] := false
end end
end ;

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do col [ k ] := false end ;
begin if 2 < 21 then for k := 2 , k + 1 while k < 21 do up [ k ] := false end ;
begin if - 9 < 10 then for k := - 9 , k + 1 while k < 10 do down [ k ] := false end ;

begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
