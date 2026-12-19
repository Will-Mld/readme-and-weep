begin
integer procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ; value k ; integer k ; integer x1 , x2 , x3 , x4 , x5 ;
begin
integer procedure B ; begin k := k - 1 ; outstring ( 1 , "B sets k\n" ) ; B := A ( k , B , x1 , x2 , x3 , x4 ) ; A := B end ;
outstring ( 1 , "A k=" ) ; outinteger ( 1 , k ) ; outstring ( 1 , "\n" ) ;
if k <= 0 then A := x4 + x5 else B
end ;
integer r ;
r := A ( 1 , 2 , - 3 , 1 , - 1 , 4 ) ;
outstring ( 1 , "r\n" ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" )
end
