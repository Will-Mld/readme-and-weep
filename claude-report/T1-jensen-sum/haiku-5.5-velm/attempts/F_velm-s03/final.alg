begin
integer i , j , k , n ;
integer array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;
real procedure Sum ( i , lo , hi , f ) ; value lo , hi ; integer i , lo , hi ; real f ;
begin real s ; s := 0 ; begin if lo < ( hi + 1 ) then for i := lo , i + 1 while i < ( hi + 1 ) do s := s + f end ; Sum := s end ;
real r1 , r2 , r3 , r4 ;
r1 := Sum ( i , 1 , 10 , i * i ) ;
r2 := Sum ( k , 1 , 100 , 1 / k ) ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do a [ i , j ] := i + j end end ;
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do b [ j , i ] := j - i end end ;
r3 := Sum ( i , 1 , 3 , Sum ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) ;
r4 := Sum ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ;
outreal ( 1 , r1 ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , r2 ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , r3 ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , r4 ) ; outstring ( 1 , "\n" )
end
