begin
integer i , k ; real r ; Boolean q ; integer array a [ 1 : 2 ] ;
integer procedure f ( x , n ) ; value x , n ; integer x , n ;
begin n := n + 1 ; f := x * ( 10 + n ) end ;
procedure g ( m ) ; integer m ; m := m + 1 ;
procedure h ( b ) ; integer array b ; b [ 1 ] := 99 ;
i := 7 ; q := 1 < 2 ;
g ( i ) ; outinteger ( 1 , i ) ; outinteger ( 1 , f ( i , 2 ) ) ; outinteger ( 1 , i ) ;
if q then outstring ( 1 , "then\n" ) else outstring ( 1 , "else\n" ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do begin a [ i ] := i ; outinteger ( 1 , i ) end end ;
h ( a ) ; outinteger ( 1 , a [ 1 ] ) ;
outstring ( 1 , "\nA " ) ;
outinteger ( 1 , 7 % 2 ) ; outinteger ( 1 , ( 0 - 7 ) % 2 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ;
outinteger ( 1 , 2 ^ 3 ) ; outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 20 - ( 4 * 3 ) ) ; outinteger ( 1 , 100 % ( 7 * 7 ) ) ; outinteger ( 1 , ( - 7 ) + 3 ) ;
outinteger ( 1 , 2 - ( 3 + 4 ) ) ; outinteger ( 1 , 100 - ( 100 % ( 7 * 7 ) ) ) ; outinteger ( 1 , 2 * ( 3 * 4 ) ) ; outinteger ( 1 , 100 % ( 10 % 5 ) ) ;
outstring ( 1 , "\nB " ) ;
r := 7 / 2 ; outreal ( 1 , r ) ;
begin if 5 > 3 then for i := 5 , i + ( - 1 ) while i > 3 do outinteger ( 1 , i ) end ;
begin if 3 < 2 then for i := 3 , i + 1 while i < 2 do outinteger ( 1 , i ) end ;
k := 0 ; begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do begin k := k + 1 ; outinteger ( 1 , i ) end end ; outinteger ( 1 , k ) ;
k := 0 ; for k := k + 1 while k < 4 do outinteger ( 1 , k ) ;
outstring ( 1 , "\nC " ) ;
i := 2 ; a [ 2 ] := 5 ; i := a [ i ] := 3 ; outinteger ( 1 , i ) ; outinteger ( 1 , a [ 2 ] ) ; outinteger ( 1 , a [ 3 ] ) ;
outinteger ( 1 , if 2 > 1 then 1 else 0 ) ; outinteger ( 1 , if 2 >= 3 then 1 else 0 ) ; outinteger ( 1 , if 2 = 2 then 1 else 0 ) ;
outinteger ( 1 , 32002 * 32002 )
end
