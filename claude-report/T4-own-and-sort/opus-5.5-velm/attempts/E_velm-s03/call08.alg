begin integer i ; real x ; integer array a [ 1 : 2 ] ;
x := 7 / 2 ; outreal ( 1 , x ) ; i := 7 / 2 ; outinteger ( 1 , i ) ; outreal ( 1 , 7 / 2 ) ; i := 7 ; outinteger ( 1 , i % 2 ) ; outstring ( 1 , "\n" ) ;
begin if 5 > 1 then for i := 5 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 3 < 3 then for i := 3 , i + 1 while i < 3 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
i := 1 ; for i := i while i < 5 do begin outinteger ( 1 , i ) ; i := i + 1 ; if i > 8 then stop end ; outstring ( 1 , "after\n" ) ;
outinteger ( 1 , 25173 * 65535 ) ; outinteger ( 1 , 25173 * ( 30000 + 13849 ) ) ; outinteger ( 1 , 8 - ( 2 + 1 ) ) ; outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 2 * ( 3 - 4 ) ) ; outinteger ( 1 , ( 2 * 3 ) - 4 ) ;
outinteger ( 1 , 20 - ( 2 * ( 3 - 1 ) ) )
end
