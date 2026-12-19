begin
integer i , j , t ;
integer array XS [ 0 : 36 ] ;
XS [ 0 ] := 12345 ;
begin if 1 < 5 then for t := 1 , t + 1 while t < 5 do XS [ t ] := ( XS [ t - 1 ] * ( XS [ t - 1 ] + ( 7 * ( XS [ t - 1 ] + 3 ) ) ) ) % 32003 end ;
begin if 0 < 6 then for t := 0 , t + 1 while t < 6 do outinteger ( 1 , XS [ t ] ) end ;
outstring ( 1 , "\n" ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do outinteger ( 1 , 6 * ( ( i - 1 ) + 2 ) ) end ;
outstring ( 1 , "\n" )
end
