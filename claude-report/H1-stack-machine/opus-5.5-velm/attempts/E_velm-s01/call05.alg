begin
integer i , j ; real r ; Boolean b ; integer array a [ 0 : 4 ] ;
procedure p ( x , y ) ; value x ; string y ; integer x ; begin outstring ( 1 , y ) ; x := x + 1 end ;
outstring ( 1 , "hi\n" ) ;
i := 3 ; r := 2.5 ; b := 1 < 2 ;
outreal ( 1 , r ) ;
i := 2.7 ; outinteger ( 1 , i ) ; i := 3 ;
if i = 3 then outstring ( 1 , "then\n" ) else outstring ( 1 , "else\n" ) ;
if i = 4 then outstring ( 1 , "then\n" ) else outstring ( 1 , "else\n" ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do outinteger ( 1 , i ) end ;
i := 0 ;
for i := i + 1 while i < 5 do outinteger ( 1 , i ) ;
a [ 2 ] := 7 ; p ( a [ 2 ] , "str\n" ) ; outinteger ( 1 , a [ 2 ] ) ;
outinteger ( 1 , ( - 7 ) % 2 ) ; outinteger ( 1 , 7 % 2 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 100 % ( 5 * 2 ) ) ;
outinteger ( 1 , 2000000000 - 1999999999 ) ;
outinteger ( 1 , ( - 2000000000 ) % 1000 ) ;
i := 5 ; goto l2 ;
outstring ( 1 , "skipped\n" ) ;
l2 : outinteger ( 1 , i ) ; outinteger ( 1 , 20 - ( 2 * ( 3 + 1 ) ) ) ; outinteger ( 1 , 2 * ( 3 - 20 ) ) ;
i := j := 4 ; outinteger ( 1 , i + j )
end
