begin
integer procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ;
value k ; integer k , x1 , x2 , x3 , x4 , x5 ;
begin
integer t ;
integer procedure B ;
begin
k := k - 1 ;
B := A := A ( k , B , x1 , x2 , x3 , x4 )
end ;
if k <= 0 then begin t := x4 ; A := t + x5 end else B
end ;
integer i ;
begin if 0 < 11 then for i := 0 , i + 1 while i < 11 do
begin
outinteger ( 1 , A ( i , 2 , - 3 , 1 , - 1 , 4 ) ) ; outstring ( 1 , "\n" )
end end ;
begin if 0 < 11 then for i := 0 , i + 1 while i < 11 do outinteger ( 1 , A ( i , 1 , - 1 , - 1 , 1 , 0 ) ) end
end
