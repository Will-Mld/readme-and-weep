begin integer a ; real b ; a := 7 / 2 ; b := 7 / 2 ; outreal ( 1 , a ) ; outreal ( 1 , b ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 5 then for a := 1 , a + 2 while a < 5 do outreal ( 1 , a ) end ; outstring ( 1 , "\n" ) ; a := 0 ;
for a := a + 1 while a < 4 do outreal ( 1 , a ) ; outstring ( 1 , "\n" ) ; outreal ( 1 , 7 % 2 ) ; outreal ( 1 , 0 - ( 7 % 2 ) ) ; outreal ( 1 , ( 0 - 7 ) % 2 ) ; outreal ( 1 , 2 ^ 3 ) ; outreal ( 1 , 2 + ( 3 * 4 ) ) ; outreal ( 1 , 10 - ( 3 - 2 ) ) ;
goto L ; outreal ( 1 , 99 ) ; L : outreal ( 1 , 7 ) end
