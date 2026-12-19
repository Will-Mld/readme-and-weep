begin
real i ; real array a [ 1 : 2 ] ;
real procedure f ( x ) ; real x ; begin own real s ; s := s + x ; f := s end ;
procedure p ( x , y ) ; value y ; real x , y ; begin x := x + 1 ; y := y + 1 end ;
procedure q ( b ) ; real array b ; b [ 3 ] := 77 ;
real procedure g ( h , x ) ; real x ; Boolean procedure h ; if h ( x , 3 ) then g := 1 else g := 0 ;
Boolean procedure lt ( x , y ) ; real x , y ; lt := x < y ;
outinteger ( 1 , f ( 2 ) ) ; outinteger ( 1 , f ( 5 ) ) ; outstring ( 1 , "\n" ) ;
i := 5 ; p ( i , i ) ; outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
q ( a ) ; outinteger ( 1 , a [ 3 ] ) ; outinteger ( 1 , g ( lt , 2 ) ) ; outinteger ( 1 , g ( lt , 4 ) ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 8 then for i := 1 , i + 2 while i < 8 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 5 > 1 then for i := 5 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 1 then for i := 1 , i + 1 while i < 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
i := 3 ; for i := i - 1 while i > 0 do outinteger ( 1 , i )
end
