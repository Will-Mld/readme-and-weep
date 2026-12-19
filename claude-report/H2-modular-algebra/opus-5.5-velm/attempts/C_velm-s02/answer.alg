begin
integer p , i , j , k , x , f , s , t , det , dg , dh , dt , q ;
integer array A , C [ 1 : 6 , 1 : 6 ] , M [ 1 : 6 , 1 : 13 ] , piv [ 1 : 6 ] ;
integer array U , V , G , H , R , W [ 0 : 11 ] ;

integer procedure md ( a ) ; value a ; integer a ;
begin integer r ;
r := a - ( ( a % p ) * p ) ;
if r < 0 then r := r + p ;
md := r
end ;

integer procedure inv ( a ) ; value a ; integer a ;
begin integer r , e , b ;
r := 1 ; e := p - 2 ; b := md ( a ) ;
LP : if e > 0 then
begin
if ( e - ( 2 * ( e % 2 ) ) ) = 1 then r := md ( r * b ) ;
b := md ( b * b ) ;
e := e % 2 ;
goto LP
end ;
inv := r
end ;

procedure pr ( v ) ; value v ; integer v ;
begin
outinteger ( 1 , v ) ;
outstring ( 1 , "\n" )
end ;

procedure ml ( a , d , r ) ; value d , r ; integer array a ; integer d , r ;
begin integer n ;
a [ d + 1 ] := a [ d ] ;
begin if d > 0 then for n := d , n + ( - 1 ) while n > 0 do
a [ n ] := md ( a [ n - 1 ] - ( r * a [ n ] ) ) end ;
a [ 0 ] := md ( ( - r ) * a [ 0 ] )
end ;

p := 32003 ;

x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := md ( ( x * x ) + ( ( 7 * x ) + 3 ) ) ;
A [ i , j ] := x ;
M [ i , j ] := x ;
M [ i , j + 7 ] := if i = j then 1 else 0
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
M [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
piv [ k ] := M [ k , k ] ;
det := md ( det * piv [ k ] ) ;
f := inv ( piv [ k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
M [ k , j ] := md ( M [ k , j ] * f ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
if i != k then
begin
f := M [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
M [ i , j ] := md ( M [ i , j ] - ( f * M [ k , j ] ) ) end
end
end end
end end ;

pr ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do pr ( M [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do pr ( M [ 1 , j ] ) end ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
s := md ( s + ( A [ i , k ] * A [ k , j ] ) ) end ;
C [ i , j ] := s
end end end ;
s := 0 ; t := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
t := md ( t + C [ i , i ] ) ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
s := md ( s + C [ i , j ] ) end
end end ;
pr ( t ) ;
pr ( s ) ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do pr ( piv [ i ] ) end ;

begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do
U [ i ] := V [ i ] := G [ i ] := H [ i ] := R [ i ] := W [ i ] := 0 end ;

U [ 0 ] := 1 ;
ml ( U , 0 , 3 ) ;
ml ( U , 1 , - 7 ) ;
ml ( U , 2 , 12 ) ;
ml ( U , 3 , - 4 ) ;

V [ 0 ] := 9 ; V [ 1 ] := 5 ; V [ 2 ] := 1 ;
ml ( V , 2 , 3 ) ;
ml ( V , 3 , 12 ) ;
ml ( V , 4 , 2 ) ;

begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do
R [ i ] := md ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) end ;
begin if 9 > 3 then for i := 9 , i + ( - 1 ) while i > 3 do
begin
f := R [ i ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
R [ ( i - 4 ) + j ] := md ( R [ ( i - 4 ) + j ] - ( f * U [ j ] ) ) end
end end ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do pr ( R [ i ] ) end ;

begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do
begin
G [ i ] := V [ i ] ;
H [ i ] := U [ i ]
end end ;
dg := 5 ; dh := 4 ;
EU :
f := inv ( H [ dh ] ) ;
begin if dg > ( dh - 1 ) then for i := dg , i + ( - 1 ) while i > ( dh - 1 ) do
begin
q := md ( G [ i ] * f ) ;
begin if 0 < ( dh + 1 ) then for j := 0 , j + 1 while j < ( dh + 1 ) do
G [ ( i - dh ) + j ] := md ( G [ ( i - dh ) + j ] - ( q * H [ j ] ) ) end
end end ;
dt := dh - 1 ;
DE :
if dt >= 0 then
begin
if G [ dt ] = 0 then
begin
dt := dt - 1 ;
goto DE
end
end ;
begin if 0 < 12 then for j := 0 , j + 1 while j < 12 do
begin
t := G [ j ] ;
G [ j ] := H [ j ] ;
H [ j ] := t
end end ;
dg := dh ;
dh := dt ;
if dh >= 0 then goto EU ;
f := inv ( G [ dg ] ) ;
pr ( md ( G [ 0 ] * f ) ) ;
pr ( md ( G [ 1 ] * f ) ) ;

begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do
begin if 0 < 6 then for j := 0 , j + 1 while j < 6 do
W [ i + j ] := md ( W [ i + j ] + ( U [ i ] * V [ j ] ) ) end end ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do pr ( W [ i ] ) end
end
