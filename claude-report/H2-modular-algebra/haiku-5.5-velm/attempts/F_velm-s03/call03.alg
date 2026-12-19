begin
integer i , j , t ;
integer array A [ 1 : 6 , 1 : 6 ] , XS [ 0 : 36 ] ;
XS [ 0 ] := 12345 ;
begin if 1 < 37 then for t := 1 , t + 1 while t < 37 do XS [ t ] := ( XS [ t - 1 ] * ( XS [ t - 1 ] + ( 7 * ( XS [ t - 1 ] + 3 ) ) ) ) % 32003 end ;
outinteger ( 1 , XS [ 36 ] ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do A [ i , j ] := XS [ 6 * ( ( i - 1 ) + j ) ] end end ;
outinteger ( 1 , A [ 6 , 6 ] ) ;
outstring ( 1 , "\n" )
end
