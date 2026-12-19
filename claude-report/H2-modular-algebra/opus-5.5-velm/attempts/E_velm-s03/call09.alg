begin
integer i , j , k ; real x ; integer array a [ 1 : 3 , 0 : 2 ] ;
integer procedure f ( n ) ; integer n ;
begin n := n + 1 ; f := n end ;
integer procedure g ( n ) ; value n ; integer n ;
begin n := n + 1 ; g := n end ;
for i := 1 , 2 , 3 do for j := 0 , 1 , 2 do a [ i , j ] := ( 10 * i ) + j ;
for i := 1 , 2 , 3 do for j := 0 , 1 , 2 do outinteger ( 1 , a [ i , j ] ) ; outstring ( 1 , "\n" ) ;
j := 5 ; k := f ( j ) ; outinteger ( 1 , j ) ; outinteger ( 1 , k ) ; k := g ( j ) ; outinteger ( 1 , j ) ; outinteger ( 1 , k ) ; outstring ( 1 , "\n" ) ;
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
