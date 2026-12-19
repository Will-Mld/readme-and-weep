begin
integer i , j ; integer array a [ 1 : 2 ] ;
procedure p ( b ) ; Boolean b ;
if b then outstring ( 1 , "T " ) else outstring ( 1 , "F " ) ;
outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , ( 2 * 3 ) + 4 ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , ( 10 - 3 ) - 2 ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for i := 1 , i + 2 while i < 7 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 8 then for i := 1 , i + 2 while i < 8 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 5 > 1 then for i := 5 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 3 < 3 then for i := 3 , i + 1 while i < 3 do outinteger ( 1 , i ) end ; outstring ( 1 , "none\n" ) ;
p ( 1 < 2 ) ; p ( 2 < 2 ) ; p ( 3 < 2 ) ; p ( 2 > 1 ) ; p ( 2 = 2 ) ; p ( 1 = 2 ) ; outstring ( 1 , "\n" ) ;
p ( true & true ) ; p ( true & false ) ; p ( false & true ) ; p ( false & false ) ; outstring ( 1 , "\n" ) ;
p ( true | true ) ; p ( true | false ) ; p ( false | true ) ; p ( false | false ) ; outstring ( 1 , "\n" ) ;
a [ 1 ] := 11 ; a [ 2 ] := 12 ; a [ 3 ] := 13 ;
outinteger ( 1 , a [ 1 ] ) ; outinteger ( 1 , a [ 2 ] ) ; outinteger ( 1 , a [ 3 ] ) ; outstring ( 1 , "\n" )
end
