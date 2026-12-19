begin
real i ;
real procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ;
value k ; real k , x1 , x2 , x3 , x4 , x5 ;
begin
real res ;
real procedure B ;
begin
real t ;
k := k - 1 ;
t := A ( k , B , x1 , x2 , x3 , x4 ) ;
res := t ;
B := t
end ;
real p , q ;
if k <= 0 then begin p := x5 ; q := x4 ; res := p + q end else p := B ;
A := res
end ;
begin if 0 < 11 then for i := 0 , i + 1 while i < 11 do
begin
outinteger ( 1 , A ( i , 2 , - 3 , 1 , - 1 , 4 ) ) ;
outstring ( 1 , "\n" )
end end
end
