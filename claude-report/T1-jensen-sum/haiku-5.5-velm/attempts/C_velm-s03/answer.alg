begin
real procedure Summ ( ix , lo , hi , term ) ;
value lo , hi ;
integer ix , lo , hi ;
real term ;
begin real res ;
res := 0 ;
begin if lo < ( hi + 1 ) then for ix := lo , ix + 1 while ix < ( hi + 1 ) do res := res + term end ;
Summ := res
end ;
integer i , j , k , n ;
integer array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do a [ i , j ] := i + j end end ;
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do b [ j , i ] := j - i end end ;
outinteger ( 1 , entier ( Summ ( i , 1 , 10 , i * i ) + 0.5 ) ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , Summ ( k , 1 , 100 , 1.0 / k ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , entier ( Summ ( i , 1 , 3 , Summ ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) + 0.5 ) ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , Summ ( n , 1 , 50 , 1.0 / ( n * ( n + 1 ) ) ) ) ; outstring ( 1 , "\n" )
end
