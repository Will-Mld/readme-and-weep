begin
integer procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ; value k ; integer k ; integer x1 , x2 , x3 , x4 , x5 ;
begin
integer procedure B ; begin outstring ( 1 , "in B\n" ) ; k := k - 1 ; outstring ( 1 , "k now\n" ) ; B := A ( k , B , x1 , x2 , x3 , x4 ) ; outstring ( 1 , "after\n" ) ; A := B end ;
if k <= 0 then A := x4 + x5 else B
end ;
integer r ;
outstring ( 1 , "go\n" ) ;
r := A ( 1 , 2 , - 3 , 1 , - 1 , 4 ) ;
outstring ( 1 , "r\n" ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" )
end
