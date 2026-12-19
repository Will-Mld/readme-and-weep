begin
real i ;
real array a [ 1 : 2 ] ;
procedure p ( k ) ; real k ;
begin k := k + 1 ; outinteger ( 1 , k ) end ;
begin if 5 > 1 then for i := 5 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ;
i := 2 ; p ( i ) ; outinteger ( 1 , i ) ;
outstring ( 1 , "\n" ) ;
outinteger ( 1 , 7 - ( 2 - 1 ) ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 7 % 2 ) ;
a [ 1 ] := 1 ; a [ 2 ] := 2 ;
outstring ( 1 , "\n" ) ;
a [ 3 ] := 3 ; outinteger ( 1 , a [ 3 ] )
end
