begin
integer r , u , v , k , s , t , sum , count , inf ;
integer array W [ 1 : 10 , 1 : 10 ] , D [ 1 : 10 , 1 : 10 ] , da [ 1 : 10 ] , db [ 1 : 10 ] ;

integer procedure rulea ( w , u , v ) ; value w , u , v ; integer w , u , v ;
rulea := w ;

integer procedure ruleb ( w , u , v ) ; value w , u , v ; integer w , u , v ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure dijkstra ( len , dist ) ; integer procedure len ; integer array dist ;
begin
integer size , i , x , key , v , nd ;
integer array hk [ 1 : 200 ] , hn [ 1 : 200 ] ;
Boolean array done [ 1 : 10 ] ;

procedure push ( kk , node ) ; value kk , node ; integer kk , node ;
begin
integer i , p ;
size := size + 1 ;
i := size ;
up :
if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > kk then
begin
hk [ i ] := hk [ p ] ; hn [ i ] := hn [ p ] ; i := p ;
goto up
end
end ;
hk [ i ] := kk ; hn [ i ] := node
end ;

procedure pop ( kk , node ) ; integer kk , node ;
begin
integer i , c , lk , ln ;
kk := hk [ 1 ] ; node := hn [ 1 ] ;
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
hk [ i ] := hk [ c ] ; hn [ i ] := hn [ c ] ; i := c ;
goto down
end
end ;
hk [ i ] := lk ; hn [ i ] := ln
end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
dist [ i ] := - 1 ; done [ i ] := false
end end ;
size := 0 ;
dist [ 1 ] := 0 ;
push ( 0 , 1 ) ;
next :
if size > 0 then
begin
pop ( key , x ) ;
if ! done [ x ] then
begin
done [ x ] := true ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if W [ x , v ] > 0 then
begin
nd := key + len ( W [ x , v ] , x , v ) ;
if dist [ v ] < 0 | nd < dist [ v ] then
begin
dist [ v ] := nd ;
push ( nd , v )
end
end end
end ;
goto next
end
end ;

inf := 100000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
W [ u , v ] := 0 ;
if u != v then
begin
r := ( 75 * r ) + 74 ;
r := r - ( 65537 * ( r % 65537 ) ) ;
if ( r - ( 5 * ( r % 5 ) ) ) <= 1 then
W [ u , v ] := ( r - ( 17 * ( r % 17 ) ) ) + 1
end
end end end ;

dijkstra ( rulea , da ) ;
dijkstra ( ruleb , db ) ;
begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin outinteger ( 1 , da [ k ] ) ; outstring ( 1 , "\n" ) end end ;
begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin outinteger ( 1 , db [ k ] ) ; outstring ( 1 , "\n" ) end end ;

begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
D [ u , v ] := if u = v then 0 else if W [ u , v ] > 0 then ruleb ( W [ u , v ] , u , v ) else inf
end end end ;
begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
t := D [ u , k ] + D [ k , v ] ;
if t < D [ u , v ] then D [ u , v ] := t
end end end end ;

count := 0 ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do
begin
sum := 0 ;
begin if 1 < 11 then for t := 1 , t + 1 while t < 11 do
if D [ s , t ] < inf then
begin
sum := sum + D [ s , t ] ;
if s != t then count := count + 1
end end ;
outinteger ( 1 , sum ) ; outstring ( 1 , "\n" )
end end ;
outinteger ( 1 , count ) ; outstring ( 1 , "\n" )
end
