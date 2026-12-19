begin
integer x ; integer array a [ 0 : 2 ] ;
integer procedure f ( y ) ; value y ; string y ; integer y ; f := y * 2 ;
begin if 0 < 3 then for x := 0 , x + 1 while x < 3 do a [ x ] := x * x end ;
begin if 0 < 3 then for x := 0 , x + 1 while x < 3 do outinteger ( 1 , a [ x ] ) end ;
outinteger ( 1 , f ( 4 ) ) ;
x := 5 ;
for x := x - 1 while x > 0 do outinteger ( 1 , x ) ;
outinteger ( 1 , ( - 7 ) % 2 ) ; outinteger ( 1 , 7 % 2 ) ; outinteger ( 1 , 2 - ( 3 - 4 ) ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ;
outinteger ( 1 , 2000000000 % ( 7 * 7 ) ) ;
goto L ;
outstring ( 1 , "skipped" ) ;
L : outstring ( 1 , "end\n" )
end
