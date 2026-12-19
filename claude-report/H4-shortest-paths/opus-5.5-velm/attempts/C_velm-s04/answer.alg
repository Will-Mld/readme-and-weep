begin
integer n , inf , r , u , v , k , cnt , sum ;
integer array wt , d [ 1 : 10 , 1 : 10 ] , dist [ 1 : 10 ] ;

integer procedure md ( a , m ) ; value a , m ; integer a , m ;
md := a - ( ( a % m ) * m ) ;

integer procedure rulea ( u , v , w ) ; value u , v , w ; integer u , v , w ;
rulea := w ;

integer procedure ruleb ( u , v , w ) ; value u , v , w ; integer u , v , w ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure print ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

procedure dijkstra ( src , len , dst ) ; value src ; integer src ; integer procedure len ; integer array dst ;
begin
integer array hk , hn [ 1 : 101 ] ;
Boolean array done [ 1 : 10 ] ;
integer size , a , b , ka , nd ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer i , p ;
size := size + 1 ;
i := size ;
up : if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > key then
begin
hk [ i ] := hk [ p ] ;
hn [ i ] := hn [ p ] ;
i := p ;
goto up
end
end ;
hk [ i ] := key ;
hn [ i ] := node
end ;

procedure pop ( key , node ) ; integer key , node ;
begin
integer i , c , lastk , lastn ;
key := hk [ 1 ] ;
node := hn [ 1 ] ;
lastk := hk [ size ] ;
lastn := hn [ size ] ;
size := size - 1 ;
i := 1 ;
down : c := 2 * i ;
if c <= size then
begin
if c < size then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < lastk then
begin
hk [ i ] := hk [ c ] ;
hn [ i ] := hn [ c ] ;
i := c ;
goto down
end
end ;
hk [ i ] := lastk ;
hn [ i ] := lastn
end ;

begin if 1 < ( n + 1 ) then for a := 1 , a + 1 while a < ( n + 1 ) do
begin
dst [ a ] := inf ;
done [ a ] := false
end end ;
size := 0 ;
dst [ src ] := 0 ;
push ( 0 , src ) ;
next : if size > 0 then
begin
pop ( ka , a ) ;
if ! done [ a ] then
begin
done [ a ] := true ;
begin if 1 < ( n + 1 ) then for b := 1 , b + 1 while b < ( n + 1 ) do
begin
if wt [ a , b ] > 0 then
begin
nd := ka + len ( a , b , wt [ a , b ] ) ;
if nd < dst [ b ] then
begin
dst [ b ] := nd ;
push ( nd , b )
end
end
end end
end ;
goto next
end
end ;

procedure show ;
begin
integer i ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin
if dist [ i ] = inf then print ( - 1 ) else print ( dist [ i ] )
end end
end ;

n := 10 ;
inf := 1000000000 ;
r := 2024 ;

begin if 1 < ( n + 1 ) then for u := 1 , u + 1 while u < ( n + 1 ) do
begin if 1 < ( n + 1 ) then for v := 1 , v + 1 while v < ( n + 1 ) do
begin
wt [ u , v ] := 0 ;
if u = v then d [ u , v ] := 0 else d [ u , v ] := inf ;
if u != v then
begin
r := md ( ( 75 * r ) + 74 , 65537 ) ;
if md ( r , 5 ) < 2 then
begin
wt [ u , v ] := md ( r , 17 ) + 1 ;
d [ u , v ] := ruleb ( u , v , wt [ u , v ] )
end
end
end end end ;

dijkstra ( 1 , rulea , dist ) ;
show ;
dijkstra ( 1 , ruleb , dist ) ;
show ;

begin if 1 < ( n + 1 ) then for k := 1 , k + 1 while k < ( n + 1 ) do
begin if 1 < ( n + 1 ) then for u := 1 , u + 1 while u < ( n + 1 ) do
begin if 1 < ( n + 1 ) then for v := 1 , v + 1 while v < ( n + 1 ) do
begin
if d [ u , k ] < inf & d [ k , v ] < inf then
begin
if ( d [ u , k ] + d [ k , v ] ) < d [ u , v ] then d [ u , v ] := d [ u , k ] + d [ k , v ]
end
end end end end ;

cnt := 0 ;
begin if 1 < ( n + 1 ) then for u := 1 , u + 1 while u < ( n + 1 ) do
begin
sum := 0 ;
begin if 1 < ( n + 1 ) then for v := 1 , v + 1 while v < ( n + 1 ) do
begin
if d [ u , v ] < inf then
begin
sum := sum + d [ u , v ] ;
if u != v then cnt := cnt + 1
end
end end ;
print ( sum )
end end ;
print ( cnt )
end
