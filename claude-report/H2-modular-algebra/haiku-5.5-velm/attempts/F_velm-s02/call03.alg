begin
integer k , deg ;
integer array cf [ 0 : 12 ] ;
procedure reset ;
begin integer k ; deg := 0 ; begin if 0 < 14 then for k := 0 , k + 1 while k < 14 do cf [ k ] := 0 end ; cf [ 0 ] := 1 end ;
reset ;
outinteger ( 1 , cf [ 0 ] ) ; outinteger ( 1 , cf [ 13 ] ) ; outstring ( 1 , "\n" ) ;
end
