begin
real procedure sumk ( k , lo , hi , term ) ; value k , lo , hi , term ;
string lo , hi ;
integer k , lo , hi ;
real term ;
begin
real s ;
s := 0 ;
begin if lo < hi then for k := lo , k + 1 while k < hi do s := s + term end ;
sumk := s
end ;
integer i , j , n ;
integer array a [ 1 : 2 , 1 : 3 ] , b [ 1 : 3 , 1 : 2 ] ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do
begin if 1 < 4 then for j := 1 , j + 1 while j < 4 do a [ i , j ] := i + j end end ;
begin if 1 < 4 then for j := 1 , j + 1 while j < 4 do
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do b [ j , i ] := j - i end end ;
outreal ( 1 , sumk ( i , 1 , 10 , i * i ) ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , sumk ( i , 1 , 100 , 1 / i ) ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , sumk ( i , 1 , 3 , sumk ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , sumk ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ) ; outstring ( 1 , "\n" )
end
