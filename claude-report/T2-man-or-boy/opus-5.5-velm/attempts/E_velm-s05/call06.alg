begin
real i ;
real procedure f ( n ) ; real n ;
begin
n := n - 1 ;
f := n + 10
end ;
i := 7 ;
outinteger ( 1 , f ( i ) ) ; outinteger ( 1 , i ) ;
outstring ( 1 , "\n" ) ;
if i <= 0 then outinteger ( 1 , 1 ) else outinteger ( 1 , 2 ) ;
if i > 0 then outinteger ( 1 , 1 ) else outinteger ( 1 , 2 )
end
