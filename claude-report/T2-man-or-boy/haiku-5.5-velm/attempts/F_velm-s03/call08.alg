begin
integer procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ; value k ; integer k ; integer x1 , x2 , x3 , x4 , x5 ;
begin
integer procedure Bf ; begin k := k - 1 ; Bf := A ( k , Bf , x1 , x2 , x3 , x4 ) ; A := Bf end ;
if k <= 0 then A := x4 + x5 else Bf
end ;
integer r ;
r := A ( 1 , 2 , - 3 , 1 , - 1 , 4 ) ;
outstring ( 1 , "r\n" ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" )
end
