begin
integer procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ;
value k ;
integer k , x1 , x2 , x3 , x4 , x5 ;
begin
integer procedure B ;
begin
k := k - 1 ;
B := A ( k , B , x1 , x2 , x3 , x4 )
end ;
if k <= 0 then A := x4 + x5 else A := B
end ;
integer i , r ;
begin if 0 < 11 then for i := 0 , i + 1 while i < 11 do
begin
r := A ( i , 2 , - 3 , 1 , - 1 , 4 ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" )
end end
end
