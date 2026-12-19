begin
real i , j , k , q , x , dp , df , dg ;
real array a [ 1 : 5 , 1 : 5 ] , m [ 1 : 5 , 1 : 12 ] , d [ 1 : 5 ] , c [ 0 : 8 ] , u [ 0 : 8 ] , v [ 0 : 8 ] , f [ 0 : 8 ] , g [ 0 : 8 ] ;

real procedure mod ( x ) ; real x ;
mod := x - ( entier ( x / 32003 ) * 32003 ) ;

real procedure inv ( x ) ; real x ;
begin
real r , e ;
r := 1 ; e := 32001 ;
next :
if e > 0 then
begin
if ( e - ( 2 * entier ( e / 2 ) ) ) = 1 then r := mod ( r * x ) ;
x := mod ( x * x ) ;
e := entier ( e / 2 ) ;
goto next
end ;
inv := r
end ;

real procedure sum ( i , lo , hi , e ) ; value i , e ; real i , lo , hi , e ;
begin
real s ;
s := 0 ; i := lo ;
next :
if i <= hi then
begin
s := mod ( s + e ) ;
i := i + 1 ;
goto next
end ;
sum := s
end ;

procedure show ( i , lo , hi , e ) ; value i , e ; real i , lo , hi , e ;
begin
i := lo ;
next :
if i <= hi then
begin
outinteger ( 1 , e ) ; outstring ( 1 , "\n" ) ;
i := i + 1 ;
goto next
end
end ;

procedure mulq ( f , a2 , a1 , a0 ) ; real array f ; real a2 , a1 , a0 ;
begin
real k ;
k := 9 ;
next :
f [ k ] := mod ( ( ( f [ k ] * a0 ) + ( if k > 0 then ( f [ k - 1 ] * a1 ) else 0 ) )
+ ( if k > 1 then ( f [ k - 2 ] * a2 ) else 0 ) ) ;
k := k - 1 ;
if k >= 0 then goto next
end ;

procedure reduce ( f , df , g , dg ) ; value df ; real array f , g ; real df , dg ;
begin
real q , j , w ;
w := inv ( g [ dg ] ) ;
next :
if df >= dg then
begin
q := mod ( f [ df ] * w ) ;
j := 0 ;
inner :
f [ ( df - dg ) + j ] := mod ( f [ ( df - dg ) + j ] - ( q * g [ j ] ) ) ;
j := j + 1 ;
if j <= dg then goto inner ;
df := df - 1 ;
goto next
end ;
trim :
if df >= 0 then
begin
if f [ df ] = 0 then
begin
df := df - 1 ;
goto trim
end
end
end ;

x := 12345 ;
i := 1 ;
rowa :
j := 1 ;
cola :
x := mod ( ( ( x * x ) + ( 7 * x ) ) + 3 ) ;
a [ i , j ] := x ;
m [ i , j ] := x ;
m [ i , j + 7 ] := if i = j then 1 else 0 ;
j := j + 1 ;
if j <= 6 then goto cola ;
m [ i , 7 ] := mod ( ( ( 3 * ( i * i ) ) + ( 7 * i ) ) + 1 ) ;
i := i + 1 ;
if i <= 6 then goto rowa ;

k := 1 ;
pivot :
d [ k ] := m [ k , k ] ;
q := inv ( d [ k ] ) ;
j := 1 ;
scale :
m [ k , j ] := mod ( m [ k , j ] * q ) ;
j := j + 1 ;
if j <= 13 then goto scale ;
i := 1 ;
elim :
if i != k then
begin
q := m [ i , k ] ;
j := 1 ;
sub :
m [ i , j ] := mod ( m [ i , j ] - ( q * m [ k , j ] ) ) ;
j := j + 1 ;
if j <= 13 then goto sub
end ;
i := i + 1 ;
if i <= 6 then goto elim ;
k := k + 1 ;
if k <= 6 then goto pivot ;

q := 1 ; k := 1 ;
deter :
q := mod ( q * d [ k ] ) ;
k := k + 1 ;
if k <= 6 then goto deter ;
show ( i , 1 , 1 , q ) ;
show ( i , 1 , 6 , m [ i , 7 ] ) ;
show ( j , 8 , 13 , m [ 1 , j ] ) ;
show ( dp , 1 , 1 , sum ( i , 1 , 6 , sum ( k , 1 , 6 , a [ i , k ] * a [ k , i ] ) ) ) ;
show ( dp , 1 , 1 , sum ( i , 1 , 6 , sum ( j , 1 , 6 , sum ( k , 1 , 6 , a [ i , k ] * a [ k , j ] ) ) ) ) ;
show ( i , 1 , 6 , d [ i ] ) ;

k := 0 ;
init :
c [ k ] := mod ( ( ( 29 * ( ( k * k ) * k ) ) + ( 17 * k ) ) + 5 ) ;
u [ k ] := v [ k ] := if k = 0 then 1 else 0 ;
k := k + 1 ;
if k <= 9 then goto init ;
mulq ( u , 0 , 1 , - 3 ) ; mulq ( u , 0 , 1 , 7 ) ; mulq ( u , 0 , 1 , - 12 ) ; mulq ( u , 0 , 1 , 4 ) ;
mulq ( v , 0 , 1 , - 3 ) ; mulq ( v , 0 , 1 , - 12 ) ; mulq ( v , 1 , 5 , 9 ) ; mulq ( v , 0 , 1 , - 2 ) ;
x := sum ( k , 0 , 9 , c [ k ] * ( 3 ^ k ) ) ;
dp := 9 ;
reduce ( c , dp , u , 4 ) ;
show ( i , 0 , 3 , c [ i ] ) ;

k := 0 ;
copy :
f [ k ] := u [ k ] ; g [ k ] := v [ k ] ;
k := k + 1 ;
if k <= 9 then goto copy ;
df := 4 ; dg := 5 ;
euclid :
reduce ( g , dg , f , df ) ;
if dg >= 0 then
begin
reduce ( f , df , g , dg ) ;
if df >= 0 then goto euclid
end ;
if dg < 0 then
show ( i , 0 , df - 1 , mod ( f [ i ] * inv ( f [ df ] ) ) )
else
show ( i , 0 , dg - 1 , mod ( g [ i ] * inv ( g [ dg ] ) ) ) ;

show ( k , 0 , 9 , sum ( j , 0 , k , u [ j ] * v [ k - j ] ) ) ;

outstring ( 1 , "CHECK\n" ) ;
outinteger ( 1 , x ) ; outinteger ( 1 , sum ( k , 0 , 3 , c [ k ] * ( 3 ^ k ) ) ) ; outstring ( 1 , "\n" ) ;
show ( i , 1 , 6 , sum ( j , 1 , 6 , a [ i , j ] * m [ j , 7 ] ) ) ;
show ( i , 1 , 6 , sum ( j , 1 , 6 , m [ 1 , j + 7 ] * a [ j , i ] ) ) ;
show ( i , 1 , 2 , a [ 1 , i ] ) ;
show ( i , 0 , 4 , u [ i ] ) ;
show ( i , 0 , 5 , v [ i ] ) ;
outreal ( 1 , 20 - ( 2 * 3 ) ) ; outreal ( 1 , 20 - ( 5 - 3 ) )
end
