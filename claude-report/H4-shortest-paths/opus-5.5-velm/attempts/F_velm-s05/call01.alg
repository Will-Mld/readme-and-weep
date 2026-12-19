begin
integer inf , r , u , v , k , s , sum , cnt ;
integer array g , d [ 1 : 10 , 1 : 10 ] , dist [ 1 : 10 ] ;

integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
mod := a - ( ( a % b ) * b ) ;

integer procedure lenA ( w , u , v ) ; value w , u , v ; integer w , u , v ;
lenA := w ;

integer procedure lenB ( w , u , v ) ; value w , u , v ; integer w , u , v ;
lenB := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure out ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

procedure dijkstra ( src , len , dst ) ; value src ;
integer src ; integer procedure len ; integer array dst ;
begin
integer size , x , y , dx , nd , dummy ;
integer array hk , hn [ 1 : 200 ] ;

procedure swap ( i , j ) ; value i , j ; integer i , j ;
begin
integer t ;
t := hk [ i ] ; hk [ i ] := hk [ j ] ; hk [ j ] := t ;
t := hn [ i ] ; hn [ i ] := hn [ j ] ; hn [ j ] := t
end ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer i , p ;
size := size + 1 ;
hk [ size ] := key ;
hn [ size ] := node ;
i := size ;
up :
if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > hk [ i ] then
begin
swap ( p , i ) ;
i := p ;
goto up
end
end
end ;

procedure pop ( key , node ) ; integer key , node ;
begin
integer i , c ;
key := hk [ 1 ] ;
node := hn [ 1 ] ;
hk [ 1 ] := hk [ size ] ;
hn [ 1 ] := hn [ size ] ;
size := size - 1 ;
i := 1 ;
down :
c := 2 * i ;
if c <= size then
begin
if c < size then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < hk [ i ] then
begin
swap ( c , i ) ;
i := c ;
goto down
end
end
end ;

begin if 1 < 11 then for x := 1 , x + 1 while x < 11 do dst [ x ] := inf end ;
size := 0 ;
dst [ src ] := 0 ;
push ( 0 , src ) ;
for dummy := 0 while size > 0 do
begin
pop ( dx , x ) ;
if dx = dst [ x ] then
begin
begin if 1 < 11 then for y := 1 , y + 1 while y < 11 do
if g [ x , y ] > 0 then
begin
nd := dx + len ( g [ x , y ] , x , y ) ;
if nd < dst [ y ] then
begin
dst [ y ] := nd ;
push ( nd , y )
end
end end
end
end
end ;

procedure show ;
begin
integer i ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
out ( if dist [ i ] = inf then - 1 else dist [ i ] ) end
end ;

inf := 1000000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
g [ u , v ] := 0 ;
d [ u , v ] := if u = v then 0 else inf ;
if u != v then
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) < 2 then
begin
g [ u , v ] := mod ( r , 17 ) + 1 ;
d [ u , v ] := lenB ( g [ u , v ] , u , v )
end
end
end end end ;

dijkstra ( 1 , lenA , dist ) ;
show ;
dijkstra ( 1 , lenB , dist ) ;
show ;

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if d [ u , k ] < inf & d [ k , v ] < inf then
begin
if ( d [ u , k ] + d [ k , v ] ) < d [ u , v ] then
d [ u , v ] := d [ u , k ] + d [ k , v ]
end end end end ;

cnt := 0 ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do
begin
sum := 0 ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if d [ s , v ] < inf then
begin
sum := sum + d [ s , v ] ;
if s != v then cnt := cnt + 1
end end ;
out ( sum )
end end ;
out ( cnt )
end
