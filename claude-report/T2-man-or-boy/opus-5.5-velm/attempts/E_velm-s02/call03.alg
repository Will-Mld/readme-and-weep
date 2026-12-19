begin
integer i , j ;
integer procedure P ( a , b ) ; value b ; integer a , b ;
begin a := a + 1 ; i := i + 1 ; P := a * ( 100 + b ) end ;
integer procedure Q ( a , b ) ; value a , b ; integer a , b ;
begin i := i + 1 ; Q := a * ( 100 + b ) end ;
i := 5 ;
outinteger ( 1 , P ( i , i ) ) ; outstring ( 1 , "P\n" ) ;
i := 5 ;
outinteger ( 1 , Q ( i , i ) ) ; outstring ( 1 , "Q\n" ) ;
if 1 <= 0 then outstring ( 1 , "then\n" ) else outstring ( 1 , "else\n" ) ;
if 0 <= 0 then outstring ( 1 , "then\n" ) else outstring ( 1 , "else\n" ) ;
begin if 0 < 3 then for i := 0 , i + 1 while i < 3 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ;
outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , ( - 3 ) + 1 ) ; outinteger ( 1 , 7 % 2 ) ;
i := j := 4 ; outinteger ( 1 , i ) ; outinteger ( 1 , j )
end
