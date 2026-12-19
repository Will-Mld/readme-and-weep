begin integer i ;
real procedure S ( k , lo , hi , t ) ; value lo , hi ; integer k , lo , hi ; real t ;
begin real s ; s := 0 ;
begin if lo < hi then for k := lo , k + 1 while k < hi do s := s + t end ;
S := s end ;
outreal ( 1 , S ( i , 1 , 10 , i * i ) )
end
