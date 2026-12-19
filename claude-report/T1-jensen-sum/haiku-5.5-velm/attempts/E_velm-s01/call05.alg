begin
real procedure sum ( k , lo , hi , term ) ;
value k , term ;
integer k , lo , hi ;
real term ;
begin
real s ;
s := 0.0 ;
begin if lo < hi then for k := lo , k + 1 while k < hi do s := s + term end ;
sum := s
end ;
integer i , j ;
real r ;
integer array a [ 1 : 2 , 1 : 3 ] ;
integer array b [ 1 : 3 , 1 : 2 ] ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do begin if 1 < 4 then for j := 1 , j + 1 while j < 4 do a [ i , j ] := i + j end end ;
begin if 1 < 4 then for j := 1 , j + 1 while j < 4 do begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do b [ j , i ] := j - i end end ;
r := sum ( i , 1 , 10 , 1.0 * ( i * i ) ) ;
outinteger ( 1 , entier ( r ) ) ; outstring ( 1 , "\n" ) ;
r := sum ( i , 1 , 100 , 1.0 / i ) ;
outreal ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := sum ( i , 1 , 3 , sum ( j , 1 , 4 , 1.0 * ( a [ i , j ] * b [ j , i ] ) ) ) ;
outinteger ( 1 , entier ( r ) ) ; outstring ( 1 , "\n" ) ;
r := sum ( i , 1 , 50 , 1.0 / ( i * ( i + 1 ) ) ) ;
outreal ( 1 , r ) ; outstring ( 1 , "\n" )
end
