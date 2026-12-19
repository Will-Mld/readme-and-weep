begin
real procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ; value k , x1 , x2 , x3 , x4 , x5 ;
real k , x1 , x2 , x3 , x4 , x5 ;
begin
real m ;
real procedure B ;
begin
m := m - 1 ;
fault ( "B m=" , m ) ;
B := A ( m , B , x1 , x2 , x3 , x4 ) ;
A := B
end ;
m := k ;
fault ( "A m=" , m ) ;
if m <= 0 then A := x4 + x5 else A := B
end ;
outinteger ( 1 , A ( 1 , 2 , - 3 , 1 , - 1 , 4 ) ) ; outstring ( 1 , "\n" )
end
