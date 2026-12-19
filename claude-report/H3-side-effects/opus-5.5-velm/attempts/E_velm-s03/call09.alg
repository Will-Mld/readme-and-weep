begin real i , a ; real array w [ 1 : 2 ] ; real array z [ 0 : 8 ] ;
procedure show ; begin outinteger ( 1 , i ) ; outinteger ( 1 , a ) end ;
procedure Q ( x , y ) ; real x , y ; begin real a ; a := x ; x := y ; y := a end ;
procedure T ; begin real i ; i := 77 ; show end ;
real procedure G ( x ) ; real x ; begin real i ; i := 50 ; G := x end ;
a := 8 ; i := 4 ; T ; outinteger ( 1 , G ( i ) ) ; outstring ( 1 , "\n" ) ;
z [ 3 ] := 5 ; z [ 5 ] := 1 ; i := 3 ; Q ( i , z [ i ] ) ; outinteger ( 1 , i ) ; outinteger ( 1 , z [ 3 ] ) ; outinteger ( 1 , z [ 5 ] ) ; outstring ( 1 , "\n" ) ;
if ( 2 + 3 ) <= 5 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if 4 <= ( 3 + 2 ) then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
outinteger ( 1 , ( 0 - 7 ) % 2 ) ; outinteger ( 1 , ( - 3 ) + 5 ) ;
w [ 2 ] := 1 ; outinteger ( 1 , w [ 2 ] ) ; w [ 1 ] := 1 ; outinteger ( 1 , w [ 1 ] ) ; w [ 3 ] := 1 ; outinteger ( 1 , w [ 3 ] )
end
