begin
real procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ; value k , x1 , x2 , x3 , x4 , x5 ;
label k ;
real k , x1 , x2 , x3 , x4 , x5 ;
begin
real procedure B ;
begin
k := k - 1 ;
B := A ( k , B , x1 , x2 , x3 , x4 ) ;
A := B
end ;
if k <= 0 then A := x4 + x5 else A := B
end ;
outinteger ( 1 , A ( 0 , 2 , - 3 , 1 , - 1 , 4 ) ) ;
outstring ( 1 , "\n" ) ;
outinteger ( 1 , A ( 1 , 2 , - 3 , 1 , - 1 , 4 ) ) ;
outstring ( 1 , "\n" )
end
