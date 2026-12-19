begin
integer p , i , j , k , t , x , det , s1 , s2 , f , iv ;
integer array A [ 1 : 6 , 1 : 6 ] , C [ 1 : 6 , 1 : 6 ] , M [ 1 : 6 , 1 : 13 ] , b [ 1 : 6 ] , d [ 1 : 6 ] ;
integer array P [ 0 : 9 ] , U [ 0 : 9 ] , V [ 0 : 9 ] , W [ 0 : 9 ] , R [ 0 : 9 ] , S [ 0 : 9 ] , L [ 0 : 2 ] ;

integer procedure md ( a ) ; value a ; integer a ;
begin integer r ;
r := a - ( ( a % p ) * p ) ;
if r < 0 then r := r + p ;
md := r
end ;

integer procedure inv ( a ) ; value a ; integer a ;
begin integer r , q , e ;
r := 1 ; q := a ; e := p - 2 ;
for e := e while e > 0 do
begin
if ( e - ( ( e % 2 ) * 2 ) ) = 1 then r := md ( r * q ) ;
q := md ( q * q ) ;
e := e % 2
end ;
inv := r
end ;

procedure out ( v ) ; value v ; integer v ;
begin outinteger ( 1 , v ) ; outstring ( 1 , "\n" ) end ;

procedure pmul ( a , da , c , dc , res ) ; value da , dc ; integer array a , c , res ; integer da , dc ;
begin integer m , n ;
begin if 0 < 10 then for m := 0 , m + 1 while m < 10 do res [ m ] := 0 end ;
begin if 0 < ( da + 1 ) then for m := 0 , m + 1 while m < ( da + 1 ) do
begin if 0 < ( dc + 1 ) then for n := 0 , n + 1 while n < ( dc + 1 ) do
res [ m + n ] := md ( res [ m + n ] + md ( a [ m ] * c [ n ] ) ) end end
end ;

p := 32003 ;
x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := md ( ( x * x ) + ( ( 7 * x ) + 3 ) ) ;
A [ i , j ] := x
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do b [ i ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) end ;


begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
M [ i , j ] := A [ i , j ] ;
M [ i , j + 6 ] := if i = j then 1 else 0
end end ;
M [ i , 13 ] := b [ i ]
end end ;
det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
d [ k ] := M [ k , k ] ;
det := md ( det * d [ k ] ) ;
iv := inv ( M [ k , k ] ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
if i != k then
begin
f := md ( M [ i , k ] * iv ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
M [ i , j ] := md ( M [ i , j ] - md ( f * M [ k , j ] ) ) end
end end
end end ;
out ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( md ( M [ i , 13 ] * inv ( M [ i , i ] ) ) ) end ;
iv := inv ( M [ 1 , 1 ] ) ;
begin if 7 < 13 then for j := 7 , j + 1 while j < 13 do out ( md ( M [ 1 , j ] * iv ) ) end ;

s1 := 0 ; s2 := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
C [ i , j ] := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do C [ i , j ] := md ( C [ i , j ] + md ( A [ i , k ] * A [ k , j ] ) ) end ;
s2 := md ( s2 + C [ i , j ] ) ;
if i = j then s1 := md ( s1 + C [ i , j ] )
end end end ;
out ( s1 ) ; out ( s2 ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( d [ i ] ) end ;

begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do
begin
P [ t ] := md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) ;
U [ t ] := 0 ; V [ t ] := 0
end end ;

begin
procedure times ( Q , deg , c0 , c1 , c2 , dc ) ; value deg , c0 , c1 , c2 , dc ; integer array Q ; integer deg , c0 , c1 , c2 , dc ;
begin integer m ;
L [ 0 ] := md ( c0 ) ; L [ 1 ] := md ( c1 ) ; L [ 2 ] := md ( c2 ) ;
pmul ( Q , deg , L , dc , W ) ;
begin if 0 < 10 then for m := 0 , m + 1 while m < 10 do Q [ m ] := W [ m ] end
end ;
U [ 0 ] := 1 ; V [ 0 ] := 1 ;
times ( U , 0 , - 3 , 1 , 0 , 1 ) ;
times ( U , 1 , 7 , 1 , 0 , 1 ) ;
times ( U , 2 , - 12 , 1 , 0 , 1 ) ;
times ( U , 3 , 4 , 1 , 0 , 1 ) ;
times ( V , 0 , - 3 , 1 , 0 , 1 ) ;
times ( V , 1 , - 12 , 1 , 0 , 1 ) ;
times ( V , 2 , 9 , 5 , 1 , 2 ) ;
times ( V , 4 , - 2 , 1 , 0 , 1 )
end ;


begin integer m , n , q ;
begin if 0 < 10 then for m := 0 , m + 1 while m < 10 do R [ m ] := P [ m ] end ;
begin if 9 > 3 then for m := 9 , m + ( - 1 ) while m > 3 do
begin
q := md ( R [ m ] * inv ( U [ 4 ] ) ) ;
begin if 0 < 5 then for n := 0 , n + 1 while n < 5 do
R [ ( m - 4 ) + n ] := md ( R [ ( m - 4 ) + n ] - md ( q * U [ n ] ) ) end
end end ;
begin if 0 < 4 then for m := 0 , m + 1 while m < 4 do out ( R [ m ] ) end
end ;


begin integer m , n , q , da , db , tmp , lc ;
integer array E [ 0 : 9 ] , F [ 0 : 9 ] ;
begin if 0 < 10 then for m := 0 , m + 1 while m < 10 do begin E [ m ] := U [ m ] ; F [ m ] := V [ m ] end end ;
da := 4 ; db := 5 ;
again :
if db >= 0 then
begin
m := da ;
for m := m while m >= db do
begin
q := md ( E [ m ] * inv ( F [ db ] ) ) ;
begin if 0 < ( db + 1 ) then for n := 0 , n + 1 while n < ( db + 1 ) do
E [ ( m - db ) + n ] := md ( E [ ( m - db ) + n ] - md ( q * F [ n ] ) ) end ;
m := m - 1
end ;
begin if 0 < 10 then for m := 0 , m + 1 while m < 10 do
begin tmp := E [ m ] ; E [ m ] := F [ m ] ; F [ m ] := tmp end end ;
da := db ;
db := - 1 ;
begin if 0 < da then for m := 0 , m + 1 while m < da do if F [ m ] != 0 then db := m end ;
goto again
end ;
lc := inv ( E [ da ] ) ;
out ( md ( E [ 0 ] * lc ) ) ;
out ( md ( E [ 1 ] * lc ) )
end ;

pmul ( U , 4 , V , 5 , S ) ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( S [ i ] ) end
end
