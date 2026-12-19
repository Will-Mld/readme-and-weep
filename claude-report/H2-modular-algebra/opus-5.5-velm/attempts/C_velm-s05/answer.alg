begin
integer p , i , j , k , x , q , f , v , det , s , tr , df , dg ;
integer array A [ 1 : 6 , 1 : 6 ] , M [ 1 : 6 , 1 : 13 ] , piv [ 1 : 6 ] ;
integer array U , V , W , R , F , G [ 0 : 11 ] ;

integer procedure mdp ( a ) ; value a ; integer a ;
begin
integer r ;
r := a - ( ( a % p ) * p ) ;
if r < 0 then r := r + p ;
mdp := r
end ;

integer procedure inv ( a ) ; value a ; integer a ;
begin
integer r , e , b ;
r := 1 ;
b := mdp ( a ) ;
e := p - 2 ;
again :
if e > 0 then
begin
if e != ( 2 * ( e % 2 ) ) then r := mdp ( r * b ) ;
b := mdp ( b * b ) ;
e := e % 2 ;
goto again
end ;
inv := r
end ;

procedure out ( a ) ; value a ; integer a ;
begin
outinteger ( 1 , a ) ;
outstring ( 1 , "\n" )
end ;

procedure mullin ( h , n , c ) ; value n , c ; integer array h ; integer n , c ;

begin
integer m ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for m := ( if qxp1x0 then n + 1 else m + ( - 1 ) ) while qxc1x0 ( m > 0 ) do
h [ m ] := mdp ( h [ m - 1 ] + ( c * h [ m ] ) ) end ;
h [ 0 ] := mdp ( c * h [ 0 ] )
end ;

p := 32003 ;


x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := mdp ( 3 + ( x * ( x + 7 ) ) ) ;
A [ i , j ] := x ;
M [ i , j ] := x ;
M [ i , j + 7 ] := if i = j then 1 else 0
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
M [ i , 7 ] := mdp ( 1 + ( ( 3 * ( i * i ) ) + ( 7 * i ) ) ) end ;


det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
piv [ k ] := M [ k , k ] ;
det := mdp ( det * piv [ k ] ) ;
v := inv ( piv [ k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
M [ k , j ] := mdp ( M [ k , j ] * v ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
if i != k then
begin
f := M [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
M [ i , j ] := mdp ( M [ i , j ] - ( f * M [ k , j ] ) ) end
end end
end end ;

out ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( M [ i , 7 ] ) end ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do out ( M [ 1 , j + 7 ] ) end ;


tr := 0 ;
s := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
q := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
q := mdp ( q + ( A [ i , k ] * A [ k , j ] ) ) end ;
s := mdp ( s + q ) ;
if i = j then tr := mdp ( tr + q )
end end end ;
out ( tr ) ;
out ( s ) ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( piv [ i ] ) end ;


begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do
begin
U [ i ] := 0 ;
V [ i ] := 0 ;
W [ i ] := 0 ;
R [ i ] := 0
end end ;
U [ 0 ] := 1 ;
mullin ( U , 0 , - 3 ) ;
mullin ( U , 1 , 7 ) ;
mullin ( U , 2 , - 12 ) ;
mullin ( U , 3 , 4 ) ;
V [ 0 ] := 9 ;
V [ 1 ] := 5 ;
V [ 2 ] := 1 ;
mullin ( V , 2 , - 3 ) ;
mullin ( V , 3 , - 12 ) ;
mullin ( V , 4 , - 2 ) ;


begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do
R [ i ] := mdp ( 5 + ( ( 17 * i ) + ( 29 * ( i * ( i * i ) ) ) ) ) end ;
begin if 9 > 3 then for k := 9 , k + ( - 1 ) while k > 3 do
begin
q := R [ k ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
R [ j + ( k - 4 ) ] := mdp ( R [ j + ( k - 4 ) ] - ( q * U [ j ] ) ) end
end end ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( R [ i ] ) end ;


begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do
begin
F [ i ] := V [ i ] ;
G [ i ] := U [ i ]
end end ;
df := 5 ;
dg := 4 ;
euclid :
v := inv ( G [ dg ] ) ;
begin if df > ( dg - 1 ) then for k := df , k + ( - 1 ) while k > ( dg - 1 ) do
begin
q := mdp ( F [ k ] * v ) ;
begin if 0 < ( dg + 1 ) then for j := 0 , j + 1 while j < ( dg + 1 ) do
F [ j + ( k - dg ) ] := mdp ( F [ j + ( k - dg ) ] - ( q * G [ j ] ) ) end
end end ;
begin if 0 < 12 then for j := 0 , j + 1 while j < 12 do
begin
q := F [ j ] ;
F [ j ] := G [ j ] ;
G [ j ] := q
end end ;
df := dg ;
dg := dg - 1 ;
degree :
if dg >= 0 then
begin
if G [ dg ] = 0 then
begin
dg := dg - 1 ;
goto degree
end
end ;
if dg >= 0 then goto euclid ;
v := inv ( F [ df ] ) ;
out ( mdp ( F [ 0 ] * v ) ) ;
out ( mdp ( F [ 1 ] * v ) ) ;


begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do
begin if 0 < 6 then for j := 0 , j + 1 while j < 6 do
W [ i + j ] := mdp ( W [ i + j ] + ( U [ i ] * V [ j ] ) ) end end ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( W [ i ] ) end
end
