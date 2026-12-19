begin
integer a , i ;
integer array q [ 1 : 2 ] ;
integer procedure p ( x , n ) ; value n ; integer x , n ;
begin x := x + n ; n := n + 1 ; p := x * ( 10 + n ) end ;
integer procedure sum ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer t ; t := 0 ;
begin if lo < hi then for d := lo , d + 1 while d < hi do t := t + e end ;
sum := t end ;
integer procedure fac ( n ) ; value n ; integer n ; fac := if n <= 1 then 1 else n * fac ( n - 1 ) ;
a := 3 ;
outinteger ( 1 , p ( a , 4 ) ) ; outinteger ( 1 , a ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 3 * ( 4 + 2 ) ) ; outinteger ( 1 , 20 - ( 2 * 3 ) ) ; outinteger ( 1 , 60 % ( 6 % 2 ) ) ; outinteger ( 1 , 60 % ( 6 * 2 ) ) ; outinteger ( 1 , ( - 7 ) % 2 ) ; outinteger ( 1 , 2 ^ 3 ) ; outinteger ( 1 , 2 * ( 3 - ( 4 * ( 5 + 1 ) ) ) ) ; outinteger ( 1 , 10 - ( 3 + 2 ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , sum ( i , 1 , 4 , i * i ) ) ; outinteger ( 1 , fac ( 5 ) ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for i := 1 , i + 2 while i < 7 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 6 then for i := 1 , i + 2 while i < 6 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 5 > 1 then for i := 5 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
i := 0 ;
for i := i + 1 while i <= 4 do outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
if 3 <= 3 then outstring ( 1 , "le " ) else outstring ( 1 , "no " ) ;
if 3 < 3 then outstring ( 1 , "lt " ) else outstring ( 1 , "no " ) ;
if 2 >= 3 then outstring ( 1 , "ge " ) else outstring ( 1 , "no " ) ;
if 2 != 3 then outstring ( 1 , "ne " ) else outstring ( 1 , "no " )
end
