begin
integer p , i , j , k , t , x , f , s , det , dr , ds ;
integer array A [ 1 : 6 , 1 : 6 ] , W [ 1 : 6 , 1 : 13 ] , d [ 1 : 6 ] , P , U , V , T , Q , R , S , G [ 0 : 11 ] ;

integer procedure md ( x ) ; value x ; integer x ;
begin integer r ;
r := x - ( ( x % p ) * p ) ;
if r < 0 then r := r + p ;
md := r
end ;

integer procedure inv ( a ) ; value a ; integer a ;
begin integer r , e ;
r := 1 ; e := p - 2 ;
L : if e > 0 then begin
if e != ( ( e % 2 ) * 2 ) then r := md ( r * a ) ;
a := md ( a * a ) ;
e := e % 2 ;
goto L
end ;
inv := r
end ;

procedure out ( v ) ; value v ; integer v ;
begin outinteger ( 1 , v ) ; outstring ( 1 , "\n" ) end ;

procedure mullin ( q , n , c ) ; value n , c ; integer array q ; integer n , c ;
begin integer i ;
q [ n + 1 ] := 0 ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then n + 1 else i + ( - 1 ) ) while qxc1x0 ( i > 0 ) do q [ i ] := md ( q [ i - 1 ] + ( c * q [ i ] ) ) end ;
q [ 0 ] := md ( c * q [ 0 ] )
end ;

procedure polymul ( a , n , b , m , c ) ; value n , m ; integer array a , b , c ; integer n , m ;
begin integer i , j ;
begin if 0 < ( n + ( m + 1 ) ) then for i := 0 , i + 1 while i < ( n + ( m + 1 ) ) do c [ i ] := 0 end ;
begin if 0 < ( n + 1 ) then for i := 0 , i + 1 while i < ( n + 1 ) do
begin if 0 < ( m + 1 ) then for j := 0 , j + 1 while j < ( m + 1 ) do
c [ i + j ] := md ( c [ i + j ] + ( a [ i ] * b [ j ] ) ) end end
end ;

procedure polyrem ( a , n , b , m ) ; value n , m ; integer array a , b ; integer n , m ;
begin integer i , j , f , v ;
v := inv ( b [ m ] ) ;
begin if n > ( m - 1 ) then for i := n , i + ( - 1 ) while i > ( m - 1 ) do begin
f := md ( a [ i ] * v ) ;
begin if 0 < ( m + 1 ) then for j := 0 , j + 1 while j < ( m + 1 ) do
a [ ( i - m ) + j ] := md ( a [ ( i - m ) + j ] - ( f * b [ j ] ) ) end
end end
end ;

p := 32003 ;
x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do begin
x := md ( ( x * x ) + ( ( 7 * x ) + 3 ) ) ;
A [ i , j ] := x
end end end ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do begin
W [ i , j ] := A [ i , j ] ;
W [ i , j + 6 ] := if i = j then 1 else 0
end end ;
W [ i , 13 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) )
end end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do begin
d [ k ] := W [ k , k ] ;
det := md ( det * d [ k ] ) ;
f := inv ( d [ k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do W [ k , j ] := md ( W [ k , j ] * f ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
if i != k then begin
f := W [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do W [ i , j ] := md ( W [ i , j ] - ( f * W [ k , j ] ) ) end
end end
end end ;

out ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( W [ i , 13 ] ) end ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do out ( W [ 1 , j + 6 ] ) end ;

t := 0 ; s := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do begin
f := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do f := md ( f + ( A [ i , k ] * A [ k , j ] ) ) end ;
s := md ( s + f ) ;
if i = j then t := md ( t + f )
end end end ;
out ( t ) ; out ( s ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( d [ i ] ) end ;

begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do P [ t ] := md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) end ;
U [ 0 ] := 1 ;
mullin ( U , 0 , p - 3 ) ; mullin ( U , 1 , 7 ) ; mullin ( U , 2 , p - 12 ) ; mullin ( U , 3 , 4 ) ;
T [ 0 ] := 1 ;
mullin ( T , 0 , p - 3 ) ; mullin ( T , 1 , p - 12 ) ; mullin ( T , 2 , p - 2 ) ;
Q [ 0 ] := 9 ; Q [ 1 ] := 5 ; Q [ 2 ] := 1 ;
polymul ( T , 3 , Q , 2 , V ) ;

polyrem ( P , 9 , U , 4 ) ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( P [ i ] ) end ;

begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do R [ i ] := S [ i ] := 0 end ;
begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do R [ i ] := V [ i ] end ;
begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do S [ i ] := U [ i ] end ;
dr := 5 ; ds := 4 ;
EU :
polyrem ( R , dr , S , ds ) ;
k := ds - 1 ;
DG : if k >= 0 then begin
if R [ k ] = 0 then begin k := k - 1 ; goto DG end
end ;
if k >= 0 then begin
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do begin
t := R [ i ] ; R [ i ] := S [ i ] ; S [ i ] := t
end end ;
dr := ds ; ds := k ;
goto EU
end ;
f := inv ( S [ ds ] ) ;
out ( md ( S [ 0 ] * f ) ) ; out ( md ( S [ 1 ] * f ) ) ;

polymul ( U , 4 , V , 5 , G ) ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( G [ i ] ) end ;

outstring ( 1 , "checks\n" ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin
f := 0 ; s := 0 ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do begin
f := md ( f + ( A [ i , j ] * W [ j , 13 ] ) ) ;
s := md ( s + ( W [ 1 , j + 6 ] * A [ j , i ] ) ) end end ;
outinteger ( 1 , f ) ; outinteger ( 1 , s ) ; outinteger ( 1 , A [ 1 , i ] ) ; outinteger ( 1 , U [ i - 1 ] ) ; outinteger ( 1 , V [ i - 1 ] ) ; outstring ( 1 , "\n" )
end end ;
outinteger ( 1 , ds )
end
