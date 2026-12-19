begin
real procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ; value k , x1 , x2 , x3 , x4 , x5 ;
real k , x1 , x2 , x3 , x4 , x5 ;
begin
real kv ;
real procedure B ;
begin
kv := kv - 1 ;
B := A ( kv , B , x1 , x2 , x3 , x4 ) ;
A := B
end ;
kv := k ;
if kv <= 0 then A := x4 + x5 else A := B
end ;
real n ;
begin if 0 < 10 then for n := 0 , n + 1 while n < 10 do
begin
outinteger ( 1 , A ( n , 2 , - 3 , 1 , - 1 , 4 ) ) ;
outstring ( 1 , "\n" )
end end
end
