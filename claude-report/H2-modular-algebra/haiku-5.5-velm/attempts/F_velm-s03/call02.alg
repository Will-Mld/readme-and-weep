begin
integer i , j ;
integer array A [ 1 : 6 , 1 : 6 ] , XS [ 0 : 36 ] ;
XS [ 0 ] := 5 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do A [ i , j ] := i * ( 10 + j ) end end ;
outinteger ( 1 , A [ 6 , 6 ] ) ; outinteger ( 1 , A [ 1 , 1 ] ) ; outinteger ( 1 , XS [ 0 ] ) ;
outstring ( 1 , "\n" )
end
