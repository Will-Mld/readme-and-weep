begin integer n ;
integer procedure h ( x ) ; integer x ;
begin x := x - 1 ; outinteger ( 1 , n ) ; outinteger ( 1 , x ) ; n := 50 ; outinteger ( 1 , x ) ; h := x end ;
integer procedure f ( x ) ; value x ; integer x ;
begin n := n + 1 ; f := x + x end ;
integer procedure g ; begin n := n + 10 ; g := n end ;
n := 5 ; outinteger ( 1 , h ( n ) ) ; outinteger ( 1 , n ) ; outstring ( 1 , "\n" ) ;
n := 0 ; outinteger ( 1 , f ( g ) ) ; outinteger ( 1 , n ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , f ( n ) ) ; outinteger ( 1 , n ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , h ( 7 ) ) ; outstring ( 1 , "\n" ) ;
n := 5 ; outinteger ( 1 , h ( n + 0 ) ) ; outinteger ( 1 , n )
end
