begin
integer p , i , j , k , h , q , d , s , de , df , z ;
integer array a [ 0 : 7 , 0 : 7 ] , w [ 0 : 7 , 0 : 14 ] , b [ 0 : 7 ] ;
integer array t [ 0 : 11 ] , u [ 0 : 11 ] , v [ 0 : 11 ] , c [ 0 : 11 ] , r [ 0 : 11 ] ;
integer array e [ 0 : 11 ] , f [ 0 : 11 ] ;

integer procedure m ( x ) ; value x ; integer x ;
begin integer y ;
y := x - ( ( x % p ) * p ) ;
if y < 0 then y := y + p ;
m := y
end ;

integer procedure inv ( x ) ; value x ; integer x ;
begin integer y , g , n ;
y := 1 ; g := m ( x ) ; n := p - 2 ;
for n := n while n > 0 do
begin
if ( n - ( ( n % 2 ) * 2 ) ) = 1 then y := m ( y * g ) ;
g := m ( g * g ) ;
n := n % 2
end ;
inv := y
end ;

procedure mullin ( x ) ; value x ; integer x ;
begin integer y ;
begin if 11 > 0 then for y := 11 , y + ( - 1 ) while y > 0 do
t [ y ] := m ( t [ y - 1 ] + ( m ( x ) * t [ y ] ) ) end ;
t [ 0 ] := m ( m ( x ) * t [ 0 ] )
end ;

procedure nl ; outstring ( 1 , "\n" ) ;

p := 32003 ;
h := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
h := m ( ( h * h ) + ( ( 7 * h ) + 3 ) ) ;
a [ i , j ] := h ;
w [ i , j ] := h
end end ;
b [ i ] := m ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
w [ i , 7 ] := b [ i ] ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do w [ i , 7 + j ] := 0 end ;
w [ i , 7 + i ] := 1
end end ;

begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
q := inv ( w [ k , k ] ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then k + 1 else i + 1 ) while qxc1x0 ( i < 7 ) do
begin
h := m ( w [ i , k ] * q ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
w [ i , j ] := m ( w [ i , j ] - ( h * w [ k , j ] ) ) end
end end
end end ;
d := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
r [ k ] := w [ k , k ] ;
d := m ( d * w [ k , k ] )
end end ;
outinteger ( 1 , d ) ; nl ;

begin if 6 > 0 then for k := 6 , k + ( - 1 ) while k > 0 do
begin
q := inv ( w [ k , k ] ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do w [ k , j ] := m ( w [ k , j ] * q ) end ;
begin if 1 < k then for i := 1 , i + 1 while i < k do
begin
h := w [ i , k ] ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
w [ i , j ] := m ( w [ i , j ] - ( h * w [ k , j ] ) ) end
end end
end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , w [ i , 7 ] ) end ; nl ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , w [ 1 , 7 + i ] ) end ; nl ;

d := 0 ; s := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
h := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do h := m ( h + ( a [ i , k ] * a [ k , j ] ) ) end ;
s := m ( s + h ) ;
if i = j then d := m ( d + h )
end end end ;
outinteger ( 1 , d ) ; outinteger ( 1 , s ) ; nl ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , r [ i ] ) end ; nl ;

begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do t [ i ] := 0 end ;
t [ 0 ] := 1 ;
mullin ( 0 - 3 ) ; mullin ( 7 ) ; mullin ( 0 - 12 ) ; mullin ( 4 ) ;
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do begin u [ i ] := t [ i ] ; t [ i ] := 0 end end ;
t [ 0 ] := 9 ; t [ 1 ] := 5 ; t [ 2 ] := 1 ;
mullin ( 0 - 3 ) ; mullin ( 0 - 12 ) ; mullin ( 0 - 2 ) ;
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do v [ i ] := t [ i ] end ;

begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do
c [ i ] := m ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) end ;
begin if 9 > 3 then for k := 9 , k + ( - 1 ) while k > 3 do
begin
h := c [ k ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
c [ ( k - 4 ) + j ] := m ( c [ ( k - 4 ) + j ] - ( h * u [ j ] ) ) end
end end ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do outinteger ( 1 , c [ i ] ) end ; nl ;

begin if 0 < 11 then for i := 0 , i + 1 while i < 11 do begin e [ i + 1 ] := v [ i ] ; f [ i + 1 ] := u [ i ] end end ;
e [ 0 ] := 1 ; f [ 0 ] := 1 ;
de := 6 ; df := 5 ;
for z := 0 while df > 0 do
begin
q := inv ( f [ df ] ) ;
begin if de > ( df - 1 ) then for k := de , k + ( - 1 ) while k > ( df - 1 ) do
begin
h := m ( e [ k ] * q ) ;
begin if 1 < ( df + 1 ) then for j := 1 , j + 1 while j < ( df + 1 ) do
e [ ( k - df ) + j ] := m ( e [ ( k - df ) + j ] - ( h * f [ j ] ) ) end
end end ;
for z := 0 while e [ de ] = 0 do de := de - 1 ;
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do
begin h := e [ i ] ; e [ i ] := f [ i ] ; f [ i ] := h end end ;
h := de ; de := df ; df := h
end ;
q := inv ( e [ de ] ) ;
begin if 1 < de then for i := 1 , i + 1 while i < de do outinteger ( 1 , m ( e [ i ] * q ) ) end ; nl ;

begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do
begin
h := 0 ;
begin if 0 < ( k + 1 ) then for i := 0 , i + 1 while i < ( k + 1 ) do h := m ( h + ( u [ i ] * v [ k - i ] ) ) end ;
outinteger ( 1 , h )
end end ;
nl ;

outstring ( 1 , "CHECKS\n" ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
h := 0 ; d := 0 ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin h := m ( h + ( a [ i , j ] * w [ j , 7 ] ) ) ; d := m ( d + ( w [ 1 , 7 + j ] * a [ j , i ] ) ) end end ;
outinteger ( 1 , h ) ; outinteger ( 1 , b [ i ] ) ; outinteger ( 1 , d ) ; nl
end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do outinteger ( 1 , a [ i , j ] ) end ; nl end end ;
for z := 3 , 32003 - 7 , 12 , 32003 - 4 do
begin
h := 0 ; d := 0 ; s := 0 ;
begin if 9 > ( - 1 ) then for i := 9 , i + ( - 1 ) while i > ( - 1 ) do h := m ( m ( h * z ) + m ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) ) end ;
begin if 3 > ( - 1 ) then for i := 3 , i + ( - 1 ) while i > ( - 1 ) do d := m ( ( d * z ) + c [ i ] ) end ;
begin if 4 > ( - 1 ) then for i := 4 , i + ( - 1 ) while i > ( - 1 ) do s := m ( ( s * z ) + u [ i ] ) end ;
outinteger ( 1 , h ) ; outinteger ( 1 , d ) ; outinteger ( 1 , s ) ; nl
end ;
begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do outinteger ( 1 , v [ i ] ) end ; nl
end
