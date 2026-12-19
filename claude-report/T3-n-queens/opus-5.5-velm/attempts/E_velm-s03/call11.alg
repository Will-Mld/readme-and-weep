begin
real i ;
Boolean b ;
procedure p ( k ) ; value k ; real k ;
begin k := k + 1 ; outinteger ( 1 , k ) end ;
i := 2 ; p ( i ) ; outinteger ( 1 , i ) ;
b := true ;
if b then outstring ( 1 , "lejT\n" ) else outstring ( 1 , "lejF\n" ) ;
b := false ;
if b then outstring ( 1 , "pyxT\n" ) else outstring ( 1 , "pyxF\n" )
end
