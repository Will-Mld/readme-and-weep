begin
real i , k ; real array a [ 1 : 4 ] ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do a [ i ] := i * i end ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do outinteger ( 1 , a [ i ] ) end ;
begin if 5 > 1 then for i := 5 , i + ( - 2 ) while i > 1 do outinteger ( 1 , i ) end ;
k := 0 ;
for k := k + 1 while k < 4 do outinteger ( 1 , k ) ;
if 3 < 2 then outstring ( 1 , "T\n" ) else outstring ( 1 , "F\n" ) ;
if 3 >= 2 then outstring ( 1 , "T\n" ) else outstring ( 1 , "F\n" ) ;
i := 3.7 ; outinteger ( 1 , i ) ; i := 2.5 ; outinteger ( 1 , i ) ;
goto L ;
outstring ( 1 , "skipped\n" ) ;
L : outstring ( 1 , "end\n" )
end
