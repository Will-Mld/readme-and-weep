begin
real i ; real array a [ 1 : 3 ] ;
procedure q ( b ) ; real array b ; b [ 3 ] := 77 ;
q ( a ) ; outinteger ( 1 , a [ 3 ] ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 8 then for i := 1 , i + 2 while i < 8 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for i := 1 , i + 2 while i < 7 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 5 > 1 then for i := 5 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
i := 3 ; for i := i - 1 while i > 0 do outinteger ( 1 , i )
end
