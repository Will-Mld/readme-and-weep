begin
integer p , i , j , k , z , det , iv , f , s , trace , total ;
array aa , cc , xx [ 1 : 6 , 1 : 13 ] ;
array mm [ 1 : 6 , 1 : 13 ] ;
array pp , uu , vv , rr , ww [ - 2 : 10 ] ;

integer procedure mdl ( a ) ; value a ; integer a ;
begin integer r ;
r := a - ( p * ( a % p ) ) ;
if r < 0 then r := r + p ;
mdl := r
end ;

integer procedure mul ( a , b ) ; value a , b ; integer a , b ;
mul := mdl ( a * b ) ;

integer procedure inv ( a ) ; value a ; integer a ;
begin integer e , r , t ;
r := 1 ;
t := a ;
e := p - 2 ;
again :
if e > 0 then
begin
if ( e - ( 2 * ( e % 2 ) ) ) = 1 then r := mul ( r , t ) ;
t := mul ( t , t ) ;
e := e % 2 ;
goto again
end ;
inv := r
end ;

procedure out ( v ) ; value v ; integer v ;
begin
outinteger ( 1 , v ) ;
outstring ( 1 , "\n" )
end ;

procedure lin ( q , c , d ) ; value c , d ; array q ; integer c , d ;
begin integer n ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for n := ( if qxp1x0 then d + 1 else n + ( - 1 ) ) while qxc1x0 ( n > ( - 1 ) ) do
q [ n ] := mdl ( q [ n - 1 ] + mul ( mdl ( c ) , q [ n ] ) ) end
end ;

procedure quad ( q , g , h , d ) ; value g , h , d ; array q ; integer g , h , d ;
begin integer n ;
begin Boolean qxp2x0 ; Boolean procedure qxc2x0 ( c ) ; Boolean c ; begin qxp2x0 := false ; qxc2x0 := c end ; qxp2x0 := true ; for n := ( if qxp2x0 then d + 2 else n + ( - 1 ) ) while qxc2x0 ( n > ( - 1 ) ) do
q [ n ] := mdl ( q [ n - 2 ] + mdl ( mul ( g , q [ n - 1 ] ) + mul ( h , q [ n ] ) ) ) end
end ;

p := 32003 ;

z := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
begin
mm [ i , j ] := 0 ;
xx [ i , j ] := 0
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
z := mdl ( ( z * z ) + ( ( 7 * z ) + 3 ) ) ;
aa [ i , j ] := z ;
mm [ i , j ] := z
end end ;
mm [ i , 7 ] := mdl ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
mm [ i , 7 + i ] := 1
end end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
det := mul ( det , mm [ k , k ] ) ;
iv := inv ( mm [ k , k ] ) ;
begin Boolean qxp3x0 ; Boolean procedure qxc3x0 ( c ) ; Boolean c ; begin qxp3x0 := false ; qxc3x0 := c end ; qxp3x0 := true ; for i := ( if qxp3x0 then k + 1 else i + 1 ) while qxc3x0 ( i < 7 ) do
begin
f := mul ( mm [ i , k ] , iv ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
mm [ i , j ] := mdl ( mm [ i , j ] - mul ( f , mm [ k , j ] ) ) end
end end
end end ;

begin if 7 < 14 then for j := 7 , j + 1 while j < 14 do
begin if 6 > 0 then for i := 6 , i + ( - 1 ) while i > 0 do
begin
s := mm [ i , j ] ;
begin Boolean qxp4x0 ; Boolean procedure qxc4x0 ( c ) ; Boolean c ; begin qxp4x0 := false ; qxc4x0 := c end ; qxp4x0 := true ; for k := ( if qxp4x0 then i + 1 else k + 1 ) while qxc4x0 ( k < 7 ) do
s := mdl ( s - mul ( mm [ i , k ] , xx [ k , j ] ) ) end ;
xx [ i , j ] := mul ( s , inv ( mm [ i , i ] ) )
end end end ;

out ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( xx [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do out ( xx [ 1 , j ] ) end ;

trace := 0 ;
total := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
s := mdl ( s + mul ( aa [ i , k ] , aa [ k , j ] ) ) end ;
cc [ i , j ] := s ;
total := mdl ( total + s ) ;
if i = j then trace := mdl ( trace + s )
end end end ;
out ( trace ) ;
out ( total ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( mm [ i , i ] ) end ;

begin if - 2 < 11 then for k := - 2 , k + 1 while k < 11 do
begin
pp [ k ] := 0 ;
uu [ k ] := 0 ;
vv [ k ] := 0 ;
rr [ k ] := 0 ;
ww [ k ] := 0
end end ;
begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do
begin
pp [ k ] := mdl ( ( 29 * ( k * ( k * k ) ) ) + ( ( 17 * k ) + 5 ) ) ;
rr [ k ] := pp [ k ]
end end ;

uu [ 0 ] := 1 ;
lin ( uu , - 3 , 0 ) ;
lin ( uu , 7 , 1 ) ;
lin ( uu , - 12 , 2 ) ;
lin ( uu , 4 , 3 ) ;

vv [ 0 ] := 1 ;
lin ( vv , - 3 , 0 ) ;
lin ( vv , - 12 , 1 ) ;
quad ( vv , 5 , 9 , 2 ) ;
lin ( vv , - 2 , 4 ) ;

begin if 9 > 3 then for k := 9 , k + ( - 1 ) while k > 3 do
begin
f := rr [ k ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
rr [ ( k - 4 ) + j ] := mdl ( rr [ ( k - 4 ) + j ] - mul ( f , uu [ j ] ) ) end
end end ;
begin if 0 < 4 then for k := 0 , k + 1 while k < 4 do out ( rr [ k ] ) end ;

out ( 36 ) ;
out ( mdl ( - 15 ) ) ;

begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do
begin if 0 < 6 then for j := 0 , j + 1 while j < 6 do
ww [ i + j ] := mdl ( ww [ i + j ] + mul ( uu [ i ] , vv [ j ] ) ) end end ;
begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do out ( ww [ k ] ) end
end
