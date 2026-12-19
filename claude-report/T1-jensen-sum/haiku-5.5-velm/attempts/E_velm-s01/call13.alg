begin
real procedure sum ( lo , hi , f ) ;

integer lo , hi ;
real procedure f ;
begin
real s ;
integer k ;
s := 0.0 ;
begin if lo < ( hi + 1 ) then for k := lo , k + 1 while k < ( hi + 1 ) do s := s + f ( k ) end ;
sum := s
end ;
integer array a [ 1 : 2 , 1 : 3 ] ;
integer array b [ 1 : 3 , 1 : 2 ] ;
integer i , j ;
real r ;
real procedure sq ( x ) ; value x ; integer x ; sq := 1.0 * ( x * x ) ;
real procedure rc ( x ) ; value x ; integer x ; rc := 1.0 / x ;
real procedure hm ( n ) ; value n ; integer n ; hm := 1.0 / ( n * ( n + 1 ) ) ;
real procedure outer ( p ) ; value p ; integer p ;
begin
real procedure inner ( q ) ; value q ; integer q ; inner := 1.0 * ( a [ p , q ] * b [ q , p ] ) ;
outer := sum ( 1 , 4 , inner )
end ;
begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do a [ i , j ] := i + j end end ;
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do b [ j , i ] := j - i end end ;
r := sum ( 1 , 10 , sq ) ; outinteger ( 1 , entier ( r ) ) ; outstring ( 1 , "\n" ) ;
r := sum ( 1 , 100 , rc ) ; outreal ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := sum ( 1 , 3 , outer ) ; outinteger ( 1 , entier ( r ) ) ; outstring ( 1 , "\n" ) ;
r := sum ( 1 , 50 , hm ) ; outreal ( 1 , r ) ; outstring ( 1 , "\n" )
end
