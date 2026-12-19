begin
integer i ;
real procedure sum ( k , lo , hi , t ) ;
value k , t ; integer k , lo , hi ; real t ;
begin
real s ;
s := 0 ;
begin if lo < ( hi + 1 ) then for k := lo , k + 1 while k < ( hi + 1 ) do s := s + t end ;
sum := s
end ;
outreal ( 1 , sum ( i , 1 , 10 , i * i ) )
end
