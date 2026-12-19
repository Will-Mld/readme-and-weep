begin
integer p , i , j , k , x , f , det , s , t , da , db ;
integer array a [ 1 : 6 , 1 : 6 ] , m [ 1 : 6 , 1 : 13 ] , d [ 1 : 6 ] , c [ 0 : 9 ] , u , v , g , h [ - 2 : 13 ] ;

integer procedure md ( y ) ; value y ; integer y ;
begin integer r ;
r := y - ( ( y % p ) * p ) ;
md := if r < 0 then r + p else r
end ;

integer procedure inv ( y ) ; value y ; integer y ;
begin integer e , b , r ;
e := p - 2 ; b := md ( y ) ; r := 1 ;
for e := e while e > 0 do
begin
if e != ( ( e % 2 ) * 2 ) then r := md ( r * b ) ;
b := md ( b * b ) ;
e := e % 2
end ;
inv := r
end ;

procedure out ( y ) ; value y ; integer y ;
begin outinteger ( 1 , y ) ; outstring ( 1 , "\n" ) end ;


procedure times ( q , q0 , q1 , q2 ) ; value q0 , q1 , q2 ; integer array q ; integer q0 , q1 , q2 ;
begin integer n ;
begin if 12 > ( - 1 ) then for n := 12 , n + ( - 1 ) while n > ( - 1 ) do
q [ n ] := md ( md ( q0 * q [ n ] ) + ( md ( q1 * q [ n - 1 ] ) + md ( q2 * q [ n - 2 ] ) ) ) end
end ;


procedure reduce ( q , dq , w , dw ) ; value dq , dw ; integer array q , w ; integer dq , dw ;
begin integer n , l , z , li ;
li := inv ( w [ dw ] ) ;
begin if dq > ( dw - 1 ) then for n := dq , n + ( - 1 ) while n > ( dw - 1 ) do
begin
z := md ( q [ n ] * li ) ;
begin if 0 < ( dw + 1 ) then for l := 0 , l + 1 while l < ( dw + 1 ) do
q [ ( n - dw ) + l ] := md ( q [ ( n - dw ) + l ] - md ( z * w [ l ] ) ) end
end end
end ;

integer procedure deg ( q ) ; integer array q ;
begin integer n , r ;
r := - 1 ;
begin if 0 < 13 then for n := 0 , n + 1 while n < 13 do if q [ n ] != 0 then r := n end ;
deg := r
end ;

p := 32003 ;
x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := md ( 3 + ( x * ( x + 7 ) ) ) ;
a [ i , j ] := m [ i , j ] := x ;
m [ i , j + 7 ] := if i = j then 1 else 0
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
m [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) end ;


det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
d [ k ] := m [ k , k ] ;
det := md ( det * d [ k ] ) ;
f := inv ( d [ k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do m [ k , j ] := md ( m [ k , j ] * f ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
if i != k then
begin
f := m [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
m [ i , j ] := md ( m [ i , j ] - md ( f * m [ k , j ] ) ) end
end end
end end ;
out ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( m [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do out ( m [ 1 , j ] ) end ;

s := t := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
f := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do f := md ( f + md ( a [ i , k ] * a [ k , j ] ) ) end ;
s := md ( s + f ) ;
if i = j then t := md ( t + f )
end end end ;
out ( t ) ; out ( s ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( d [ i ] ) end ;

begin if - 2 < 14 then for i := - 2 , i + 1 while i < 14 do u [ i ] := v [ i ] := g [ i ] := h [ i ] := 0 end ;
u [ 0 ] := v [ 0 ] := 1 ;
times ( u , - 3 , 1 , 0 ) ; times ( u , 7 , 1 , 0 ) ;
times ( u , - 12 , 1 , 0 ) ; times ( u , 4 , 1 , 0 ) ;
times ( v , - 3 , 1 , 0 ) ; times ( v , - 12 , 1 , 0 ) ;
times ( v , 9 , 5 , 1 ) ; times ( v , - 2 , 1 , 0 ) ;

begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do
c [ i ] := md ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) end ;
reduce ( c , 9 , u , 4 ) ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( c [ i ] ) end ;


begin if 0 < 13 then for i := 0 , i + 1 while i < 13 do begin g [ i ] := v [ i ] ; h [ i ] := u [ i ] end end ;
da := deg ( g ) ; db := deg ( h ) ;
for k := 0 while db >= 0 do
begin
reduce ( g , da , h , db ) ;
begin if 0 < 13 then for i := 0 , i + 1 while i < 13 do
begin f := g [ i ] ; g [ i ] := h [ i ] ; h [ i ] := f end end ;
da := deg ( g ) ; db := deg ( h )
end ;
f := inv ( g [ da ] ) ;
out ( md ( g [ 0 ] * f ) ) ; out ( md ( g [ 1 ] * f ) ) ;

begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do
begin
s := 0 ;
begin if 0 < ( k + 1 ) then for i := 0 , i + 1 while i < ( k + 1 ) do s := md ( s + md ( u [ i ] * v [ k - i ] ) ) end ;
out ( s )
end end ;


outstring ( 1 , "check\n" ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
s := 0 ; t := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin s := md ( s + md ( a [ i , k ] * m [ k , 7 ] ) ) ;
t := md ( t + md ( m [ 1 , k + 7 ] * a [ k , i ] ) ) end end ;
out ( s ) ; out ( t )
end end ;
outinteger ( 1 , a [ 1 , 1 ] ) ; outinteger ( 1 , a [ 1 , 2 ] ) ;
begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do outinteger ( 1 , u [ i ] ) end ;
begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do outinteger ( 1 , v [ i ] ) end
end
