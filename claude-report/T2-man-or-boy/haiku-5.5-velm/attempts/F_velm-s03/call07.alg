begin
integer procedure P ( k , x1 , x2 ) ; value k ; integer k ; integer x1 , x2 ;
if k <= 0 then P := x2 else P := P ( k - 1 , x2 , x1 ) ;
integer r ;
r := P ( 1 , 10 , 20 ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := P ( 2 , 10 , 20 ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := P ( 3 , 10 , 20 ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" )
end
