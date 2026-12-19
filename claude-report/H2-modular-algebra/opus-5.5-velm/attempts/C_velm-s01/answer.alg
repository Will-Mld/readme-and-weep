begin
integer p , i , j , k , x , f , q , w , s , t , det , tr , tot , dF , dG ;
integer array A [ 1 : 6 , 1 : 6 ] , W [ 1 : 6 , 1 : 13 ] , d [ 1 : 6 ] ;
integer array R [ 0 : 9 ] , U [ - 2 : 10 ] , V [ - 2 : 10 ] , F [ - 2 : 10 ] , G [ - 2 : 10 ] , Q [ 0 : 9 ] ;

integer procedure md ( a ) ; value a ; integer a ;
begin integer r ;
r := a - ( ( a % p ) * p ) ;
if r < 0 then r := r + p ;
md := r
end ;

integer procedure inv ( a ) ; value a ; integer a ;
begin integer e , r , b ;
e := p - 2 ;
r := 1 ;
b := a ;
LP : if e > 0 then
begin
if ( e - ( ( e % 2 ) * 2 ) ) = 1 then r := md ( r * b ) ;
b := md ( b * b ) ;
e := e % 2 ;
goto LP
end ;
inv := r
end ;

procedure prt ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

procedure mulq ( a , b0 , b1 , b2 ) ; value b0 , b1 , b2 ; integer array a ; integer b0 , b1 , b2 ;
begin integer m ;
begin if 10 > ( - 1 ) then for m := 10 , m + ( - 1 ) while m > ( - 1 ) do
a [ m ] := md ( ( a [ m ] * b0 ) + ( ( a [ m - 1 ] * b1 ) + ( a [ m - 2 ] * b2 ) ) ) end
end ;

p := 32003 ;

x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := md ( ( x * x ) + ( ( 7 * x ) + 3 ) ) ;
A [ i , j ] := x
end end end ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
W [ i , j ] := A [ i , j ] ;
W [ i , j + 7 ] := 0
end end ;
W [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
W [ i , i + 7 ] := 1
end end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
d [ k ] := W [ k , k ] ;
det := md ( det * d [ k ] ) ;
w := inv ( d [ k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
W [ k , j ] := md ( W [ k , j ] * w ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
if i != k then
begin
f := W [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
W [ i , j ] := md ( W [ i , j ] - ( f * W [ k , j ] ) ) end
end end
end end ;

prt ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do prt ( W [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do prt ( W [ 1 , j ] ) end ;

tr := 0 ;
tot := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
s := md ( s + ( A [ i , k ] * A [ k , j ] ) ) end ;
tot := md ( tot + s ) ;
if i = j then tr := md ( tr + s )
end end end ;
prt ( tr ) ;
prt ( tot ) ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do prt ( d [ i ] ) end ;

begin if - 2 < 11 then for i := - 2 , i + 1 while i < 11 do
begin
U [ i ] := 0 ;
V [ i ] := 0
end end ;
U [ 0 ] := 1 ;
V [ 0 ] := 1 ;
mulq ( U , - 3 , 1 , 0 ) ;
mulq ( U , 7 , 1 , 0 ) ;
mulq ( U , - 12 , 1 , 0 ) ;
mulq ( U , 4 , 1 , 0 ) ;
mulq ( V , - 3 , 1 , 0 ) ;
mulq ( V , - 12 , 1 , 0 ) ;
mulq ( V , 9 , 5 , 1 ) ;
mulq ( V , - 2 , 1 , 0 ) ;

begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do
R [ t ] := md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) end ;
begin if 9 > 3 then for i := 9 , i + ( - 1 ) while i > 3 do
begin
q := R [ i ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
R [ ( i - 4 ) + j ] := md ( R [ ( i - 4 ) + j ] - ( q * U [ j ] ) ) end
end end ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do prt ( R [ i ] ) end ;

begin if - 2 < 11 then for i := - 2 , i + 1 while i < 11 do
begin
F [ i ] := V [ i ] ;
G [ i ] := U [ i ]
end end ;
dF := 5 ;
dG := 4 ;
EU : if dF >= dG then
begin
q := md ( F [ dF ] * inv ( G [ dG ] ) ) ;
begin if 0 < ( dG + 1 ) then for j := 0 , j + 1 while j < ( dG + 1 ) do
F [ ( dF - dG ) + j ] := md ( F [ ( dF - dG ) + j ] - ( q * G [ j ] ) ) end ;
TR : if dF >= 0 then
begin
if F [ dF ] = 0 then
begin
dF := dF - 1 ;
goto TR
end
end ;
goto EU
end ;
if dF >= 0 then
begin
begin if 0 < 11 then for j := 0 , j + 1 while j < 11 do
begin
t := F [ j ] ;
F [ j ] := G [ j ] ;
G [ j ] := t
end end ;
t := dF ;
dF := dG ;
dG := t ;
goto EU
end ;
w := inv ( G [ dG ] ) ;
prt ( md ( G [ 0 ] * w ) ) ;
prt ( md ( G [ 1 ] * w ) ) ;

begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do Q [ i ] := 0 end ;
begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do
begin if 0 < 6 then for j := 0 , j + 1 while j < 6 do
Q [ i + j ] := md ( Q [ i + j ] + ( U [ i ] * V [ j ] ) ) end end ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do prt ( Q [ i ] ) end
end
