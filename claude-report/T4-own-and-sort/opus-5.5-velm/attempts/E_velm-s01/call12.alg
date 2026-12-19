begin
Boolean procedure lm ( p , q , x , y ) ; real p , q , x , y ;
lm := ( p < q ) | ( ( p = q ) & ( x > y ) ) ;
procedure w ( b ) ; Boolean b ; if b then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
w ( lm ( 1 , 2 , 5 , 5 ) ) ; w ( lm ( 2 , 1 , 9 , 5 ) ) ; w ( lm ( 2 , 2 , 9 , 5 ) ) ; w ( lm ( 2 , 2 , 5 , 9 ) ) ; w ( lm ( 2 , 2 , 5 , 5 ) ) ;
w ( 2 <= 2 ) ; w ( 3 <= 2 ) ; w ( 2 < 2 ) ;
outinteger ( 1 , 39022 * ( 25173 + 13849 ) )
end
