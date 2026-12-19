begin
integer i , c ; integer array w [ 1 : 7 ] ;
begin if 1 < 7 then for i := 1 , i + 2 while i < 7 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 8 then for i := 1 , i + 2 while i < 8 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 3 > 1 then for i := 3 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
i := 0 ; for i := i + 1 while i <= 3 do outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , 17 % 5 ) ; outinteger ( 1 , ( - 17 ) % 5 ) ; outinteger ( 1 , ( - 17 ) % 5 ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 3 * ( 4 - 5 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 10 - ( 3 + 2 ) ) ; outinteger ( 1 , 2 * ( 9 % 4 ) ) ; outinteger ( 1 , 2 ^ ( 3 ^ 2 ) ) ; outinteger ( 1 , 2 - ( 3 * ( 4 + 1 ) ) ) ; outstring ( 1 , "\n" ) ;
w [ 1 ] := 11 ; w [ 8 ] := 88 ; outinteger ( 1 , w [ 1 ] ) ; outinteger ( 1 , w [ 8 ] ) ; outstring ( 1 , "\n" ) ;
if 3 <= 3 then outstring ( 1 , "le " ) else outstring ( 1 , "notle " ) ; if 2 < 3 then outstring ( 1 , "lt " ) else outstring ( 1 , "notlt " ) ;
if 3 > 2 then outstring ( 1 , "gt " ) else outstring ( 1 , "notgt " ) ; if 3 = 3 then outstring ( 1 , "eq " ) else outstring ( 1 , "noteq " )
end
