begin
integer array a [ 1 : 2 , 1 : 3 ] ;
integer i , j ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do begin outinteger ( 1 , i ) ; outinteger ( 1 , j ) ; outstring ( 1 , "\n" ) end end end ;
outstring ( 1 , "fill\n" ) ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do a [ i , j ] := i + j end end ;
outstring ( 1 , "ok\n" )
end
