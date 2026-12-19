begin
real procedure Summ ( lo , hi , term , idx ) ;
value lo , hi ;
integer lo , hi , idx ;
string term ;
begin real s ;
s := 0 ;
begin if lo < ( hi + 1 ) then for idx := lo , idx + 1 while idx < ( hi + 1 ) do s := s + term end ;
Summ := s
end ;
integer i , j , k , n ;
integer array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;
real r1 , r2 , r3 , r4 ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do a [ i , j ] := i + j end end ;
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do b [ j , i ] := j - i end end ;
r1 := Summ ( 1 , 10 , i * i , i ) ;
r2 := Summ ( 1 , 100 , 1 / k , k ) ;
r3 := Summ ( 1 , 3 , Summ ( 1 , 4 , a [ i , j ] * b [ j , i ] , j ) , i ) ;
r4 := Summ ( 1 , 50 , 1 / ( n * ( n + 1 ) ) , n ) ;
outreal ( 1 , r1 ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , r2 ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , r3 ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , r4 ) ; outstring ( 1 , "\n" )
end
