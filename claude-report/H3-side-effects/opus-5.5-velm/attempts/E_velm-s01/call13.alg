begin
integer i , c ;
integer procedure f ( x ) ; value x ; integer x ; begin outinteger ( 1 , x ) ; i := i + 1 ; outinteger ( 1 , x ) ; f := x end ;
integer procedure g ( x ) ; integer x ; begin outinteger ( 1 , x ) ; i := i + 1 ; outinteger ( 1 , x ) ; x := 77 ; g := x end ;
i := 1 ; outstring ( 1 , "plain " ) ; outinteger ( 1 , f ( i * 10 ) ) ; outstring ( 1 , "\n" ) ;
i := 1 ; outstring ( 1 , "vok " ) ; outinteger ( 1 , g ( i * 10 ) ) ; outstring ( 1 , "\n" ) ;
i := 1 ; outstring ( 1 , "vok var " ) ; outinteger ( 1 , g ( i ) ) ; outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for i := 1 , i + 2 while i < 7 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ; outinteger ( 1 , 17 % 5 ) ; outinteger ( 1 , ( - 17 ) % 5 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 2 ^ ( 3 ^ 2 ) ) ; outreal ( 1 , 2 - ( 3 * ( 4 + 1 ) ) )
end
