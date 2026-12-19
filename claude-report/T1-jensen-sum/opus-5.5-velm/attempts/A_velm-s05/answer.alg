begin
real i , j , k , n , r ;
real array a [ 1 : 2 , 1 : 3 ] ;
real array b [ 1 : 3 , 1 : 2 ] ;

Boolean procedure sum ( x , lo , hi , term ) ;
value x , term ;
real x , lo , hi ;
Boolean term ;
begin
Boolean s ;
s := 0 ;
begin if lo < hi then for x := lo , x + 1 while x < hi do
s := s + term end ;
sum := s
end ;

begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do
begin if 1 < 4 then for j := 1 , j + 1 while j < 4 do
begin
a [ i , j ] := i + j ;
b [ j , i ] := j - i
end end end ;

r := sum ( i , 1 , 10 , i * i ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" ) ;

outreal ( 1 , sum ( k , 1 , 100 , 1 / k ) ) ;
outstring ( 1 , "\n" ) ;

r := sum ( i , 1 , 3 , sum ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" ) ;

outreal ( 1 , sum ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ) ;
outstring ( 1 , "\n" )
end
