begin
integer n , m1 , inf , r , u , v , k , s , cnt ;
integer array w , d [ 1 : 10 , 1 : 10 ] ;
integer array dist [ 1 : 10 ] ;

integer procedure mod ( a , m ) ; value a , m ; integer a , m ;
mod := a - ( ( a % m ) * m ) ;

integer procedure rulea ( w , u , v ) ; value w , u , v ; integer w , u , v ;
rulea := w ;

integer procedure ruleb ( w , u , v ) ; value w , u , v ; integer w , u , v ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure line ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ; outstring ( 1 , "\n" )
end ;

procedure dijkstra ( rule , src ) ; value src ; integer procedure rule ; integer src ;
begin
integer size , x , key , nd , y ;
integer array hk , hn [ 1 : 199 ] ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer i , p ;
size := size + 1 ;
i := size ;
up :
if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > key then
begin
hk [ i ] := hk [ p ] ; hn [ i ] := hn [ p ] ;
i := p ;
goto up
end
end ;
hk [ i ] := key ; hn [ i ] := node
end ;

procedure pop ;
begin
integer i , c , lk , ln ;
key := hk [ 1 ] ; x := hn [ 1 ] ;
lk := hk [ size ] ; ln := hn [ size ] ;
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
if hk [ c ] < lk then
begin
hk [ i ] := hk [ c ] ; hn [ i ] := hn [ c ] ;
i := c ;
goto down
end
end ;
hk [ i ] := lk ; hn [ i ] := ln
end ;

begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do dist [ y ] := inf end ;
dist [ src ] := 0 ;
size := 0 ;
push ( 0 , src ) ;
next :
if size > 0 then
begin
pop ;
if key = dist [ x ] then
begin
begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do
begin
if w [ x , y ] > 0 then
begin
nd := key + rule ( w [ x , y ] , x , y ) ;
if nd < dist [ y ] then
begin
dist [ y ] := nd ;
push ( nd , y )
end
end
end end
end ;
goto next
end ;
begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do
begin
if dist [ y ] >= inf then line ( - 1 ) else line ( dist [ y ] )
end end
end ;

n := 10 ; inf := 1000000 ;

m1 := n + 1 ;
r := 2024 ;
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
w [ u , v ] := 0 ;
d [ u , v ] := inf ;
if u = v then d [ u , v ] := 0 else
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) <= 1 then
begin
w [ u , v ] := mod ( r , 17 ) + 1 ;
d [ u , v ] := ruleb ( w [ u , v ] , u , v )
end
end
end end end ;

dijkstra ( rulea , 1 ) ;
dijkstra ( ruleb , 1 ) ;

begin if 1 < m1 then for k := 1 , k + 1 while k < m1 do
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
if ( d [ u , k ] + d [ k , v ] ) < d [ u , v ] then
d [ u , v ] := d [ u , k ] + d [ k , v ]
end end end end ;

cnt := 0 ;
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin
s := 0 ;
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
if d [ u , v ] < inf then
begin
s := s + d [ u , v ] ;
if u != v then cnt := cnt + 1
end
end end ;
line ( s )
end end ;
line ( cnt )
end
