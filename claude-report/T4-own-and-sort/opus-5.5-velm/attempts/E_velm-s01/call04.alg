begin real i ; Boolean b ; real array a [ 1 : 2 ] ;
b := 7 > 3 ;
if b then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do a [ i ] := i * i end ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do outinteger ( 1 , a [ i ] ) end ;
outinteger ( 1 , 17 % 5 ) ; outinteger ( 1 , ( - 17 ) % 5 ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 100 % ( 5 * 2 ) )
end
