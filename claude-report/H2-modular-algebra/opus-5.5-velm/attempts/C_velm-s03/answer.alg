begin
integer p , i , j , k , x , s , tr , tot , det , q , iv , df , dg , h ;
integer array a [ 1 : 6 , 1 : 6 ] , w [ 1 : 6 , 1 : 13 ] , d [ 1 : 6 ] ;
integer array r [ 0 : 9 ] , u [ 0 : 5 ] , v [ 0 : 5 ] , f [ 0 : 5 ] , g [ 0 : 5 ] , z [ 0 : 9 ] ;

integer procedure md ( n ) ; value n ; integer n ;
begin
integer m ;
m := n - ( ( n % p ) * p ) ;
if m < 0 then m := m + p ;
md := m
end ;

integer procedure inv ( n ) ; value n ; integer n ;
begin
integer m , c ;
m := 1 ;
begin if 1 < ( p - 1 ) then for c := 1 , c + 1 while c < ( p - 1 ) do m := md ( m * n ) end ;
inv := m
end ;

procedure out ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

procedure mullin ( y , n , c ) ; value n , c ; integer array y ; integer n , c ;
begin
integer m ;
y [ n + 1 ] := y [ n ] ;
begin if n > 0 then for m := n , m + ( - 1 ) while m > 0 do
y [ m ] := md ( y [ m - 1 ] + ( c * y [ m ] ) ) end ;
y [ 0 ] := md ( c * y [ 0 ] )
end ;

p := 32003 ;

x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := md ( ( x * x ) + ( ( 7 * x ) + 3 ) ) ;
a [ i , j ] := x ;
w [ i , j ] := x ;
w [ i , j + 7 ] := 0
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
w [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
w [ i , i + 7 ] := 1
end end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
d [ k ] := w [ k , k ] ;
det := md ( det * d [ k ] ) ;
iv := inv ( d [ k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
w [ k , j ] := md ( w [ k , j ] * iv ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
if i != k then
begin
q := w [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
w [ i , j ] := md ( w [ i , j ] - ( q * w [ k , j ] ) ) end
end
end end
end end ;

out ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( w [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do out ( w [ 1 , j ] ) end ;

tr := 0 ;
tot := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
s := md ( s + ( a [ i , k ] * a [ k , j ] ) ) end ;
tot := md ( tot + s ) ;
if i = j then tr := md ( tr + s )
end end end ;
out ( tr ) ;
out ( tot ) ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( d [ i ] ) end ;

begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do
begin
u [ i ] := 0 ;
v [ i ] := 0
end end ;
u [ 0 ] := 1 ;
mullin ( u , 0 , - 3 ) ;
mullin ( u , 1 , 7 ) ;
mullin ( u , 2 , - 12 ) ;
mullin ( u , 3 , 4 ) ;
v [ 0 ] := 9 ;
v [ 1 ] := 5 ;
v [ 2 ] := 1 ;
mullin ( v , 2 , - 3 ) ;
mullin ( v , 3 , - 12 ) ;
mullin ( v , 4 , - 2 ) ;

begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do
r [ i ] := md ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) end ;
begin if 9 > 3 then for i := 9 , i + ( - 1 ) while i > 3 do
begin
q := r [ i ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
r [ ( i - 4 ) + j ] := md ( r [ ( i - 4 ) + j ] - ( q * u [ j ] ) ) end
end end ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( r [ i ] ) end ;

begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do
begin
f [ i ] := v [ i ] ;
g [ i ] := u [ i ]
end end ;
df := 5 ;
dg := 4 ;
qxSTEP :
iv := inv ( g [ dg ] ) ;
begin if df > ( dg - 1 ) then for i := df , i + ( - 1 ) while i > ( dg - 1 ) do
begin
q := md ( f [ i ] * iv ) ;
begin if 0 < ( dg + 1 ) then for j := 0 , j + 1 while j < ( dg + 1 ) do
f [ ( i - dg ) + j ] := md ( f [ ( i - dg ) + j ] - ( q * g [ j ] ) ) end
end end ;
df := dg - 1 ;
DEGR :
if df >= 0 then
begin
if f [ df ] = 0 then
begin
df := df - 1 ;
goto DEGR
end
end ;
if df >= 0 then
begin
begin if 0 < 6 then for j := 0 , j + 1 while j < 6 do
begin
h := f [ j ] ;
f [ j ] := g [ j ] ;
g [ j ] := h
end end ;
h := df ;
df := dg ;
dg := h ;
goto qxSTEP
end ;
iv := inv ( g [ dg ] ) ;
out ( md ( g [ 0 ] * iv ) ) ;
out ( md ( g [ 1 ] * iv ) ) ;

begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do z [ i ] := 0 end ;
begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do
begin if 0 < 6 then for j := 0 , j + 1 while j < 6 do
z [ i + j ] := md ( z [ i + j ] + ( u [ i ] * v [ j ] ) ) end end ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( z [ i ] ) end
end
