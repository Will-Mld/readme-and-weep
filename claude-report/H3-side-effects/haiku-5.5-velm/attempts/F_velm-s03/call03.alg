begin
integer c , i ;
integer procedure F ( x ) ; value x ; integer x ;
begin c := c + 1 ; F := x * ( c + 3 ) end ;
begin
c := 0 ; i := 2 ;
outinteger ( 1 , F ( i ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , F ( 3 ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , F ( i ) + F ( i ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" )
end
end
