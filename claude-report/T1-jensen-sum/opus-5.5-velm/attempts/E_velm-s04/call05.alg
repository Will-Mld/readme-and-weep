begin integer i ; real x ; Boolean q ; integer array a [ 1 : 2 ] ;
q := true ;
if q then outstring ( 1 , "T\n" ) else outstring ( 1 , "F\n" ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do a [ i ] := i end ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do outinteger ( 1 , a [ i ] ) end ;
x := 1 / 3 ; outreal ( 1 , x ) ; i := 2.6 ; outinteger ( 1 , i )
end
