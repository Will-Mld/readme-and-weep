begin
integer i , j , k ; real x ; integer array a [ 1 : 2 , 0 : 1 ] ;
integer procedure f ( n ) ; integer n ;
begin n := n + 1 ; f := n end ;
x := 7 / 2 ; outreal ( 1 , x ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do outinteger ( 1 , i ) end ; outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
begin if 5 > 1 then for i := 5 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 1 then for i := 1 , i + 1 while i < 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
for i := 4 , 7 , 9 do outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
i := 0 ; for i := i + 1 while i < 5 do outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
for i := 1 , 2 , 3 do for j := 0 , 1 , 2 do a [ i , j ] := ( 10 * i ) + j ;
for i := 1 , 2 , 3 do for j := 0 , 1 , 2 do outinteger ( 1 , a [ i , j ] ) ; outstring ( 1 , "\n" ) ;
j := 5 ; k := f ( j ) ; outinteger ( 1 , j ) ; outinteger ( 1 , k ) ; outstring ( 1 , "\n" ) ;
i := 17 ; j := 5 ; k := i % j ; outinteger ( 1 , k ) ; outinteger ( 1 , i - ( j * k ) ) ; outinteger ( 1 , ( 0 - 17 ) % 5 ) ; outstring ( 1 , "\n" ) ;
i := 1 ; j := i := i + 1 ; outinteger ( 1 , i ) ; outinteger ( 1 , j ) ; outstring ( 1 , "\n" ) ;
if i = 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i != 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i < 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i <= 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i > 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i >= 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
outstring ( 1 , "\n" )
end
