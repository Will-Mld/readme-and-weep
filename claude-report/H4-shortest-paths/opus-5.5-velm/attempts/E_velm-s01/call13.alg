begin
real i , k ; Boolean b ; integer x ; real array q [ 1 : 2 ] , z [ 1 : 1 , 1 : 2 ] ;
procedure p ( n , f ) ; real n ; real procedure f ; outinteger ( 1 , f ( n , 2 ) ) ;
real procedure g ( n , m ) ; real n , m ; g := ( n * n ) + m ;
procedure h ( a , n ) ; real array a ; real n ; begin real j ; n := n + 1 ; a [ 2 ] := n end ;
x := 7 / 2 ; outreal ( 1 , x ) ;
i := 7 ; b := true ;
if b then outinteger ( 1 , 5 ) else outinteger ( 1 , 6 ) ;
if false then outinteger ( 1 , 5 ) else outinteger ( 1 , 6 ) ;
if ( i > 3 ) & ( i < 5 ) then outinteger ( 1 , 5 ) else outinteger ( 1 , 6 ) ;
if ( i <= 7 ) & ( i >= 7 ) then outinteger ( 1 , 5 ) else outinteger ( 1 , 6 ) ;
outinteger ( 1 , ( if i > 8 then 1 else 2 ) ) ;
p ( 3 , g ) ;
outstring ( 1 , "\n" ) ;
q [ 1 ] := 10 ; q [ 2 ] := 20 ; q [ 3 ] := 30 ;
h ( q , i ) ; outinteger ( 1 , i ) ; outinteger ( 1 , q [ 1 ] ) ; outinteger ( 1 , q [ 2 ] ) ; outinteger ( 1 , q [ 3 ] ) ;
z [ 1 , 1 ] := 1 ; z [ 2 , 3 ] := 6 ; z [ 1 , 3 ] := 3 ; z [ 2 , 1 ] := 4 ;
outinteger ( 1 , z [ 1 , 1 ] ) ; outinteger ( 1 , z [ 1 , 3 ] ) ; outinteger ( 1 , z [ 2 , 1 ] ) ; outinteger ( 1 , z [ 2 , 3 ] ) ;
outstring ( 1 , "\n" ) ;
begin if 3 > 0 then for i := 3 , i + ( - 1 ) while i > 0 do outinteger ( 1 , i ) end ;
k := 0 ;
for i := 0 while k < 3 do begin k := k + 1 ; outinteger ( 1 , k ) end ;
outinteger ( 1 , 17 % 5 ) ; outinteger ( 1 , ( 0 - 17 ) % 5 ) ; outinteger ( 1 , ( - 3 ) + 5 ) ; outinteger ( 1 , 65536 * 75 )
end
