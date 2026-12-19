begin real i ; integer b ; Boolean r ; real array a [ 1 : 2 ] ;
b := true ; if b then outstring ( 1 , "T\n" ) ; b := false ; if b then outstring ( 1 , "F?\n" ) ;
i := 7 ; r := i / 2 ; outreal ( 1 , r ) ; a [ 2 ] := 5 ; outinteger ( 1 , a [ 2 ] ) ;
outinteger ( 1 , 2 - ( 3 - 4 ) ) ; outinteger ( 1 , ( - 7 ) % 2 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 100 % ( 7 * 7 ) ) ; outinteger ( 1 , 100 - ( 100 % ( 7 * 7 ) ) ) ;
if 1 < 2 & 2 < 1 | 1 = 1 then outstring ( 1 , "ok\n" )
end
