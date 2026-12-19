begin
integer p , i , j , k , t , s , f , det , df , dg , dv ;
integer array a [ 0 : 9 , 0 : 9 ] , m [ 0 : 9 , 0 : 19 ] , x [ 0 : 19 ] ;
integer array u [ 0 : 19 ] , v [ 0 : 19 ] , w [ 0 : 19 ] , q [ 0 : 19 ] , l [ 0 : 19 ] , c [ 0 : 19 ] , r [ 0 : 19 ] ;

integer procedure md ( n ) ; value n ; integer n ;
begin integer z ;
z := n - ( ( n % p ) * p ) ;
if z < 0 then z := z + p ;
md := z
end ;

integer procedure inv ( n ) ; value n ; integer n ;
begin integer z , b , e ;
z := 1 ; b := md ( n ) ; e := p - 2 ;
for e := e while e > 0 do
begin
if ( e - ( ( e % 2 ) * 2 ) ) = 1 then z := md ( z * b ) ;
b := md ( b * b ) ;
e := e % 2
end ;
inv := z
end ;

procedure out ( n ) ; value n ; integer n ;
begin outinteger ( 1 , n ) ; outstring ( 1 , "\n" ) end ;

procedure mul ( a , da , b , db , c ) ; value da , db ; integer da , db ; integer array a , b , c ;
begin integer i , j ;
begin if 0 < ( ( da + db ) + 1 ) then for i := 0 , i + 1 while i < ( ( da + db ) + 1 ) do c [ i ] := 0 end ;
begin if 0 < ( da + 1 ) then for i := 0 , i + 1 while i < ( da + 1 ) do
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
c [ i + j ] := md ( c [ i + j ] + ( a [ i ] * b [ j ] ) ) end end
end ;

procedure copy ( a , b ) ; integer array a , b ;
begin integer i ;
begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do b [ i ] := a [ i ] end
end ;

procedure rem ( a , da , b , db ) ; value da , db ; integer da , db ; integer array a , b ;
begin integer i , j , h , y ;
y := inv ( b [ db ] ) ;
for i := da while ( i > db ) | ( i = db ) do
begin
h := md ( a [ i ] * y ) ;
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
a [ ( i - db ) + j ] := md ( a [ ( i - db ) + j ] - ( h * b [ j ] ) ) end ;
da := i - 1 ;
i := da
end
end ;

procedure lin ( a , d , e ) ; value d , e ; integer d , e ; integer array a ;
begin integer array b [ 0 : 4 ] , c [ 0 : 19 ] ;
integer i ;
begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do c [ i ] := 0 end ;
b [ 0 ] := md ( e ) ; b [ 1 ] := 1 ;
mul ( a , d , b , 1 , c ) ;
copy ( c , a )
end ;

p := 32003 ;
t := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
t := md ( md ( t * t ) + ( ( 7 * t ) + 3 ) ) ;
a [ i , j ] := t ; m [ i , j ] := t
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
m [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
m [ i , 7 + j ] := if i = j then 1 else 0 end
end end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
det := md ( det * m [ k , k ] ) ;
s := inv ( m [ k , k ] ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then k + 1 else i + 1 ) while qxc1x0 ( i < 7 ) do
begin
f := md ( m [ i , k ] * s ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
m [ i , j ] := md ( m [ i , j ] - ( f * m [ k , j ] ) ) end
end end
end end ;
out ( det ) ;

begin if 7 < 14 then for j := 7 , j + 1 while j < 14 do
begin
begin if 6 > 0 then for i := 6 , i + ( - 1 ) while i > 0 do
begin
s := m [ i , j ] ;
begin Boolean qxp2x0 ; Boolean procedure qxc2x0 ( c ) ; Boolean c ; begin qxp2x0 := false ; qxc2x0 := c end ; qxp2x0 := true ; for k := ( if qxp2x0 then i + 1 else k + 1 ) while qxc2x0 ( k < 7 ) do
s := md ( s - ( m [ i , k ] * x [ k ] ) ) end ;
x [ i ] := md ( s * inv ( m [ i , i ] ) )
end end ;
if j = 7 then
begin
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( x [ i ] ) end
end
else out ( x [ 1 ] ) ;
r [ j ] := x [ 1 ] ;
if j = 7 then begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do l [ i ] := x [ i ] end
end end ;

t := 0 ; f := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do s := md ( s + ( a [ i , k ] * a [ k , j ] ) ) end ;
f := md ( f + s ) ;
if i = j then t := md ( t + s )
end end end ;
out ( t ) ; out ( f ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( m [ i , i ] ) end ;

outstring ( 1 , "CHECK A*x: " ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin s := 0 ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do s := md ( s + ( a [ i , j ] * l [ j ] ) ) end ;
outinteger ( 1 , s ) end end ;
outstring ( 1 , "\nCHECK inv row: " ) ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin s := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do s := md ( s + ( r [ 7 + i ] * a [ i , j ] ) ) end ;
outinteger ( 1 , s ) end end ;
outstring ( 1 , "\n" ) ;

begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do u [ i ] := v [ i ] := q [ i ] := c [ i ] := 0 end ;
u [ 0 ] := 1 ;
lin ( u , 0 , - 3 ) ; lin ( u , 1 , 7 ) ; lin ( u , 2 , - 12 ) ; lin ( u , 3 , 4 ) ;
v [ 0 ] := 9 ; v [ 1 ] := 5 ; v [ 2 ] := 1 ;
lin ( v , 2 , - 3 ) ; lin ( v , 3 , - 12 ) ; lin ( v , 4 , - 2 ) ;
begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do
c [ t ] := md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) end ;
outstring ( 1 , "CHECK U: " ) ; begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do outinteger ( 1 , u [ i ] ) end ;
outstring ( 1 , "\nCHECK V: " ) ; begin if 0 < 7 then for i := 0 , i + 1 while i < 7 do outinteger ( 1 , v [ i ] ) end ;
outstring ( 1 , "\nCHECK P: " ) ; begin if 0 < 11 then for i := 0 , i + 1 while i < 11 do outinteger ( 1 , c [ i ] ) end ;
outstring ( 1 , "\n" ) ;
rem ( c , 9 , u , 4 ) ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( c [ i ] ) end ;
outstring ( 1 , "CHECK P rem at 3: " ) ; outinteger ( 1 , md ( c [ 0 ] + ( 3 * ( c [ 1 ] + ( 3 * ( c [ 2 ] + ( 3 * c [ 3 ] ) ) ) ) ) ) ) ;
s := 0 ; begin if 9 > ( - 1 ) then for t := 9 , t + ( - 1 ) while t > ( - 1 ) do
s := md ( ( s * 3 ) + md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) ) end ;
outinteger ( 1 , s ) ; outstring ( 1 , "\n" ) ;

copy ( v , w ) ; copy ( u , q ) ;
df := 5 ; dg := 4 ;
for k := 0 while dg > ( - 1 ) do
begin
rem ( w , df , q , dg ) ;
dv := dg - 1 ;
for k := 0 while ( dv > ( - 1 ) ) & ( ( if dv > ( - 1 ) then w [ dv ] else 1 ) = 0 ) do dv := dv - 1 ;
copy ( w , l ) ; copy ( q , w ) ; copy ( l , q ) ;
df := dg ; dg := dv
end ;
s := inv ( w [ df ] ) ;
begin if 0 < df then for i := 0 , i + 1 while i < df do out ( md ( w [ i ] * s ) ) end ;

mul ( u , 4 , v , 5 , l ) ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( l [ i ] ) end
end
