begin
integer p , i , j , k , x , d , f , h , s , tr , tot ;
array a [ 1 : 6 , 1 : 6 ] ;
integer array m [ 1 : 6 , 1 : 13 ] ;
integer array b , diag [ 1 : 6 ] ;
integer array pp , w , r [ 0 : 9 ] ;
integer array u , v , g [ 0 : 12 ] ;

integer procedure md ( n ) ; value n ; integer n ;
begin integer t ;
t := n - ( ( n % p ) * p ) ;
md := if t < 0 then t + p else t
end ;

integer procedure inv ( n ) ; value n ; integer n ;
begin integer t , e ;
t := 1 ;
begin if 1 < ( p - 1 ) then for e := 1 , e + 1 while e < ( p - 1 ) do t := md ( t * n ) end ;
inv := t
end ;

procedure out ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

procedure times ( q , c0 , c1 , c2 ) ; value c0 , c1 , c2 ; integer array q ; integer c0 , c1 , c2 ;
begin integer e , t ;
begin if 12 > ( - 1 ) then for e := 12 , e + ( - 1 ) while e > ( - 1 ) do
begin
t := md ( q [ e ] * c0 ) ;
if e >= 1 then t := md ( t + md ( q [ e - 1 ] * c1 ) ) ;
if e >= 2 then t := md ( t + md ( q [ e - 2 ] * c2 ) ) ;
q [ e ] := t
end end
end ;

p := 32003 ;

x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := md ( ( x * x ) + ( ( 7 * x ) + 3 ) ) ;
a [ i , j ] := x
end end end ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
b [ i ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) end ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
m [ i , j ] := a [ i , j ] ;
m [ i , 7 + j ] := if i = j then 1 else 0
end end ;
m [ i , 7 ] := b [ i ]
end end ;

d := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
diag [ k ] := m [ k , k ] ;
d := md ( d * m [ k , k ] ) ;
h := inv ( m [ k , k ] ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then k + 1 else i + 1 ) while qxc1x0 ( i < 7 ) do
begin
f := md ( m [ i , k ] * h ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
m [ i , j ] := md ( m [ i , j ] - md ( f * m [ k , j ] ) ) end
end end
end end ;

begin if 6 > 0 then for k := 6 , k + ( - 1 ) while k > 0 do
begin
h := inv ( m [ k , k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
m [ k , j ] := md ( m [ k , j ] * h ) end ;
begin if 1 < k then for i := 1 , i + 1 while i < k do
begin
f := m [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
m [ i , j ] := md ( m [ i , j ] - md ( f * m [ k , j ] ) ) end
end end
end end ;

out ( d ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( m [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do out ( m [ 1 , j ] ) end ;

tr := 0 ;
tot := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
s := md ( a [ i , k ] * a [ k , j ] ) ;
tot := md ( tot + s ) ;
if i = j then tr := md ( tr + s )
end end end end ;
out ( tr ) ;
out ( tot ) ;

begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do out ( diag [ k ] ) end ;

begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do
begin
pp [ k ] := md ( ( 29 * ( k * ( k * k ) ) ) + ( ( 17 * k ) + 5 ) ) ;
r [ k ] := pp [ k ]
end end ;

begin if 0 < 13 then for k := 0 , k + 1 while k < 13 do
begin
u [ k ] := 0 ;
v [ k ] := 0 ;
g [ k ] := 0
end end ;
u [ 0 ] := 1 ;
v [ 0 ] := 1 ;
g [ 0 ] := 1 ;

times ( u , - 3 , 1 , 0 ) ;
times ( u , 7 , 1 , 0 ) ;
times ( u , - 12 , 1 , 0 ) ;
times ( u , 4 , 1 , 0 ) ;

times ( v , - 3 , 1 , 0 ) ;
times ( v , - 12 , 1 , 0 ) ;
times ( v , 9 , 5 , 1 ) ;
times ( v , - 2 , 1 , 0 ) ;

times ( g , - 3 , 1 , 0 ) ;
times ( g , - 12 , 1 , 0 ) ;

begin if 9 > 3 then for k := 9 , k + ( - 1 ) while k > 3 do
begin
f := r [ k ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
begin
i := ( k - 4 ) + j ;
r [ i ] := md ( r [ i ] - md ( f * u [ j ] ) )
end end
end end ;
begin if 0 < 4 then for k := 0 , k + 1 while k < 4 do out ( r [ k ] ) end ;

out ( g [ 0 ] ) ;
out ( g [ 1 ] ) ;

begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do
begin
w [ k ] := 0 ;
begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do
begin
j := k - i ;
if ( j >= 0 ) & ( j <= 5 ) then w [ k ] := md ( w [ k ] + md ( u [ i ] * v [ j ] ) )
end end ;
out ( w [ k ] )
end end
end
