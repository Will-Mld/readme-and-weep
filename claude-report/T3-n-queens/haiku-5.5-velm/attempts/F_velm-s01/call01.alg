begin
integer n , count , k ;
integer array cols [ 0 : 20 ] , d1 [ 0 : 20 ] , d2 [ 0 : 20 ] ;

procedure place ( r ) ; value r ; integer r ;
begin integer c ;
if r = n then count := count + 1
else
begin if 0 < n then for c := 0 , c + 1 while c < n do
if cols [ c ] = 0 & d1 [ r + c ] = 0 & d2 [ r - ( c + n ) ] = 0 then
begin
cols [ c ] := 1 ; d1 [ r + c ] := 1 ; d2 [ r - ( c + n ) ] := 1 ;
place ( r + 1 ) ;
cols [ c ] := 0 ; d1 [ r + c ] := 0 ; d2 [ r - ( c + n ) ] := 0
end end
end ;

begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
begin if 0 < 21 then for k := 0 , k + 1 while k < 21 do
begin cols [ k ] := 0 ; d1 [ k ] := 0 ; d2 [ k ] := 0 end end ;
place ( 0 ) ;
outinteger ( 1 , n ) ; outinteger ( 1 , count ) ; outstring ( 1 , "\n" )
end end
end
