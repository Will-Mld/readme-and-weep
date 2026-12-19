begin
integer i , j , k , n ;
array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;

real procedure Sum ( index , lo , hi , term ) ;
value lo , hi ;
integer index , lo , hi ;
real term ;
begin
real s ;
s := 0 ;
begin if lo < ( hi + 1 ) then for index := lo , index + 1 while index < ( hi + 1 ) do
s := s + term end ;
Sum := s
end ;

begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do
begin
a [ i , j ] := i + j ;
b [ j , i ] := j - i
end end end ;

outinteger ( 1 , entier ( Sum ( i , 1 , 10 , i * i ) + 0.5 ) ) ;
outstring ( 1 , "\n" ) ;

outreal ( 1 , Sum ( k , 1 , 100 , 1 / k ) ) ;
outstring ( 1 , "\n" ) ;

outinteger ( 1 , entier ( Sum ( i , 1 , 3 , Sum ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) + 0.5 ) ) ;
outstring ( 1 , "\n" ) ;

outreal ( 1 , Sum ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ) ;
outstring ( 1 , "\n" )
end
