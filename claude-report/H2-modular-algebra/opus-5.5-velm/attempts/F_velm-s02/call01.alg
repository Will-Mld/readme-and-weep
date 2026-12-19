begin
integer p ;
p := 32003 ;
begin
integer array a , c [ 1 : 6 , 1 : 6 ] , m [ 1 : 6 , 1 : 13 ] , b , piv [ 1 : 6 ] , pp , u , v , w , t , f , g [ 0 : 11 ] ;
integer i , j , k , x , s , d , q , df , dg ;

integer procedure md ( n ) ; value n ; integer n ;
begin integer r ;
r := n - ( ( n % p ) * p ) ;
md := if r < 0 then r + p else r
end ;

integer procedure mul ( y , z ) ; value y , z ; integer y , z ;
mul := md ( y * z ) ;

integer procedure inv ( y ) ; value y ; integer y ;
begin integer e , r , z ;
e := p - 2 ; r := 1 ; z := md ( y ) ;
for e := e while e > 0 do
begin
if ( e - ( ( e % 2 ) * 2 ) ) = 1 then r := mul ( r , z ) ;
z := mul ( z , z ) ;
e := e % 2
end ;
inv := r
end ;

procedure out ( n ) ; value n ; integer n ;
begin outinteger ( 1 , n ) ; outstring ( 1 , "\n" ) end ;

procedure clear ( h ) ; integer array h ;
begin integer i ;
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do h [ i ] := 0 end
end ;


procedure mulin ( h , dh , c0 ) ; value dh , c0 ; integer array h ; integer dh , c0 ;
begin integer i , e ;
e := md ( c0 ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then dh + 1 else i + ( - 1 ) ) while qxc1x0 ( i > 0 ) do h [ i ] := md ( h [ i - 1 ] + ( e * h [ i ] ) ) end ;
h [ 0 ] := mul ( e , h [ 0 ] )
end ;

procedure pmul ( h , dh , l , dl , r ) ; value dh , dl ; integer array h , l , r ; integer dh , dl ;
begin integer i , j ;
clear ( r ) ;
begin if 0 < ( dh + 1 ) then for i := 0 , i + 1 while i < ( dh + 1 ) do
begin if 0 < ( dl + 1 ) then for j := 0 , j + 1 while j < ( dl + 1 ) do
r [ i + j ] := md ( r [ i + j ] + ( h [ i ] * l [ j ] ) ) end end
end ;


procedure prem ( h , dh , l , dl ) ; value dh , dl ; integer array h , l ; integer dh , dl ;
begin integer i , j , q , e ;
e := inv ( l [ dl ] ) ;
begin if dh > ( dl - 1 ) then for i := dh , i + ( - 1 ) while i > ( dl - 1 ) do
begin
q := mul ( h [ i ] , e ) ;
begin if 0 < ( dl + 1 ) then for j := 0 , j + 1 while j < ( dl + 1 ) do
h [ ( i - dl ) + j ] := md ( h [ ( i - dl ) + j ] - ( q * l [ j ] ) ) end
end end
end ;

x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := md ( ( x * x ) + ( ( 7 * x ) + 3 ) ) ;
a [ i , j ] := x ; m [ i , j ] := x ;
m [ i , 7 + j ] := if i = j then 1 else 0
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
b [ i ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
m [ i , 7 ] := b [ i ]
end end ;


d := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
piv [ k ] := m [ k , k ] ;
d := mul ( d , piv [ k ] ) ;
q := inv ( piv [ k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do m [ k , j ] := mul ( m [ k , j ] , q ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
if i != k then
begin
q := m [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do m [ i , j ] := md ( m [ i , j ] - ( q * m [ k , j ] ) ) end
end end
end end ;
out ( d ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( m [ i , 7 ] ) end ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do out ( m [ 1 , 7 + j ] ) end ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do s := md ( s + ( a [ i , k ] * a [ k , j ] ) ) end ;
c [ i , j ] := s
end end end ;
s := 0 ; q := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
s := md ( s + c [ i , i ] ) ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do q := md ( q + c [ i , j ] ) end
end end ;
out ( s ) ; out ( q ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( piv [ i ] ) end ;

clear ( pp ) ; clear ( u ) ; clear ( v ) ; clear ( w ) ; clear ( t ) ; clear ( f ) ; clear ( g ) ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do
pp [ i ] := md ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) end ;
u [ 0 ] := 1 ;
mulin ( u , 0 , - 3 ) ; mulin ( u , 1 , 7 ) ; mulin ( u , 2 , - 12 ) ; mulin ( u , 3 , 4 ) ;
t [ 0 ] := 1 ;
mulin ( t , 0 , - 3 ) ; mulin ( t , 1 , - 12 ) ; mulin ( t , 2 , - 2 ) ;
w [ 0 ] := 9 ; w [ 1 ] := 5 ; w [ 2 ] := 1 ;
pmul ( t , 3 , w , 2 , v ) ;

prem ( pp , 9 , u , 4 ) ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( pp [ i ] ) end ;

begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do begin f [ i ] := v [ i ] ; g [ i ] := u [ i ] end end ;
df := 5 ; dg := 4 ;
for k := 0 while dg >= 0 do
begin
prem ( f , df , g , dg ) ;
d := - 1 ;
begin if 0 < dg then for i := 0 , i + 1 while i < dg do if f [ i ] != 0 then d := i end ;
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do
begin s := f [ i ] ; f [ i ] := g [ i ] ; g [ i ] := s end end ;
df := dg ; dg := d
end ;
q := inv ( f [ df ] ) ;
out ( mul ( f [ 0 ] , q ) ) ; out ( mul ( f [ 1 ] , q ) ) ;

pmul ( u , 4 , v , 5 , w ) ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( w [ i ] ) end ;

outstring ( 1 , "CHECK\n" ) ;
outinteger ( 1 , df ) ; outinteger ( 1 , a [ 1 , 1 ] ) ; outinteger ( 1 , a [ 1 , 2 ] ) ;
begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do outinteger ( 1 , u [ i ] ) end ;
begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do outinteger ( 1 , v [ i ] ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
s := 0 ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do s := md ( s + ( a [ i , j ] * m [ j , 7 ] ) ) end ;
outinteger ( 1 , s - b [ i ] ) ;
s := 0 ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do s := md ( s + ( m [ 1 , 7 + j ] * a [ j , i ] ) ) end ;
outinteger ( 1 , s )
end end ;
for k := 3 , 12 , - 7 , - 4 do
begin
s := 0 ; q := 0 ;
begin if 9 > ( - 1 ) then for i := 9 , i + ( - 1 ) while i > ( - 1 ) do
s := md ( ( s * k ) + ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) ) end ;
begin if 3 > ( - 1 ) then for i := 3 , i + ( - 1 ) while i > ( - 1 ) do q := md ( ( q * k ) + pp [ i ] ) end ;
outinteger ( 1 , s - q )
end
end
end
