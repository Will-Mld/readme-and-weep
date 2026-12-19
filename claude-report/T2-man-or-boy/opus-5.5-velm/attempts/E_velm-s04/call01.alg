begin
real procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ;
value x1 , x2 , x3 , x4 , x5 ; real k , x1 , x2 , x3 , x4 , x5 ;
begin
real procedure B ;
begin
k := k - 1 ;
B := A := A ( k , B , x1 , x2 , x3 , x4 )
end ;
if k <= 0 then A := x4 + x5 else B
end ;
real i ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do
begin
outinteger ( 1 , A ( i , 2 , - 3 , 1 , - 1 , 4 ) ) ;
outstring ( 1 , "\n" )
end end ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do
outinteger ( 1 , A ( i , 1 , - 1 , - 1 , 1 , 0 ) ) end
end
