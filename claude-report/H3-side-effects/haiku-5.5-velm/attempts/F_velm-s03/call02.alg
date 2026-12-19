begin
integer c , i ;
integer array w [ 1 : 8 ] ;
integer procedure F ( x ) ; value x ; integer x ;
begin c := c + 1 ; F := x * ( c + 3 ) end ;
integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer total ; total := 0 ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do total := total + e end ;
S := total
end ;
begin
w [ 1 ] := 10 ; w [ 2 ] := 6 ; w [ 3 ] := 1 ; w [ 4 ] := 6 ; w [ 5 ] := 10 ; w [ 6 ] := 2 ; w [ 7 ] := 4 ; w [ 8 ] := 5 ;
c := 0 ; i := 0 ;
outinteger ( 1 , S ( i , 1 , 6 , F ( i ) ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , S ( i , 1 , 6 , w [ i ] ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , S ( i , 1 , 6 , i * w [ i ] ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , w [ 1 ] + ( w [ 2 ] + ( w [ 3 ] + ( w [ 4 ] + ( w [ 5 ] + w [ 6 ] ) ) ) ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , i ) ; outstring ( 1 , "\n" )
end
end
