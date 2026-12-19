begin
integer p , i , j , k , t , s , q , iv , df , dg , tr , xx ;
integer array a , lu [ 1 : 6 , 1 : 6 ] , b , e , sol , row [ 1 : 6 ] ;
integer array c [ 0 : 9 ] , u , v , f , g [ 0 : 6 ] , w [ 0 : 9 ] ;

integer procedure md ( n ) ; value n ; integer n ;
begin integer r ;
r := n - ( ( n % p ) * p ) ;
md := if r < 0 then r + p else r
end ;

integer procedure inv ( n ) ; value n ; integer n ;
begin integer r , z , h , odd ;
r := 1 ; z := n ; h := p - 2 ;
again :
if h > 0 then
begin
odd := h - ( ( h % 2 ) * 2 ) ;
if odd = 1 then r := md ( r * z ) ;
z := md ( z * z ) ;
h := h % 2 ;
goto again
end ;
inv := r
end ;

procedure out ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

procedure solve ( r , y ) ; integer array r , y ;
begin integer m , l , h ;
begin if 1 < 7 then for m := 1 , m + 1 while m < 7 do
begin
h := r [ m ] ;
begin if 1 < m then for l := 1 , l + 1 while l < m do h := md ( h - ( lu [ m , l ] * y [ l ] ) ) end ;
y [ m ] := h
end end ;
begin if 6 > 0 then for m := 6 , m + ( - 1 ) while m > 0 do
begin
h := y [ m ] ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for l := ( if qxp1x0 then m + 1 else l + 1 ) while qxc1x0 ( l < 7 ) do h := md ( h - ( lu [ m , l ] * y [ l ] ) ) end ;
y [ m ] := md ( h * inv ( lu [ m , m ] ) )
end end
end ;

procedure mullin ( y , n , r ) ; value n , r ; integer array y ; integer n , r ;

begin integer m ;
begin Boolean qxp2x0 ; Boolean procedure qxc2x0 ( c ) ; Boolean c ; begin qxp2x0 := false ; qxc2x0 := c end ; qxp2x0 := true ; for m := ( if qxp2x0 then n + 1 else m + ( - 1 ) ) while qxc2x0 ( m > 0 ) do
y [ m ] := md ( ( y [ m ] * r ) + y [ m - 1 ] ) end ;
y [ 0 ] := md ( y [ 0 ] * r )
end ;

p := 32003 ;


xx := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
xx := md ( ( xx * xx ) + ( ( 7 * xx ) + 3 ) ) ;
a [ i , j ] := xx ;
lu [ i , j ] := xx
end end ;
b [ i ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) )
end end ;


begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
iv := inv ( lu [ k , k ] ) ;
begin Boolean qxp4x0 ; Boolean procedure qxc4x0 ( c ) ; Boolean c ; begin qxp4x0 := false ; qxc4x0 := c end ; qxp4x0 := true ; for i := ( if qxp4x0 then k + 1 else i + 1 ) while qxc4x0 ( i < 7 ) do
begin
q := md ( lu [ i , k ] * iv ) ;
lu [ i , k ] := q ;
begin Boolean qxp3x0 ; Boolean procedure qxc3x0 ( c ) ; Boolean c ; begin qxp3x0 := false ; qxc3x0 := c end ; qxp3x0 := true ; for j := ( if qxp3x0 then k + 1 else j + 1 ) while qxc3x0 ( j < 7 ) do
lu [ i , j ] := md ( lu [ i , j ] - ( q * lu [ k , j ] ) ) end
end end
end end ;


t := 1 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do t := md ( t * lu [ i , i ] ) end ;
out ( t ) ;


solve ( b , sol ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( sol [ i ] ) end ;


begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do e [ i ] := 0 end ;
e [ j ] := 1 ;
solve ( e , sol ) ;
row [ j ] := sol [ 1 ]
end end ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do out ( row [ j ] ) end ;


tr := 0 ; s := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
t := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do t := md ( t + ( a [ i , k ] * a [ k , j ] ) ) end ;
s := md ( s + t ) ;
if i = j then tr := md ( tr + t )
end end end ;
out ( tr ) ;
out ( s ) ;


begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( lu [ i , i ] ) end ;


begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do
begin
c [ i ] := md ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) ;
w [ i ] := 0
end end ;
begin if 0 < 7 then for i := 0 , i + 1 while i < 7 do
begin
u [ i ] := 0 ;
v [ i ] := 0
end end ;
u [ 0 ] := 1 ;
mullin ( u , 0 , - 3 ) ;
mullin ( u , 1 , 7 ) ;
mullin ( u , 2 , - 12 ) ;
mullin ( u , 3 , 4 ) ;
v [ 0 ] := 9 ; v [ 1 ] := 5 ; v [ 2 ] := 1 ;
mullin ( v , 2 , - 3 ) ;
mullin ( v , 3 , - 12 ) ;
mullin ( v , 4 , - 2 ) ;


begin if 9 > 3 then for k := 9 , k + ( - 1 ) while k > 3 do
begin
q := c [ k ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
c [ ( k - 4 ) + j ] := md ( c [ ( k - 4 ) + j ] - ( q * u [ j ] ) ) end
end end ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( c [ i ] ) end ;


begin if 0 < 7 then for i := 0 , i + 1 while i < 7 do
begin
f [ i ] := v [ i ] ;
g [ i ] := u [ i ]
end end ;
df := 5 ; dg := 4 ;
euclid :
if dg >= 0 then
begin
iv := inv ( g [ dg ] ) ;
begin if df > ( dg - 1 ) then for k := df , k + ( - 1 ) while k > ( dg - 1 ) do
begin
q := md ( f [ k ] * iv ) ;
begin if 0 < ( dg + 1 ) then for j := 0 , j + 1 while j < ( dg + 1 ) do
f [ ( k - dg ) + j ] := md ( f [ ( k - dg ) + j ] - ( q * g [ j ] ) ) end
end end ;
df := dg - 1 ;
trim :
if df >= 0 then
begin
if f [ df ] = 0 then
begin
df := df - 1 ;
goto trim
end
end ;
begin if 0 < 7 then for j := 0 , j + 1 while j < 7 do
begin
t := f [ j ] ;
f [ j ] := g [ j ] ;
g [ j ] := t
end end ;
t := df ; df := dg ; dg := t ;
goto euclid
end ;
iv := inv ( f [ df ] ) ;
out ( md ( f [ 0 ] * iv ) ) ;
out ( md ( f [ 1 ] * iv ) ) ;


begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do
begin if 0 < 6 then for j := 0 , j + 1 while j < 6 do
w [ i + j ] := md ( w [ i + j ] + ( u [ i ] * v [ j ] ) ) end end ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( w [ i ] ) end
end
