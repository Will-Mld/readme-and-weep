begin
real i , j ; integer x ; real array a [ 1 : 4 ] ;
real procedure f ( n ) ; real n ;
begin f := n * ( n + 1 ) end ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do a [ i ] := f ( i ) end ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do outinteger ( 1 , a [ i ] ) end ;
outstring ( 1 , "\n" ) ;
if ( 7 % 2 ) = 3 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
outinteger ( 1 , ( - 7 ) % 2 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 2 * ( 7 % 2 ) ) ; outinteger ( 1 , 20 % ( 3 * 2 ) ) ;
outinteger ( 1 , 32002 * 32002 ) ; x := 7 / 2 ; outreal ( 1 , x ) ;
i := 3 ; j := i * ( - 1 ) ; outinteger ( 1 , j ) ; outinteger ( 1 , ( - 7 ) + 2 ) ;
outstring ( 1 , "\n" )
end
