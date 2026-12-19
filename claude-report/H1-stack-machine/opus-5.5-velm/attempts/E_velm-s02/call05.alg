begin
real i ;
procedure p ( x , y ) ; value y ; real x , y ; begin x := x + 1 ; y := x end ;
real procedure f ( x ) ; real x ; f := x * 2 ;
i := 5 ;
p ( i , i ) ; outinteger ( 1 , i ) ; outinteger ( 1 , f ( i ) ) ;
if i = 6 then outstring ( 1 , "six" ) else outstring ( 1 , "notsix" ) ;
if i < 6 | i > 7 then outstring ( 1 , "A" ) else outstring ( 1 , "B" ) ;
if i = 6 & ! ( i = 7 ) then begin outstring ( 1 , "C" ) ; outstring ( 1 , "D" ) end ;
goto L ;
outstring ( 1 , "skipped" ) ;
L : outstring ( 1 , "end" )
end
