begin
real i ; integer r ;
integer procedure sum ( k , lo , hi , x ) ; value k , lo , hi , x ;
string lo , hi ; real k , lo , hi ; integer x ;
begin integer s ;
s := 0 ;
begin if lo < hi then for k := lo , k + 1 while k < hi do s := s + x end ;
sum := s
end ;
r := sum ( i , 1 , 3 , i * i ) ;
outreal ( 1 , r )
end
