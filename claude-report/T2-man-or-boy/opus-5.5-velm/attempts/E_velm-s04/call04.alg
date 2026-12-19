begin
real procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ;
value x1 , x2 , x3 , x4 , x5 ; real k , x1 , x2 , x3 , x4 , x5 ;
begin
real procedure B ;
begin
outstring ( 1 , "B" ) ; outinteger ( 1 , k ) ;
k := k - 1 ;
outinteger ( 1 , k ) ;
B := A := A ( k , B , x1 , x2 , x3 , x4 )
end ;
outstring ( 1 , "A" ) ; outinteger ( 1 , k ) ;
if k < ( - 5 ) then stop ;
if k <= 0 then A := x4 + x5 else B
end ;
outinteger ( 1 , A ( 0 , 2 , - 3 , 1 , - 1 , 4 ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , A ( 1 , 2 , - 3 , 1 , - 1 , 4 ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , A ( 2 , 2 , - 3 , 1 , - 1 , 4 ) ) ; outstring ( 1 , "\n" )
end
