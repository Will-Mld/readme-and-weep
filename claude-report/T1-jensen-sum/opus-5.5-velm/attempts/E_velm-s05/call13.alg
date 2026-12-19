begin real i , j ; real array a [ 1 : 2 , 1 : 3 ] , b [ 1 : 3 , 1 : 2 ] ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do begin a [ i , j ] := i + j ; b [ j , i ] := j - i end end end ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do begin outinteger ( 1 , a [ i , j ] ) ; outinteger ( 1 , b [ j , i ] ) ; outstring ( 1 , "\n" ) end end end end
