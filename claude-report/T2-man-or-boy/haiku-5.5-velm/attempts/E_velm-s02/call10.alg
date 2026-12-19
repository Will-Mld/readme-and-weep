begin
integer procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ;
value x1 , x2 , x3 , x4 , x5 ;
integer k , x1 , x2 , x3 , x4 , x5 ;
begin
integer procedure B ;
begin
k := k - 1 ;
B := A ( k , B , x1 , x2 , x3 , x4 )
end ;
if k <= 0 then A := x4 + x5 else A := B
end ;
outstring ( 1 , "start\n" ) ;
outinteger ( 1 , A ( 0 , 2 , - 3 , 1 , - 1 , 4 ) ) ; outstring ( 1 , "\n" )
end
