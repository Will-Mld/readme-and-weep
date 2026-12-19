begin
real i , j , k , n ;
real array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;

integer procedure sum ( k , l , u , t ) ;
value l , u ;
real k , l , u ;
integer t ;
begin
integer s ;
s := 0 ;
begin if l < ( u + 1 ) then for k := l , k + 1 while k < ( u + 1 ) do s := s + t end ;
sum := s
end ;

begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do
begin
a [ i , j ] := i + j ;
b [ j , i ] := j - i
end end end ;

outreal ( 1 , sum ( i , 1 , 10 , i * i ) ) ;
outstring ( 1 , "\n" ) ;
outreal ( 1 , sum ( k , 1 , 100 , 1 / k ) ) ;
outstring ( 1 , "\n" ) ;
outreal ( 1 , sum ( i , 1 , 3 , sum ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) ) ;
outstring ( 1 , "\n" ) ;
outreal ( 1 , sum ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ) ;
outstring ( 1 , "\n" )
end
