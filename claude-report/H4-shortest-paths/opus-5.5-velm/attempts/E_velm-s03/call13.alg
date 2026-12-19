begin integer k , i ; integer array q [ 1 : 2 ] ;
procedure p ( x , y ) ; value y ; integer x , y ; begin x := x + 1 ; y := y + 1 ; outinteger ( 1 , x ) ; outinteger ( 1 , y ) end ;
integer procedure sc ; sc := k ;
procedure d ; begin integer k ; k := 55 ; outinteger ( 1 , sc ) end ;
k := 3 ; i := 3 ; p ( k , i ) ; outinteger ( 1 , k ) ; outinteger ( 1 , i ) ; d ; outstring ( 1 , "\n" ) ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 4 > 1 then for i := 4 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 1 then for i := 1 , i + 1 while i < 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , ( 2 * 3 ) + 4 ) ; outinteger ( 1 , 20 - ( 5 + 3 ) ) ; outinteger ( 1 , 17 - ( ( 17 % 5 ) * 5 ) ) ; outinteger ( 1 , ( - 3 ) + 5 ) ; outinteger ( 1 , 100 % ( 5 * 2 ) ) ; outstring ( 1 , "\n" ) ;
if 1 > 2 & 1 > 2 | 1 < 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if ( 1 + 1 ) = 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
i := if 1 > 2 then 5 else 6 ; outinteger ( 1 , i ) ;
outinteger ( 1 , 75 * ( 65536 + 74 ) )
end
