begin
integer procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ; value k ; integer k ; integer x1 , x2 , x3 , x4 , x5 ;
begin
integer procedure B ; B := 7 ; A := B ;
outstring ( 1 , "in A\n" ) ;
if k <= 0 then A := x4 + x5 else B
end ;
integer r ;
r := A ( 1 , 2 , - 3 , 1 , - 1 , 4 ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" )
end
