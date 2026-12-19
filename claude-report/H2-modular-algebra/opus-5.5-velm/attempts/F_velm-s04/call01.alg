begin
integer p , i , j , k , t , x , f , s , det , dr , ds , g ;
integer array A , C [ 1 : 6 , 1 : 6 ] , W [ 1 : 6 , 1 : 13 ] , piv [ 1 : 6 ] , P [ 0 : 9 ] , U , V , R , S [ 0 : 11 ] , q [ 0 : 2 ] ;

integer procedure md ( z ) ; value z ; integer z ;
begin integer r ;
r := z - ( ( z % p ) * p ) ;
if r < 0 then r := r + p ;
md := r
end ;

integer procedure mul ( a , b ) ; value a , b ; integer a , b ;
mul := md ( a * b ) ;

integer procedure inv ( a ) ; value a ; integer a ;
begin integer e , r , d ;
e := p - 2 ; r := 1 ;
for d := 0 while e > 0 do
begin
if ( e - ( ( e % 2 ) * 2 ) ) = 1 then r := mul ( r , a ) ;
a := mul ( a , a ) ;
e := e % 2
end ;
inv := r
end ;

procedure out ( n ) ; value n ; integer n ;
begin outinteger ( 1 , n ) ; outstring ( 1 , "\n" ) end ;


procedure polmul ( a , da , b , db ) ; value da , db ; integer array a , b ; integer da , db ;
begin integer array c [ 0 : ( da + ( db + 1 ) ) - 1 ] ; integer i , j ;
begin if 0 < ( da + ( db + 1 ) ) then for i := 0 , i + 1 while i < ( da + ( db + 1 ) ) do c [ i ] := 0 end ;
begin if 0 < ( da + 1 ) then for i := 0 , i + 1 while i < ( da + 1 ) do
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
c [ i + j ] := md ( c [ i + j ] + mul ( md ( a [ i ] ) , md ( b [ j ] ) ) ) end end ;
begin if 0 < ( da + ( db + 1 ) ) then for i := 0 , i + 1 while i < ( da + ( db + 1 ) ) do a [ i ] := c [ i ] end
end ;


procedure polrem ( a , da , b , db ) ; value da , db ; integer array a , b ; integer da , db ;
begin integer li , k , j , h ;
li := inv ( b [ db ] ) ;
begin if da > ( db - 1 ) then for k := da , k + ( - 1 ) while k > ( db - 1 ) do
begin
h := mul ( a [ k ] , li ) ;
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
a [ j + ( k - db ) ] := md ( a [ j + ( k - db ) ] - mul ( h , b [ j ] ) ) end
end end
end ;

procedure lin ( a , da , c ) ; value da , c ; integer array a ; integer da , c ;
begin q [ 0 ] := c ; q [ 1 ] := 1 ; polmul ( a , da , q , 1 ) end ;

p := 32003 ;
x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := md ( ( x * x ) + ( ( 7 * x ) + 3 ) ) ;
A [ i , j ] := W [ i , j ] := x ;
W [ i , j + 7 ] := if i = j then 1 else 0
end end ;
W [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) )
end end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
piv [ k ] := W [ k , k ] ;
det := mul ( det , piv [ k ] ) ;
f := inv ( piv [ k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do W [ k , j ] := mul ( W [ k , j ] , f ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
if i != k then
begin
f := W [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
W [ i , j ] := md ( W [ i , j ] - mul ( f , W [ k , j ] ) ) end
end end
end end ;
out ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( W [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do out ( W [ 1 , j ] ) end ;

t := s := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
g := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do g := md ( g + mul ( A [ i , k ] , A [ k , j ] ) ) end ;
C [ i , j ] := g ;
s := md ( s + g ) ;
if i = j then t := md ( t + g )
end end end ;
out ( t ) ; out ( s ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( piv [ i ] ) end ;

begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do P [ t ] := md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) end ;
U [ 0 ] := 1 ;
lin ( U , 0 , - 3 ) ; lin ( U , 1 , 7 ) ; lin ( U , 2 , - 12 ) ; lin ( U , 3 , 4 ) ;
V [ 0 ] := 1 ;
lin ( V , 0 , - 3 ) ; lin ( V , 1 , - 12 ) ; lin ( V , 2 , - 2 ) ;
q [ 0 ] := 9 ; q [ 1 ] := 5 ; q [ 2 ] := 1 ;
polmul ( V , 3 , q , 2 ) ;

polrem ( P , 9 , U , 4 ) ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( P [ i ] ) end ;

begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do
begin R [ i ] := V [ i ] ; S [ i ] := if i < 5 then U [ i ] else 0 end end ;
dr := 5 ; ds := 4 ;
next :
polrem ( R , dr , S , ds ) ;
dr := ds - 1 ;
trim :
if dr >= 0 then
begin
if R [ dr ] = 0 then begin dr := dr - 1 ; goto trim end ;
begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do
begin t := R [ i ] ; R [ i ] := S [ i ] ; S [ i ] := t end end ;
t := dr ; dr := ds ; ds := t ;
goto next
end ;
f := inv ( S [ ds ] ) ;
out ( mul ( S [ 0 ] , f ) ) ; out ( mul ( S [ 1 ] , f ) ) ;

polmul ( U , 4 , V , 5 ) ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( U [ i ] ) end ;


outstring ( 1 , "check\n" ) ; out ( ds ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
g := s := 0 ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin g := md ( g + mul ( A [ i , j ] , W [ j , 7 ] ) ) ; s := md ( s + mul ( W [ 1 , j + 7 ] , A [ j , i ] ) ) end end ;
outinteger ( 1 , g ) ; outinteger ( 1 , ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ; out ( s )
end end
end
