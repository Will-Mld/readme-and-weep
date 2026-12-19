begin
integer i , j , k , n , r ;
array dummy [ 1 : 1 ] ;
integer array a [ 1 : 3 , 1 : 4 ] ;
integer array b [ 1 : 4 , 1 : 3 ] ;

real procedure Sum ( idx , lo , hi , term ) ;
value lo , hi ;
integer idx , lo , hi ;
real term ;
begin
real s ;
s := 0 ;
begin if lo < ( hi + 1 ) then for idx := lo , idx + 1 while idx < ( hi + 1 ) do
s := s + term end ;
Sum := s
end ;

begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do
begin
a [ i , j ] := i + j ;
b [ j , i ] := j - i
end end end ;

r := Sum ( i , 1 , 10 , i * i ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" ) ;

outreal ( 1 , Sum ( k , 1 , 100 , 1 / k ) ) ;
outstring ( 1 , "\n" ) ;

r := Sum ( i , 1 , 3 , Sum ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" ) ;

outreal ( 1 , Sum ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ) ;
outstring ( 1 , "\n" )
end
