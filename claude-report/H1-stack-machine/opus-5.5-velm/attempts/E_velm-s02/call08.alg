begin
real array a [ 0 : 4 ] ; real i ;
integer t ;
i := ( - 7 ) - ( ( ( - 7 ) % 3 ) * 3 ) ; outinteger ( 1 , i ) ;
i := ( - 7 ) % 3 ; outinteger ( 1 , i ) ;
i := 0 ; if i = 0 then outstring ( 1 , "z" ) else outstring ( 1 , "n" ) ;
if ( - 1 ) < 0 then outstring ( 1 , "z" ) else outstring ( 1 , "n" ) ;
if 3 < 3 then outstring ( 1 , "bad" ) else outstring ( 1 , "ok" ) ;
if 2 != 2 then outstring ( 1 , "bad" ) else outstring ( 1 , "ok" ) ;
t := true ; if t then outstring ( 1 , "T" ) else outstring ( 1 , "F" ) ;
if 1 = 1 then if 1 = 2 then outstring ( 1 , "x" ) else outstring ( 1 , "y" ) ;
i := 70000 * 20000 ; outinteger ( 1 , i ) ;
i := 1999999999 % 10 ; outinteger ( 1 , i )
end
