begin
integer i ; real r ; Boolean q ; integer array a [ 1 : 2 ] ;
integer procedure f ( x , n ) ; value x ; integer x , n ;
begin n := n + 1 ; f := x * ( 10 + n ) end ;
procedure g ( m ) ; value m ; integer m ; m := m + 1 ;

i := 7 ; q := 1 < 2 ;
g ( i ) ; outinteger ( 1 , i ) ; outinteger ( 1 , f ( i , 2 ) ) ; outinteger ( 1 , i ) ;
if q then outstring ( 1 , "then\n" ) else outstring ( 1 , "else\n" ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do begin a [ i ] := i ; outinteger ( 1 , i ) end end ;
outstring ( 1 , "\n" ) ;
outinteger ( 1 , 7 % 2 ) ; outinteger ( 1 , ( 0 - 7 ) % 2 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ;
outinteger ( 1 , 2 ^ 3 ) ; outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 20 - ( 4 * 3 ) ) ; outinteger ( 1 , 100 % ( 7 * 7 ) ) ; outinteger ( 1 , ( - 7 ) + 3 ) ;
outinteger ( 1 , 2 - ( 3 + 4 ) ) ; outinteger ( 1 , 100 - ( 100 % ( 7 * 7 ) ) ) ;
r := 7 / 2 ; outreal ( 1 , r )
end
