begin
real i ; real array a [ 0 : 4 ] ;
begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do a [ i ] := i * i end ;
begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do outinteger ( 1 , a [ i ] ) end ;
outstring ( 1 , "\n" ) ;
outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 10 - ( 2 + 3 ) ) ; outinteger ( 1 , 100 % ( 10 % 5 ) ) ; outinteger ( 1 , 20 - ( 2 * 3 ) ) ; outinteger ( 1 , 2 * ( 3 - ( 4 * ( 5 + 1 ) ) ) ) ; outinteger ( 1 , ( - 3 ) + 5 ) ; outinteger ( 1 , ( - 3 ) - 5 ) ;
outinteger ( 1 , 17 % ( 5 * 5 ) ) ; outinteger ( 1 , 17 - ( ( 17 % 5 ) * 5 ) )
end
