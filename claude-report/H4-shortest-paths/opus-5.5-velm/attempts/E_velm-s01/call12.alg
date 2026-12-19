begin
real i ;
i := 2 + ( 3 * 4 ) ;
outinteger ( 1 , i ) ;
outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 17 % ( 5 * 2 ) ) ; outinteger ( 1 , 2 + ( 12 % 4 ) ) ; outinteger ( 1 , 100 - ( 2 * ( 3 * ( 4 + 1 ) ) ) ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ;
for i := 1 , i + 1 while i < 5 do outinteger ( 1 , i ) ;
goto L ;
outinteger ( 1 , 99 ) ;
L : outinteger ( 1 , 77 )
end
