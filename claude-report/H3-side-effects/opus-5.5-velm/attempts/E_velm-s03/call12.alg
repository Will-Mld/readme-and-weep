begin Boolean a , b ; real x ; Boolean array w [ 0 : 8 ] ;
a := 7 ; b := 2 ; x := 7 ; outinteger ( 1 , a % b ) ; outreal ( 1 , a / b ) ; outreal ( 1 , x / b ) ; a := 3.6 ; x := 3.6 ; outinteger ( 1 , a ) ; outreal ( 1 , x ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 8 then for a := 1 , a + 1 while a < 8 do w [ a ] := a * a end ;
begin if 1 < 8 then for a := 1 , a + 1 while a < 8 do outinteger ( 1 , w [ a ] ) end ;
begin if 1 < 8 then for a := 1 , a + 2 while a < 8 do outinteger ( 1 , a ) end ;
outinteger ( 1 , ( 0 - 7 ) % 2 ) ; outinteger ( 1 , 7 - ( ( 7 % 2 ) * 2 ) )
end
