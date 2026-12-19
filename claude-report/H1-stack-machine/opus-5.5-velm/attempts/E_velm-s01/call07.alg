begin
integer a , b , t ; integer array m [ 0 : 4 ] ;
a := - 7 ; b := 2 ; t := a % b ; outinteger ( 1 , t ) ; outinteger ( 1 , a % b ) ; outinteger ( 1 , b - a ) ; outinteger ( 1 , a - ( t * b ) ) ;
a := 7 ; b := - 2 ; t := a % b ; outinteger ( 1 , t ) ;
a := - 2000000000 ; b := 7 ; outinteger ( 1 , a % b ) ; outinteger ( 1 , a + b ) ;
a := 1999999999 ; b := 1000 ; outinteger ( 1 , a % b ) ;
a := 3 ; b := 3 ; if a < b then outstring ( 1 , "bad" ) else outstring ( 1 , "ok" ) ;
m [ 0 ] := 11 ; m [ 5 ] := 55 ; m [ 1 ] := 22 ; outinteger ( 1 , m [ 0 ] ) ; outinteger ( 1 , m [ 5 ] ) ; outinteger ( 1 , m [ 1 ] )
end
