begin
integer procedure A ( k ) ; value k ; integer k ;
begin
integer procedure B ; begin k := k - 1 ; B := A ( k ) end ;
if k <= 0 then A := 5 else begin B ; A := B end
end ;
integer r ;
r := A ( 1 ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" )
end
