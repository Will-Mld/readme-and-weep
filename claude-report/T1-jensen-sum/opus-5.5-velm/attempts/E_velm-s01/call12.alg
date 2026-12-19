begin
integer i , j ;
integer array a [ 1 : 2 , 1 : 3 ] ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do
begin
outinteger ( 1 , i ) ; outinteger ( 1 , j ) ; outstring ( 1 , "\n" ) ;
a [ i , j ] := i + j
end end end
end
