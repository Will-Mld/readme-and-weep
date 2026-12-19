begin
integer i , j , t ;
integer array A [ 1 : 6 , 1 : 6 ] , XS [ 0 : 36 ] ;
begin if 0 < 37 then for t := 0 , t + 1 while t < 37 do XS [ t ] := t end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do outinteger ( 1 , 6 * ( ( i - 1 ) + j ) ) end end ;
outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do A [ i , j ] := XS [ 6 * ( ( i - 1 ) + j ) ] end end ;
outinteger ( 1 , A [ 6 , 6 ] ) ;
outstring ( 1 , "\n" )
end
