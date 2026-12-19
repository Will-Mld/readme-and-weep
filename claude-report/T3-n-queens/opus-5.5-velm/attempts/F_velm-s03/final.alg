begin
integer n , count ;
Boolean array col [ 1 : 10 ] , da [ 2 : 20 ] , db [ - 9 : 9 ] ;
procedure place ( r ) ; value r ; integer r ;
begin
integer c ;
if r > n then count := count + 1
else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
if col [ c ] & da [ r + c ] & db [ r - c ] then
begin
col [ c ] := da [ r + c ] := db [ r - c ] := false ;
place ( r + 1 ) ;
col [ c ] := da [ r + c ] := db [ r - c ] := true
end end
end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do col [ n ] := true end ;
begin if 2 < 21 then for n := 2 , n + 1 while n < 21 do da [ n ] := true end ;
begin if - 9 < 10 then for n := - 9 , n + 1 while n < 10 do db [ n ] := true end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
