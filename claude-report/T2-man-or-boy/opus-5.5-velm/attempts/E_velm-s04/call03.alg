begin
real i , j ;
real procedure f ( k , x ) ; value x ; real k , x ;
begin
k := k - 1 ; outinteger ( 1 , k ) ; outinteger ( 1 , x ) ; j := j + 1 ; outinteger ( 1 , x ) ; f := k + x
end ;
real procedure g ; begin j := j + 10 ; g := j end ;
j := 1 ; i := 5 ;
outinteger ( 1 , f ( i , j ) ) ; outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , f ( i , g ) ) ; outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
g ; outinteger ( 1 , j ) ; outstring ( 1 , "\n" ) ;
if i <= 0 then outinteger ( 1 , 111 ) else outinteger ( 1 , 222 ) ;
if i > 0 then outinteger ( 1 , 111 ) else outinteger ( 1 , 222 ) ;
begin if 0 < 3 then for i := 0 , i + 1 while i < 3 do outinteger ( 1 , i ) end ;
outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 7 % 2 )
end
