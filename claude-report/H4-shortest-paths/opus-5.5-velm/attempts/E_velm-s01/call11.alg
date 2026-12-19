begin
real i ; Boolean x ; integer b ; real array q [ 1 : 2 ] ;
procedure p ( n , f ) ; real n ; real procedure f ; outinteger ( 1 , f ( n ) ) ;
real procedure g ( n ) ; real n ; g := n + 1 ;
x := 7 / 2 ; outreal ( 1 , x ) ;
i := 7 ; b := true ;
if i < 8 then outinteger ( 1 , 5 ) else outinteger ( 1 , 6 ) ;
if b then outinteger ( 1 , 5 ) else outinteger ( 1 , 6 ) ;
outinteger ( 1 , if i > 8 then 1 else 2 ) ;
p ( 3 , g )
end
