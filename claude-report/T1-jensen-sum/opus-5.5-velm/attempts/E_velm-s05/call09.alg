begin real i ; integer x ; Boolean b ; i := 7 / 2 ; x := 7 / 2 ; b := true ; outinteger ( 1 , i ) ; outreal ( 1 , i ) ; outinteger ( 1 , x ) ; outreal ( 1 , x ) ; if b then outstring ( 1 , "yes\n" ) else outstring ( 1 , "no\n" ) ;
begin if 1 < 5 then for i := 1 , i + 2 while i < 5 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 6 then for i := 1 , i + 2 while i < 6 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 5 > 1 then for i := 5 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 1 then for i := 1 , i + 1 while i < 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
outreal ( 1 , 10 - ( 3 - 2 ) ) ; outreal ( 1 , 2 + ( 3 * 4 ) ) ; outreal ( 1 , 1 / ( 2 * 4 ) ) ; outreal ( 1 , 1 / ( 2 * 3 ) ) end
