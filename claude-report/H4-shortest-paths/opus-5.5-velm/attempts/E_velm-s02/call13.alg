begin
integer r , u , v , a , t ;
r := 2024 ; t := 0 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
if u != v then
begin
t := t + 1 ;
r := ( 75 * r ) + 74 ;
r := r - ( ( r % 65537 ) * 65537 ) ;
a := r - ( ( r % 5 ) * 5 ) ;
if a < 2 then
begin outinteger ( 1 , u ) ; outinteger ( 1 , v ) ; a := r - ( ( r % 17 ) * 17 ) ; outinteger ( 1 , a + 1 ) ; outinteger ( 1 , ( ( a + 1 ) * ( a + 1 ) ) + ( ( 3 * u ) + v ) ) ; outstring ( 1 , "\n" ) end
end
end end end ;
outinteger ( 1 , t ) ; outinteger ( 1 , r )
end
