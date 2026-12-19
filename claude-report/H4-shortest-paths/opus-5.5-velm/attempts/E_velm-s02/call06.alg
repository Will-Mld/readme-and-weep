begin
real i , k ; real array a [ 1 : 4 ] ; integer b ;

b := true ;
if b then outstring ( 1 , "T\n" ) else outstring ( 1 , "F\n" ) ;
b := false ;
if b then outstring ( 1 , "T\n" ) else outstring ( 1 , "F\n" ) ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do a [ i ] := i * i end ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do outinteger ( 1 , a [ i ] ) end ;
k := 0 ;
for k := k + 1 while k < 4 do outinteger ( 1 , k ) ;
if 3 < 2 | 1 = 1 & 2 != 2 then outstring ( 1 , "T\n" ) else outstring ( 1 , "F\n" ) ;
i := 3.7 ; outreal ( 1 , i ) ; i := 2.5 ; outreal ( 1 , i ) ;
goto L ;
outstring ( 1 , "skipped\n" ) ;
L : outstring ( 1 , "end\n" )
end
