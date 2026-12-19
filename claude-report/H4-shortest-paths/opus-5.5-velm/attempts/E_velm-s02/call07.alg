begin
real r ;
real procedure f ( w , u ) ; value w , u ; real w , u ;
begin f := w * ( w + ( 3 * u ) ) ; w := 0 end ;
procedure p ( g , n , a ) ; value n ; real n ; real procedure g ; real array a ;
begin a [ 1 ] := g ( n , 2 ) ; outinteger ( 1 , n ) end ;
real array c [ 1 : 2 ] ;
r := 5 ;
outinteger ( 1 , f ( r , 1 ) ) ; outinteger ( 1 , r ) ;
c [ 1 ] := 99 ;
p ( f , 4 , c ) ; outinteger ( 1 , c [ 1 ] ) ;
outinteger ( 1 , 20 - ( 3 * ( 2 - ( 4 + 1 ) ) ) ) ; outinteger ( 1 , 100 % ( 10 % 5 ) ) ; outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 10 - ( 2 + 3 ) ) ; outinteger ( 1 , 17 - ( 17 % ( 5 * 5 ) ) ) ; outinteger ( 1 , 2 ^ ( 3 ^ 2 ) )
end
