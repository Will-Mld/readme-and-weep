begin integer i ; integer a ;
a := - 7 ;
outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , a % 2 ) ; outinteger ( 1 , ( 0 - 100 ) % 7 ) ; outinteger ( 1 , a - ( ( a % 3 ) * 3 ) ) ;
begin if 0 < 3 then for i := 0 , i + 1 while i < 3 do outinteger ( 1 , i ) end ;
begin if 0 < 0 then for i := 0 , i + 1 while i < 0 do outinteger ( 1 , 99 ) end ;
outstring ( 1 , "\n" )
end
