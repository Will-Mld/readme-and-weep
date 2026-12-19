begin real i , j ; real array w [ 1 : 2 ] ;
real procedure P ( x , y ) ; value x , y ; real x , y ; begin i := i + 1 ; P := x * ( 10 + y ) end ;
procedure Q ( x , y ) ; value x , y ; real x , y ; begin real t ; t := x ; x := y ; y := t end ;
procedure R ( x ) ; real x ; begin x := x + 1 ; outinteger ( 1 , x ) end ;
i := 3 ; outinteger ( 1 , P ( i , i ) ) ; outinteger ( 1 , P ( i , i + 1 ) ) ; outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , 20 - ( 3 - 4 ) ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 24 % ( 4 % 2 ) ) ; outinteger ( 1 , 24 % ( 4 * 2 ) ) ; outinteger ( 1 , 10 - ( 2 * ( 3 + 1 ) ) ) ; outstring ( 1 , "\n" ) ;
w [ 1 ] := 2 ; w [ 2 ] := 3 ; w [ 3 ] := 1 ;
i := 1 ; Q ( i , w [ i ] ) ; outinteger ( 1 , i ) ; outinteger ( 1 , w [ 1 ] ) ; outinteger ( 1 , w [ 2 ] ) ; outstring ( 1 , "\n" ) ;
i := 5 ; R ( i ) ; outinteger ( 1 , i )
end
