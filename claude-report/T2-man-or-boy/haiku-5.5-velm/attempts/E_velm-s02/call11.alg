begin
integer procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ;
value x1 , x2 , x3 , x4 , x5 ;
integer k , x1 , x2 , x3 , x4 , x5 ;
begin
integer procedure B ;
begin
outstring ( 1 , "B\n" ) ;
k := k - 1 ;
outinteger ( 1 , k ) ; outstring ( 1 , "\n" ) ;
B := A ( k , B , x1 , x2 , x3 , x4 ) ;
outstring ( 1 , "B done\n" )
end ;
if k <= 0 then A := x4 + x5 else A := B
end ;
outinteger ( 1 , A ( 1 , 2 , - 3 , 1 , - 1 , 4 ) ) ; outstring ( 1 , "\n" )
end
