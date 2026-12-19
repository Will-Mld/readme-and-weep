begin integer i ; real x ; Boolean b ; integer array a [ 1 : 2 ] ;
b := true ;
if b then outstring ( 1 , "lej true\n" ) else outstring ( 1 , "lej false\n" ) ;
x := 7 / 2 ; outreal ( 1 , x ) ; i := x ; outinteger ( 1 , i ) ; outinteger ( 1 , 7 % 2 ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ;
outinteger ( 1 , 17 % 5 ) ; outinteger ( 1 , ( - 17 ) % 5 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 100 % ( 5 * 2 ) )
end
