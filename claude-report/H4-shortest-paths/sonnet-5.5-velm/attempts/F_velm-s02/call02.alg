begin
integer u , v , r , a , s , t , k , i , j , inf , count , sum ;
integer array g , f [ 1 : 10 , 1 : 10 ] , dist [ 1 : 10 ] ;

integer procedure rulea ( u , v , w ) ; value u , v , w ; integer u , v , w ;
rulea := w ;

integer procedure ruleb ( u , v , w ) ; value u , v , w ; integer u , v , w ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure dijkstra ( src , len , d ) ; value src ; integer src ; integer procedure len ; integer array d ;
begin
integer array hk , hv [ 1 : 200 ] ;
integer size , x , key , y , nd , q ;

procedure swap ( p , c ) ; value p , c ; integer p , c ;
begin integer z ;
z := hk [ p ] ; hk [ p ] := hk [ c ] ; hk [ c ] := z ;
z := hv [ p ] ; hv [ p ] := hv [ c ] ; hv [ c ] := z
end ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin integer c ;
size := size + 1 ;
c := size ;
hk [ c ] := key ; hv [ c ] := node ;
up :
if c > 1 then
begin
if hk [ c ] < hk [ c % 2 ] then
begin
swap ( c % 2 , c ) ;
c := c % 2 ;
goto up
end
end
end ;

procedure take ;
begin integer p , c ;
key := hk [ 1 ] ; x := hv [ 1 ] ;
hk [ 1 ] := hk [ size ] ; hv [ 1 ] := hv [ size ] ;
size := size - 1 ;
p := 1 ;
down :
c := 2 * p ;
if c <= size then
begin
if c < size then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < hk [ p ] then
begin
swap ( p , c ) ;
p := c ;
goto down
end
end
end ;

begin if 1 < 11 then for q := 1 , q + 1 while q < 11 do d [ q ] := inf end ;
d [ src ] := 0 ;
size := 0 ;
push ( 0 , src ) ;
next :
if size > 0 then
begin
take ;
if key = d [ x ] then
begin if 1 < 11 then for y := 1 , y + 1 while y < 11 do
if g [ x , y ] > 0 then
begin
nd := key + len ( x , y , g [ x , y ] ) ;
if nd < d [ y ] then
begin
d [ y ] := nd ;
push ( nd , y )
end
end end ;
goto next
end
end ;

inf := 1000000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
g [ u , v ] := 0 ;
if u != v then
begin
a := ( 75 * r ) + 74 ;
r := a - ( 65537 * ( a % 65537 ) ) ;
if ( r - ( 5 * ( r % 5 ) ) ) <= 1 then
g [ u , v ] := ( r - ( 17 * ( r % 17 ) ) ) + 1
end
end end end ;

dijkstra ( 1 , rulea , dist ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
outinteger ( 1 , if dist [ i ] = inf then - 1 else dist [ i ] ) ; outstring ( 1 , "\n" )
end end ;
dijkstra ( 1 , ruleb , dist ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
outinteger ( 1 , if dist [ i ] = inf then - 1 else dist [ i ] ) ; outstring ( 1 , "\n" )
end end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
f [ i , j ] := if i = j then 0 else if g [ i , j ] > 0 then ruleb ( i , j , g [ i , j ] ) else inf end end ;
begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
if f [ i , k ] < inf & f [ k , j ] < inf then
begin
t := f [ i , k ] + f [ k , j ] ;
if t < f [ i , j ] then f [ i , j ] := t
end end end end ;
count := 0 ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do
begin
sum := 0 ;
begin if 1 < 11 then for t := 1 , t + 1 while t < 11 do
if f [ s , t ] < inf then
begin
sum := sum + f [ s , t ] ;
if s != t then count := count + 1
end end ;
outinteger ( 1 , sum ) ; outstring ( 1 , "\n" )
end end ;
outinteger ( 1 , count ) ; outstring ( 1 , "\n" )
end
