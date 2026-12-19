begin
integer r , u , v , a ;
r := 2024 ;
begin if 1 < 10 then for u := 1 , u + 1 while u < 10 do
begin if 1 < 10 then for v := 1 , v + 1 while v < 10 do
begin
if u != v then
begin
r := ( 75 * r ) + 74 ;
r := r - ( ( r % 65537 ) * 65537 ) ;
a := r - ( ( r % 5 ) * 5 ) ;
if u <= 2 then begin outinteger ( 1 , r ) end ;
if a < 2 then
begin outinteger ( 1 , u ) ; outinteger ( 1 , v ) ; outinteger ( 1 , ( r - ( ( r % 17 ) * 17 ) ) + 1 ) ; outstring ( 1 , "\n" ) end
end
end end end ;
outinteger ( 1 , 7 % 2 ) ; outinteger ( 1 , 8 % 3 ) ; outinteger ( 1 , 11 % 3 ) ; outinteger ( 1 , 5 % 5 ) ; outinteger ( 1 , 4 % 5 )
end
