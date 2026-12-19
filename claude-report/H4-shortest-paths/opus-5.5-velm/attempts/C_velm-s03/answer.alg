begin
integer n , inf , r , u , v , k , total , cnt ;
integer array w [ 1 : 10 , 1 : 10 ] , d [ 1 : 10 , 1 : 10 ] , res [ 1 : 10 ] ;

integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
mod := a - ( ( a % b ) * b ) ;

integer procedure rulea ( p , q , g ) ; value p , q , g ; integer p , q , g ;
rulea := g ;

integer procedure ruleb ( p , q , g ) ; value p , q , g ; integer p , q , g ;
ruleb := ( g * g ) + ( ( 3 * p ) + q ) ;

procedure outline ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

procedure dijkstra ( src , rule , dst ) ; value src ;
integer src ; integer procedure rule ; integer array dst ;
begin
integer array heapd [ 1 : 200 ] , heapn [ 1 : 200 ] ;
Boolean array done [ 1 : 10 ] ;
integer size , topd , topn , j , nd ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer i , p ;
size := size + 1 ;
i := size ;
up :
if i > 1 then
begin
p := i % 2 ;
if heapd [ p ] > key then
begin
heapd [ i ] := heapd [ p ] ;
heapn [ i ] := heapn [ p ] ;
i := p ;
goto up
end
end ;
heapd [ i ] := key ;
heapn [ i ] := node
end ;

procedure pop ;
begin
integer i , c , lastd , lastn ;
topd := heapd [ 1 ] ;
topn := heapn [ 1 ] ;
lastd := heapd [ size ] ;
lastn := heapn [ size ] ;
size := size - 1 ;
i := 1 ;
down :
c := 2 * i ;
if c <= size then
begin
if c < size then
begin
if heapd [ c + 1 ] < heapd [ c ] then c := c + 1
end ;
if heapd [ c ] < lastd then
begin
heapd [ i ] := heapd [ c ] ;
heapn [ i ] := heapn [ c ] ;
i := c ;
goto down
end
end ;
heapd [ i ] := lastd ;
heapn [ i ] := lastn
end ;

begin if 1 < ( n + 1 ) then for j := 1 , j + 1 while j < ( n + 1 ) do
begin
dst [ j ] := inf ;
done [ j ] := false
end end ;
size := 0 ;
dst [ src ] := 0 ;
push ( 0 , src ) ;
next :
if size > 0 then
begin
pop ;
if ! done [ topn ] then
begin
done [ topn ] := true ;
begin if 1 < ( n + 1 ) then for j := 1 , j + 1 while j < ( n + 1 ) do
begin
if w [ topn , j ] > 0 then
begin
nd := topd + rule ( topn , j , w [ topn , j ] ) ;
if nd < dst [ j ] then
begin
dst [ j ] := nd ;
push ( nd , j )
end
end
end end
end ;
goto next
end
end ;

procedure printres ;
begin
integer i ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin
if res [ i ] = inf then outline ( - 1 ) else outline ( res [ i ] )
end end
end ;

n := 10 ;
inf := 1000000 ;
r := 2024 ;

begin if 1 < ( n + 1 ) then for u := 1 , u + 1 while u < ( n + 1 ) do
begin if 1 < ( n + 1 ) then for v := 1 , v + 1 while v < ( n + 1 ) do
begin
w [ u , v ] := 0 ;
if u != v then
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) < 2 then w [ u , v ] := mod ( r , 17 ) + 1
end
end end end ;

dijkstra ( 1 , rulea , res ) ;
printres ;
dijkstra ( 1 , ruleb , res ) ;
printres ;

begin if 1 < ( n + 1 ) then for u := 1 , u + 1 while u < ( n + 1 ) do
begin if 1 < ( n + 1 ) then for v := 1 , v + 1 while v < ( n + 1 ) do
begin
d [ u , v ] := inf ;
if w [ u , v ] > 0 then d [ u , v ] := ruleb ( u , v , w [ u , v ] ) ;
if u = v then d [ u , v ] := 0
end end end ;

begin if 1 < ( n + 1 ) then for k := 1 , k + 1 while k < ( n + 1 ) do
begin if 1 < ( n + 1 ) then for u := 1 , u + 1 while u < ( n + 1 ) do
begin if 1 < ( n + 1 ) then for v := 1 , v + 1 while v < ( n + 1 ) do
begin
if ( d [ u , k ] + d [ k , v ] ) < d [ u , v ] then
d [ u , v ] := d [ u , k ] + d [ k , v ]
end end end end ;

cnt := 0 ;
begin if 1 < ( n + 1 ) then for u := 1 , u + 1 while u < ( n + 1 ) do
begin
total := 0 ;
begin if 1 < ( n + 1 ) then for v := 1 , v + 1 while v < ( n + 1 ) do
begin
if d [ u , v ] < inf then
begin
total := total + d [ u , v ] ;
if u != v then cnt := cnt + 1
end
end end ;
outline ( total )
end end ;
outline ( cnt )
end
