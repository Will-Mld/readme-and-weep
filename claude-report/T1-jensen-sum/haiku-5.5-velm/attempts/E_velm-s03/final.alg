begin
integer i , j , n ;
integer array a [ 1 : 2 , 1 : 3 ] , b [ 1 : 3 , 1 : 2 ] ;
real procedure sum ( k , lo , hi , term ) ; value k , lo , hi , term ;

integer k , lo , hi ;
real term ;
begin
real s ;
s := 0 ;
begin if lo < hi then for k := lo , k + 1 while k < hi do s := s + term end ;
sum := s
end ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do
begin if 1 < 4 then for j := 1 , j + 1 while j < 4 do a [ i , j ] := i + j end end ;
begin if 1 < 4 then for j := 1 , j + 1 while j < 4 do
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do b [ j , i ] := j - i end end ;
outinteger ( 1 , entier ( sum ( i , 1 , 10 , i * i ) + 0.5 ) ) ;
outstring ( 1 , "\n" ) ;
outreal ( 1 , sum ( i , 1 , 100 , 1 / i ) ) ;
outstring ( 1 , "\n" ) ;
outinteger ( 1 , entier ( sum ( i , 1 , 3 , sum ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) + 0.5 ) ) ;
outstring ( 1 , "\n" ) ;
outreal ( 1 , sum ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ) ;
outstring ( 1 , "\n" ) ;
end
