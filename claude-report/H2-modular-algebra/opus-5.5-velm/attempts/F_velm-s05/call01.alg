begin
integer p , i , j , k , t , x , d , s , f , df , dg , n ;
integer array a [ 1 : 6 , 1 : 6 ] , m [ 1 : 6 , 1 : 13 ] , piv [ 1 : 6 ] , c , u , v , g , h , w [ - 2 : 11 ] ;

integer procedure md ( x ) ; value x ; integer x ;
begin integer r ;
r := x - ( ( x % p ) * p ) ;
if r < 0 then r := r + p ;
md := r
end ;

integer procedure inv ( x ) ; value x ; integer x ;
begin integer e , y , b ;
y := 1 ; b := md ( x ) ;
for e := p - 2 , e % 2 while e > 0 do
begin
if ( e - ( ( e % 2 ) * 2 ) ) != 0 then y := md ( y * b ) ;
b := md ( b * b )
end ;
inv := y
end ;

procedure pr ( x ) ; value x ; integer x ;
begin outinteger ( 1 , x ) ; outstring ( 1 , "\n" ) end ;

procedure clear ( a ) ; integer array a ;
begin integer k ;
begin if - 2 < 12 then for k := - 2 , k + 1 while k < 12 do a [ k ] := 0 end
end ;


procedure mulq ( a , e , f , g ) ; value e , f , g ; integer array a ; integer e , f , g ;
begin integer k ;
begin if 11 > ( - 1 ) then for k := 11 , k + ( - 1 ) while k > ( - 1 ) do
a [ k ] := md ( md ( e * a [ k ] ) + ( md ( f * a [ k - 1 ] ) + md ( g * a [ k - 2 ] ) ) ) end
end ;


procedure rem ( a , da , b , db ) ; value da , db ; integer array a , b ; integer da , db ;
begin integer i , j , q , l ;
l := inv ( b [ db ] ) ;
begin if da > ( db - 1 ) then for i := da , i + ( - 1 ) while i > ( db - 1 ) do
begin
q := md ( a [ i ] * l ) ;
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
a [ i + ( j - db ) ] := md ( a [ i + ( j - db ) ] - md ( q * b [ j ] ) ) end
end end
end ;

p := 32003 ;
x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := md ( 3 + ( x * ( x + 7 ) ) ) ;
a [ i , j ] := m [ i , j ] := x ;
m [ i , j + 7 ] := if i = j then 1 else 0
end end ;
m [ i , 7 ] := md ( 1 + ( i * ( 7 + ( 3 * i ) ) ) )
end end ;

d := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
piv [ k ] := m [ k , k ] ;
d := md ( d * piv [ k ] ) ;
f := inv ( piv [ k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do m [ k , j ] := md ( m [ k , j ] * f ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
if i != k then
begin
f := m [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
m [ i , j ] := md ( m [ i , j ] - md ( f * m [ k , j ] ) ) end
end end
end end ;

pr ( d ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do pr ( m [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do pr ( m [ 1 , j ] ) end ;

t := s := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do x := md ( x + md ( a [ i , k ] * a [ k , j ] ) ) end ;
s := md ( s + x ) ;
if i = j then t := md ( t + x )
end end end ;
pr ( t ) ; pr ( s ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do pr ( piv [ i ] ) end ;

clear ( c ) ; clear ( u ) ; clear ( v ) ; clear ( g ) ; clear ( h ) ; clear ( w ) ;
begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do c [ t ] := md ( 5 + ( t * ( 17 + ( 29 * ( t * t ) ) ) ) ) end ;
u [ 0 ] := 1 ;
mulq ( u , - 3 , 1 , 0 ) ; mulq ( u , 7 , 1 , 0 ) ; mulq ( u , - 12 , 1 , 0 ) ; mulq ( u , 4 , 1 , 0 ) ;
v [ 0 ] := 1 ;
mulq ( v , - 3 , 1 , 0 ) ; mulq ( v , - 12 , 1 , 0 ) ; mulq ( v , 9 , 5 , 1 ) ; mulq ( v , - 2 , 1 , 0 ) ;

outstring ( 1 , "chk P(3) P(12)\n" ) ;
for x := 3 , 12 do begin s := 0 ; begin if 9 > ( - 1 ) then for i := 9 , i + ( - 1 ) while i > ( - 1 ) do s := md ( c [ i ] + ( s * x ) ) end ; pr ( s ) end ;

rem ( c , 9 , u , 4 ) ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do pr ( c [ i ] ) end ;
outstring ( 1 , "chk R(3) R(12)\n" ) ;
for x := 3 , 12 do begin s := 0 ; begin if 3 > ( - 1 ) then for i := 3 , i + ( - 1 ) while i > ( - 1 ) do s := md ( c [ i ] + ( s * x ) ) end ; pr ( s ) end ;


begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do begin g [ i ] := v [ i ] ; h [ i ] := u [ i ] end end ;
dg := 5 ; df := 4 ;
next :
rem ( g , dg , h , df ) ;
n := df - 1 ;
down : if n >= 0 then begin if g [ n ] = 0 then begin n := n - 1 ; goto down end end ;
if n >= 0 then
begin
begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do
begin x := g [ i ] ; g [ i ] := h [ i ] ; h [ i ] := x end end ;
dg := df ; df := n ;
goto next
end ;
f := inv ( h [ df ] ) ;
pr ( md ( h [ 0 ] * f ) ) ; pr ( md ( h [ 1 ] * f ) ) ;

begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do
begin if 0 < 6 then for j := 0 , j + 1 while j < 6 do
w [ i + j ] := md ( w [ i + j ] + md ( u [ i ] * v [ j ] ) ) end end ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do pr ( w [ i ] ) end ;

outstring ( 1 , "chk sum w, df, u, v, Ax-b, inv row*A, first a\n" ) ;
s := 0 ; begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do s := md ( s + w [ i ] ) end ; pr ( s ) ; pr ( df ) ;
begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do outinteger ( 1 , u [ i ] ) end ; outstring ( 1 , "\n" ) ;
begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do outinteger ( 1 , v [ i ] ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin s := 0 ; begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do s := md ( s + md ( a [ i , j ] * m [ j , 7 ] ) ) end ; outinteger ( 1 , s ) end end ; outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin s := 0 ; begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do s := md ( s + md ( a [ j , i ] * m [ 1 , j + 7 ] ) ) end ; outinteger ( 1 , s ) end end ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , a [ 1 , 1 ] ) ; outinteger ( 1 , a [ 1 , 2 ] ) ; outinteger ( 1 , inv ( 2 ) ) ; outinteger ( 1 , md ( - 5 ) )
end
