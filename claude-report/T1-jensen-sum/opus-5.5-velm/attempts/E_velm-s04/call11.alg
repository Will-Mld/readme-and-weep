begin integer i ; integer array a [ 1 : 3 ] ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ;
begin if 3 > 1 then for i := 3 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do begin outinteger ( 1 , i ) ; a [ i ] := i ; outinteger ( 1 , a [ i ] ) end end
end
