begin
real r ;
real procedure f ( w , u ) ; real w , u ;
begin f := w * ( w + ( 3 * u ) ) ; w := 0 end ;
procedure p ( g , n , a ) ; real n ; real procedure g ; real array a ;
begin a [ 1 ] := g ( n , 2 ) ; outinteger ( 1 , n ) end ;
real array c [ 1 : 2 ] ;
r := 5 ;
outinteger ( 1 , f ( r , 1 ) ) ; outinteger ( 1 , r ) ;
p ( f , 4 , c ) ; outinteger ( 1 , c [ 1 ] )
end
