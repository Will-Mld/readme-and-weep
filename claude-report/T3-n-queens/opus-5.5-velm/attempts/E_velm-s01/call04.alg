begin
real i ; integer b ; real array a [ 1 : 4 ] ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 3 > 1 then for i := 3 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 1 then for i := 1 , i + 1 while i < 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 6 then for i := 1 , i + 2 while i < 6 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
b := true ; if b then outstring ( 1 , "T" ) else outstring ( 1 , "F" ) ;
b := ! b ; if b then outstring ( 1 , "T" ) else outstring ( 1 , "F" ) ;
outstring ( 1 , "\n" ) ;
outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 17 % 5 ) ; outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outstring ( 1 , "\n" ) ;
a [ 1 ] := 7 ; a [ 5 ] := 9 ; outinteger ( 1 , a [ 1 ] ) ; outinteger ( 1 , a [ 5 ] )
end
