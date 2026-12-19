begin
integer procedure A ( k , x1 , x2 ) ; value k ; integer k ; integer x1 , x2 ;
begin
integer procedure B ; begin k := k - 1 ; B := A ( k , x1 , x2 ) end ;
if k <= 0 then A := x1 + x2 else begin B ; A := B end
end ;
integer r ;
r := A ( 1 , 7 , 8 ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" )
end
