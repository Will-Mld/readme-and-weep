begin
integer p , i , j , k , t , x , det , s , tr , da , db ;
integer array A [ 1 : 6 , 1 : 6 ] , C [ 1 : 6 , 1 : 6 ] , M [ 1 : 6 , 1 : 13 ] , udiag [ 1 : 6 ] ;
integer array P [ 0 : 9 ] , UU [ 0 : 9 ] , V [ 0 : 9 ] , R [ 0 : 9 ] , F [ 0 : 9 ] , G [ 0 : 9 ] , W [ 0 : 9 ] ;

integer procedure md ( a ) ; value a ; integer a ;
begin integer r ;
r := a - ( p * ( a % p ) ) ;
if r < 0 then r := r + p ;
md := r
end ;

integer procedure inv ( a ) ; value a ; integer a ;
begin integer r , b , e ;
r := 1 ; b := a ; e := p - 2 ;
for e := e while e > 0 do
begin
if ( e - ( 2 * ( e % 2 ) ) ) = 1 then r := md ( r * b ) ;
b := md ( b * b ) ;
e := e % 2
end ;
inv := r
end ;

procedure out ( v ) ; value v ; integer v ;
begin outinteger ( 1 , v ) ; outstring ( 1 , "\n" ) end ;

procedure linear ( Q , c ) ; value c ; integer array Q ; integer c ;
begin integer n ;
begin if 9 > 0 then for n := 9 , n + ( - 1 ) while n > 0 do
Q [ n ] := md ( Q [ n - 1 ] + md ( c * Q [ n ] ) ) end ;
Q [ 0 ] := md ( c * Q [ 0 ] )
end ;

procedure one ( Q ) ; integer array Q ;
begin integer n ;
begin if 0 < 10 then for n := 0 , n + 1 while n < 10 do Q [ n ] := 0 end ;
Q [ 0 ] := 1
end ;

integer procedure degree ( Q ) ; integer array Q ;
begin integer n , d ;
d := - 1 ;
begin if 0 < 10 then for n := 0 , n + 1 while n < 10 do if Q [ n ] != 0 then d := n end ;
degree := d
end ;

p := 32003 ;
x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := md ( ( x * x ) + ( ( 7 * x ) + 3 ) ) ;
A [ i , j ] := x
end end end ;


begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
M [ i , j ] := A [ i , j ] ;
M [ i , j + 7 ] := if i = j then 1 else 0
end end ;
M [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) )
end end ;


det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin integer f , iv ;
udiag [ k ] := M [ k , k ] ;
det := md ( det * M [ k , k ] ) ;
iv := inv ( M [ k , k ] ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then k + 1 else i + 1 ) while qxc1x0 ( i < 7 ) do
begin
f := md ( M [ i , k ] * iv ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
M [ i , j ] := md ( M [ i , j ] - md ( f * M [ k , j ] ) ) end
end end
end end ;


begin if 6 > 0 then for k := 6 , k + ( - 1 ) while k > 0 do
begin integer f , iv ;
iv := inv ( M [ k , k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do M [ k , j ] := md ( M [ k , j ] * iv ) end ;
begin if 1 < k then for i := 1 , i + 1 while i < k do
begin
f := M [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
M [ i , j ] := md ( M [ i , j ] - md ( f * M [ k , j ] ) ) end
end end
end end ;

out ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( M [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do out ( M [ 1 , j ] ) end ;

tr := 0 ; s := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin integer acc ;
acc := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do acc := md ( acc + md ( A [ i , k ] * A [ k , j ] ) ) end ;
C [ i , j ] := acc ;
s := md ( s + acc ) ;
if i = j then tr := md ( tr + acc )
end end end ;
out ( tr ) ; out ( s ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( udiag [ i ] ) end ;

begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do
P [ t ] := md ( ( 29 * md ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) end ;

one ( UU ) ;
linear ( UU , md ( - 3 ) ) ; linear ( UU , 7 ) ; linear ( UU , md ( - 12 ) ) ; linear ( UU , 4 ) ;
one ( V ) ;
linear ( V , md ( - 3 ) ) ; linear ( V , md ( - 12 ) ) ; linear ( V , md ( - 2 ) ) ;
begin integer n ;

begin if 9 > ( - 1 ) then for n := 9 , n + ( - 1 ) while n > ( - 1 ) do
W [ n ] := md ( ( 9 * V [ n ] ) + ( ( if n >= 1 then md ( 5 * V [ n - 1 ] ) else 0 )
+ ( if n >= 2 then V [ n - 2 ] else 0 ) ) ) end ;
begin if 0 < 10 then for n := 0 , n + 1 while n < 10 do V [ n ] := W [ n ] end
end ;


begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do R [ i ] := P [ i ] end ;
begin if 9 > 3 then for k := 9 , k + ( - 1 ) while k > 3 do
begin integer q ;
q := R [ k ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
R [ ( k - 4 ) + j ] := md ( R [ ( k - 4 ) + j ] - md ( q * UU [ j ] ) ) end
end end ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( R [ i ] ) end ;


begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do begin F [ i ] := UU [ i ] ; G [ i ] := V [ i ] end end ;
db := degree ( G ) ;
for db := db while db >= 0 do
begin integer q , iv , tmp ;
iv := inv ( G [ db ] ) ;
da := degree ( F ) ;
for da := da while da >= db do
begin
q := md ( F [ da ] * iv ) ;
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
F [ ( da - db ) + j ] := md ( F [ ( da - db ) + j ] - md ( q * G [ j ] ) ) end ;
da := degree ( F )
end ;
begin if 0 < 10 then for j := 0 , j + 1 while j < 10 do
begin tmp := F [ j ] ; F [ j ] := G [ j ] ; G [ j ] := tmp end end ;
db := degree ( G )
end ;
da := degree ( F ) ;
begin integer iv ;
iv := inv ( F [ da ] ) ;
out ( md ( F [ 0 ] * iv ) ) ;
out ( md ( F [ 1 ] * iv ) )
end ;

begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do
begin integer acc ;
acc := 0 ;
begin if 0 < ( k + 1 ) then for i := 0 , i + 1 while i < ( k + 1 ) do
acc := md ( acc + md ( UU [ i ] * V [ k - i ] ) ) end ;
out ( acc )
end end
end
