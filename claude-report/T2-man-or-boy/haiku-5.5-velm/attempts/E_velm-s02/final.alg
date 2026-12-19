begin
integer procedure A ( kk , x1 , x2 , x3 , x4 , x5 ) ; value kk , x1 , x2 , x3 , x4 , x5 ;
integer kk , x1 , x2 , x3 , x4 , x5 ;
begin
integer k ;
integer procedure B ;
begin
k := k - 1 ;
B := A ( k , B , x1 , x2 , x3 , x4 )
end ;
k := kk ;
if k <= 0 then A := x4 + x5 else A := B
end ;
integer i ;
begin if 0 < 11 then for i := 0 , i + 1 while i < 11 do
begin
outinteger ( 1 , A ( i , 2 , - 3 , 1 , - 1 , 4 ) ) ; outstring ( 1 , "\n" )
end end
end
