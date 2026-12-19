begin
integer i , j , k , n , r ;
array dummy [ 0 : 0 ] ;
integer array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;

real procedure total ( index , low , high , term ) ;
value low , high ;
integer index , low , high ; real term ;
begin
real s ;
s := 0 ;
begin if low < ( high + 1 ) then for index := low , index + 1 while index < ( high + 1 ) do
s := s + term end ;
total := s
end ;

begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do
begin
a [ i , j ] := i + j ;
b [ j , i ] := j - i
end end end ;

r := total ( i , 1 , 10 , i * i ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , total ( k , 1 , 100 , 1 / k ) ) ; outstring ( 1 , "\n" ) ;
r := total ( i , 1 , 3 , total ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , total ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ) ; outstring ( 1 , "\n" )
end
