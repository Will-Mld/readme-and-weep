begin
real procedure Sigma ( q , lo , hi , ex ) ; value lo , hi ; integer q , lo , hi ; real ex ;
begin real acc ;
acc := 0 ;
begin if lo < ( hi + 1 ) then for q := lo , q + 1 while q < ( hi + 1 ) do acc := acc + ex end ;
Sigma := acc
end ;
integer i , j , k , n ;
integer array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;
real s ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do a [ i , j ] := i + j end end ;
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do b [ j , i ] := j - i end end ;
s := Sigma ( i , 1 , 10 , i * i ) ;
outinteger ( 1 , entier ( s + 0.5 ) ) ; outstring ( 1 , "\n" ) ;
s := Sigma ( k , 1 , 100 , 1 / k ) ;
outreal ( 1 , s ) ; outstring ( 1 , "\n" ) ;
s := Sigma ( i , 1 , 3 , Sigma ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) ;
outinteger ( 1 , entier ( s + 0.5 ) ) ; outstring ( 1 , "\n" ) ;
s := Sigma ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ;
outreal ( 1 , s ) ; outstring ( 1 , "\n" )
end
