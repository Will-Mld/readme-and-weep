begin
integer c , i ;
integer procedure F ( x ) ; value x ; integer x ;
begin c := c + 1 ; F := x * ( c + 3 ) end ;
integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer total ;
total := 0 ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do total := total + e end ;
S := total
end ;
c := 0 ; i := 0 ;
outinteger ( 1 , S ( i , 1 , 3 , F ( i ) ) ) ; outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
c := 0 ; i := 0 ;
outinteger ( 1 , S ( i , 1 , 3 , F ( i ) + i ) ) ; outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
c := 0 ;
outinteger ( 1 , F ( 1 ) ) ; outinteger ( 1 , F ( 2 ) ) ; outinteger ( 1 , F ( 3 ) ) ; outinteger ( 1 , c ) ; outstring ( 1 , "\n" )
end
