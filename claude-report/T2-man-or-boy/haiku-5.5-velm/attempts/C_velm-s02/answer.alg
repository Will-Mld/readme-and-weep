begin
integer procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ;
value k ;
integer k , x1 , x2 , x3 , x4 , x5 ;
begin
integer procedure B ;
begin integer r ; k := k - 1 ; r := A ( k , B , x1 , x2 , x3 , x4 ) ; B := r ; A := r end ;
if k <= 0 then A := x4 + x5 else A := B
end ;
integer n ;
begin if 0 < 11 then for n := 0 , n + 1 while n < 11 do
begin
outinteger ( 1 , A ( n , 2 , - 3 , 1 , - 1 , 4 ) ) ;
outstring ( 1 , "\n" )
end end
end
