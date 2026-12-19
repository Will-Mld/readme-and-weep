begin
integer n , i ;
integer procedure g ; begin n := n + 10 ; g := n end ;
integer procedure f ( a , b ) ; integer a , b ; f := a + ( 2 * b ) ;
integer procedure h ( x ) ; value x ; integer x ; begin x := x - 1 ; h := x end ;
n := 0 ; outinteger ( 1 , f ( g , g ) ) ; outinteger ( 1 , n ) ;
outinteger ( 1 , h ( n ) ) ; outinteger ( 1 , n ) ;
outinteger ( 1 , 10 - ( 3 - 2 ) )
end
