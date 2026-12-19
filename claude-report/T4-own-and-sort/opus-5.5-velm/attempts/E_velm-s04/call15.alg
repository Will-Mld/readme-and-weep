begin
integer i , k ; integer array a [ 1 : 3 ] ;
procedure p ( x ) ; value x ; integer x ; x := 3 ;
procedure q ( x ) ; integer x ; x := 4 ;
procedure r ( x ) ; value x ; string x ; integer x ; x := 5 ;
procedure z ( c ) ; integer array c ; c [ 1 ] := 5 ;
k := 0 ; a [ 1 ] := 0 ; a [ 3 ] := 9 ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 3 > 1 then for i := 3 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 3 < 3 then for i := 3 , i + 1 while i < 3 do outinteger ( 1 , i ) end ; outstring ( 1 , "e\n" ) ;
k := 0 ; p ( k ) ; outinteger ( 1 , k ) ; k := 0 ; q ( k ) ; outinteger ( 1 , k ) ; z ( a ) ; outinteger ( 1 , a [ 1 ] ) ; outinteger ( 1 , a [ 3 ] ) ;
outinteger ( 1 , 17 % 5 ) ; outinteger ( 1 , ( - 17 ) % 5 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 100 % ( 7 * 7 ) ) ;
if true then outstring ( 1 , "lej true\n" ) ; if false then outstring ( 1 , "pyx true\n" )
end
