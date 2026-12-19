begin
integer array W [ 1 : 10 , 1 : 10 ] , D [ 1 : 10 , 1 : 10 ] ;
integer array da [ 1 : 10 ] , db [ 1 : 10 ] ;
integer array hk [ 1 : 200 ] , hn [ 1 : 200 ] ;
integer hsize , topk , topn , r , u , v , i , j , k , s , t , total , count , inf ;

integer procedure md ( a , m ) ; value a , m ; integer a , m ;
md := a - ( ( a % m ) * m ) ;

integer procedure rulea ( w , x , y ) ; value w , x , y ; integer w , x , y ;
rulea := w ;

integer procedure ruleb ( w , x , y ) ; value w , x , y ; integer w , x , y ;
ruleb := ( w * w ) + ( ( 3 * x ) + y ) ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer c , p ;
hsize := hsize + 1 ;
c := hsize ;
up :
if c > 1 then
begin
p := c % 2 ;
if hk [ p ] > key then
begin
hk [ c ] := hk [ p ] ;
hn [ c ] := hn [ p ] ;
c := p ;
goto up
end
end ;
hk [ c ] := key ;
hn [ c ] := node
end ;

procedure pop ;
begin
integer q , c , key , node ;
topk := hk [ 1 ] ;
topn := hn [ 1 ] ;
key := hk [ hsize ] ;
node := hn [ hsize ] ;
hsize := hsize - 1 ;
q := 1 ;
down :
c := 2 * q ;
if c <= hsize then
begin
if c < hsize then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < key then
begin
hk [ q ] := hk [ c ] ;
hn [ q ] := hn [ c ] ;
q := c ;
goto down
end
end ;
if hsize > 0 then
begin
hk [ q ] := key ;
hn [ q ] := node
end
end ;

procedure dijkstra ( src , lf , dist ) ; value src ; integer src ; integer procedure lf ; integer array dist ;
begin
Boolean array done [ 1 : 10 ] ;
integer x , y , nd ;
begin if 1 < 11 then for x := 1 , x + 1 while x < 11 do
begin
dist [ x ] := - 1 ;
done [ x ] := false
end end ;
dist [ src ] := 0 ;
hsize := 0 ;
push ( 0 , src ) ;
next :
if hsize > 0 then
begin
pop ;
x := topn ;
nd := topk ;
if ! done [ x ] then
begin
done [ x ] := true ;
begin if 1 < 11 then for y := 1 , y + 1 while y < 11 do
begin
if W [ x , y ] > 0 then
begin
nd := dist [ x ] + lf ( W [ x , y ] , x , y ) ;
if ( dist [ y ] < 0 ) | ( nd < dist [ y ] ) then
begin
dist [ y ] := nd ;
push ( nd , y )
end
end
end end
end ;
goto next
end
end ;

inf := 1000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
W [ u , v ] := 0 ;
if u != v then
begin
r := md ( ( 75 * r ) + 74 , 65537 ) ;
if md ( r , 5 ) <= 1 then W [ u , v ] := md ( r , 17 ) + 1
end
end end end ;

dijkstra ( 1 , rulea , da ) ;
dijkstra ( 1 , ruleb , db ) ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
begin
D [ i , j ] := inf ;
if W [ i , j ] > 0 then D [ i , j ] := ruleb ( W [ i , j ] , i , j ) ;
if i = j then D [ i , j ] := 0
end end end ;

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
begin
if ( D [ i , k ] + D [ k , j ] ) < D [ i , j ] then
D [ i , j ] := D [ i , k ] + D [ k , j ]
end end end end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
outinteger ( 1 , da [ i ] ) ;
outstring ( 1 , "\n" )
end end ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
outinteger ( 1 , db [ i ] ) ;
outstring ( 1 , "\n" )
end end ;

count := 0 ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do
begin
total := 0 ;
begin if 1 < 11 then for t := 1 , t + 1 while t < 11 do
begin
if D [ s , t ] < inf then
begin
total := total + D [ s , t ] ;
if s != t then count := count + 1
end
end end ;
outinteger ( 1 , total ) ;
outstring ( 1 , "\n" )
end end ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end
