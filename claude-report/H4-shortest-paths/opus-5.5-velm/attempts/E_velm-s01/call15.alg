begin
integer inf , r , u , v , s , cnt , sum ;
integer array wt [ 1 : 10 , 1 : 10 ] , dm [ 1 : 10 , 1 : 10 ] , dist [ 1 : 10 ] ;

integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
mod := a - ( ( a % b ) * b ) ;

integer procedure rulea ( w , p , q ) ; value w , p , q ; integer w , p , q ;
rulea := w ;

integer procedure ruleb ( w , p , q ) ; value w , p , q ; integer w , p , q ;
ruleb := ( w * w ) + ( ( 3 * p ) + q ) ;

procedure put ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

procedure dijkstra ( src , len , d ) ; value src ; integer src ; integer procedure len ; integer array d ;
begin
integer n , i , j , k , x , y , nd , dummy ;
integer array hk [ 1 : 199 ] , hn [ 1 : 199 ] ;
Boolean qxgo ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer c , p , kk , nn , z ;
Boolean up ;
kk := key ;
nn := node ;
n := n + 1 ;
c := n ;
up := c > 1 ;
for z := 0 while up do
begin
p := c % 2 ;
if hk [ p ] > kk then
begin
hk [ c ] := hk [ p ] ;
hn [ c ] := hn [ p ] ;
c := p ;
up := c > 1
end
else up := false
end ;
hk [ c ] := kk ;
hn [ c ] := nn
end ;

procedure pop ;
begin
integer c , p , kk , nn , z ;
Boolean down ;
x := hk [ 1 ] ;
y := hn [ 1 ] ;
kk := hk [ n ] ;
nn := hn [ n ] ;
n := n - 1 ;
p := 1 ;
down := n >= 2 ;
for z := 0 while down do
begin
c := 2 * p ;
if c < n then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < kk then
begin
hk [ p ] := hk [ c ] ;
hn [ p ] := hn [ c ] ;
p := c ;
down := ( 2 * p ) <= n
end
else down := false
end ;
hk [ p ] := kk ;
hn [ p ] := nn
end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do d [ i ] := inf end ;
n := 0 ;
d [ src ] := 0 ;
push ( 0 , src ) ;
for dummy := 0 while n > 0 do
begin
pop ;
if x = d [ y ] then
begin
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
begin
if wt [ y , j ] > 0 then
begin
nd := x + len ( wt [ y , j ] , y , j ) ;
if nd < d [ j ] then
begin
d [ j ] := nd ;
push ( nd , j )
end
end
end end
end
end
end ;

procedure floyd ( len ) ; integer procedure len ;
begin
integer i , j , k ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
begin
dm [ i , j ] := inf ;
if wt [ i , j ] > 0 then dm [ i , j ] := len ( wt [ i , j ] , i , j ) ;
if i = j then dm [ i , j ] := 0
end end end ;
begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
begin
if ( dm [ i , k ] + dm [ k , j ] ) < dm [ i , j ] then
dm [ i , j ] := dm [ i , k ] + dm [ k , j ]
end end end end
end ;

procedure show ;
begin
integer i ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
if dist [ i ] >= inf then put ( - 1 ) else put ( dist [ i ] )
end end
end ;

inf := 1000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
wt [ u , v ] := 0 ;
if u != v then
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) <= 1 then wt [ u , v ] := mod ( r , 17 ) + 1
end
end end end ;

begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do begin begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do outinteger ( 1 , wt [ u , v ] ) end ; outstring ( 1 , "\n" ) end end ;
floyd ( rulea ) ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do outinteger ( 1 , dm [ 1 , v ] ) end ;
floyd ( ruleb ) ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do outinteger ( 1 , dm [ 1 , v ] ) end ;
u := 5 ; put ( u ) ; outstring ( 1 , "\n----\n" ) ;

dijkstra ( 1 , rulea , dist ) ;
show ;
dijkstra ( 1 , ruleb , dist ) ;
show ;
floyd ( ruleb ) ;
cnt := 0 ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do
begin
sum := 0 ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
if dm [ s , v ] < inf then
begin
sum := sum + dm [ s , v ] ;
if s != v then cnt := cnt + 1
end
end end ;
put ( sum )
end end ;
put ( cnt )
end
