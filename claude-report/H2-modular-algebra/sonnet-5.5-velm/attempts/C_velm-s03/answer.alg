begin
integer p , x , i , j , k , t , d , q , f , det , tr , tot , s , da , db , z , h ;
integer array A [ 1 : 6 , 1 : 6 ] , C [ 1 : 6 , 1 : 6 ] , M [ 1 : 6 , 1 : 13 ] ;
integer array ud [ 1 : 6 ] ;
integer array c [ 0 : 10 ] , U [ 0 : 10 ] , V [ 0 : 10 ] , W [ 0 : 10 ] , Q [ 0 : 10 ] , R [ 0 : 10 ] ;
integer array G [ - 1 : 10 ] , H [ - 1 : 10 ] ;

integer procedure md ( v ) ; value v ; integer v ;
begin integer r ;
r := v - ( p * ( v % p ) ) ;
if r < 0 then r := r + p ;
md := r
end ;

integer procedure inv ( a ) ; value a ; integer a ;
begin integer r , n ;
r := 1 ;
begin if 1 < ( p - 1 ) then for n := 1 , n + 1 while n < ( p - 1 ) do r := md ( r * a ) end ;
inv := r
end ;

procedure out ( v ) ; value v ; integer v ;
begin
outinteger ( 1 , v ) ;
outstring ( 1 , "\n" )
end ;

procedure mulin ( y , n , e ) ; value n , e ; integer array y ; integer n , e ;
begin integer m ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for m := ( if qxp1x0 then n + 1 else m + ( - 1 ) ) while qxc1x0 ( m > 0 ) do
y [ m ] := md ( y [ m - 1 ] + md ( e * y [ m ] ) ) end ;
y [ 0 ] := md ( e * y [ 0 ] )
end ;

procedure pmul ( a , na , b , nb , r ) ; value na , nb ; integer array a , b , r ; integer na , nb ;
begin integer m , n ;
begin if 0 < ( ( na + nb ) + 1 ) then for m := 0 , m + 1 while m < ( ( na + nb ) + 1 ) do r [ m ] := 0 end ;
begin if 0 < ( na + 1 ) then for m := 0 , m + 1 while m < ( na + 1 ) do
begin if 0 < ( nb + 1 ) then for n := 0 , n + 1 while n < ( nb + 1 ) do
r [ m + n ] := md ( r [ m + n ] + md ( a [ m ] * b [ n ] ) ) end end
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
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do M [ i , j ] := A [ i , j ] end ;
M [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
M [ i , j + 7 ] := if i = j then 1 else 0 end
end end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
ud [ k ] := M [ k , k ] ;
det := md ( det * M [ k , k ] ) ;
h := inv ( M [ k , k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do M [ k , j ] := md ( M [ k , j ] * h ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
if i != k then
begin
f := M [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
M [ i , j ] := md ( M [ i , j ] - md ( f * M [ k , j ] ) ) end
end end
end end ;

out ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( M [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do out ( M [ 1 , j ] ) end ;

tr := 0 ;
tot := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
s := md ( s + md ( A [ i , k ] * A [ k , j ] ) ) end ;
C [ i , j ] := s ;
tot := md ( tot + s ) ;
if i = j then tr := md ( tr + s )
end end end ;
out ( tr ) ;
out ( tot ) ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( ud [ i ] ) end ;

begin if 0 < 11 then for t := 0 , t + 1 while t < 11 do
begin
c [ t ] := 0 ;
U [ t ] := 0 ;
V [ t ] := 0 ;
W [ t ] := 0 ;
Q [ t ] := 0 ;
R [ t ] := 0
end end ;
begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do
c [ t ] := md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) end ;

U [ 0 ] := 1 ;
mulin ( U , 0 , md ( - 3 ) ) ;
mulin ( U , 1 , 7 ) ;
mulin ( U , 2 , md ( - 12 ) ) ;
mulin ( U , 3 , 4 ) ;

W [ 0 ] := 1 ;
mulin ( W , 0 , md ( - 3 ) ) ;
mulin ( W , 1 , md ( - 12 ) ) ;
mulin ( W , 2 , md ( - 2 ) ) ;
Q [ 0 ] := 9 ;
Q [ 1 ] := 5 ;
Q [ 2 ] := 1 ;
pmul ( W , 3 , Q , 2 , V ) ;

begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do R [ t ] := c [ t ] end ;
begin if 9 > 3 then for d := 9 , d + ( - 1 ) while d > 3 do
begin
q := R [ d ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
R [ ( d - 4 ) + j ] := md ( R [ ( d - 4 ) + j ] - md ( q * U [ j ] ) ) end
end end ;
begin if 0 < 4 then for t := 0 , t + 1 while t < 4 do out ( R [ t ] ) end ;

G [ - 1 ] := 1 ;
H [ - 1 ] := 1 ;
begin if 0 < 11 then for t := 0 , t + 1 while t < 11 do
begin
G [ t ] := U [ t ] ;
H [ t ] := V [ t ]
end end ;
da := 4 ;
db := 5 ;
for z := 0 while db >= 0 do
begin
for h := 0 while da >= db do
begin
f := md ( G [ da ] * inv ( H [ db ] ) ) ;
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
G [ ( da - db ) + j ] := md ( G [ ( da - db ) + j ] - md ( f * H [ j ] ) ) end ;
for k := 0 while G [ da ] = 0 do da := da - 1
end ;
begin if 0 < 11 then for t := 0 , t + 1 while t < 11 do
begin
s := G [ t ] ;
G [ t ] := H [ t ] ;
H [ t ] := s
end end ;
s := da ;
da := db ;
db := s
end ;
h := inv ( G [ da ] ) ;
out ( md ( G [ 0 ] * h ) ) ;
out ( md ( G [ 1 ] * h ) ) ;

pmul ( U , 4 , V , 5 , W ) ;
begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do out ( W [ t ] ) end
end
