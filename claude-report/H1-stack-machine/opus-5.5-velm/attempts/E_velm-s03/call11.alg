begin
integer x , n ; integer array a [ 0 : 2 ] ;
begin if 0 < 3 then for x := 0 , x + 1 while x < 3 do a [ x ] := x * x end ;
begin if 0 < 3 then for x := 0 , x + 1 while x < 3 do outinteger ( 1 , a [ x ] ) end ;
n := 0 ;
begin if 0 < ( n - 1 ) then for x := 0 , x + 1 while x < ( n - 1 ) do outstring ( 1 , "BAD" ) end ;
outstring ( 1 , "\n" ) ;
x := - 7 ; n := 2 ;
outinteger ( 1 , x % n ) ; outinteger ( 1 , 7 % 2 ) ; outinteger ( 1 , 2 - ( 3 - 4 ) ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ;
outinteger ( 1 , 100 - ( 100 % ( 7 * 7 ) ) ) ; outinteger ( 1 , 3 - ( 2 + 5 ) ) ; outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 20 % ( 2 * 5 ) ) ;
outinteger ( 1 , 3 * ( 7 + ( 2 * ( 5 - ( 5 * 2 ) ) ) ) ) ;
x := 1 ; if x = 0 then x := 5 ; outinteger ( 1 , x ) ;
if ( x < 0 ) != ( n < 0 ) then outstring ( 1 , "BAD" ) else outstring ( 1 , "ok\n" ) ;
outstring ( 1 , "end\n" )
end
