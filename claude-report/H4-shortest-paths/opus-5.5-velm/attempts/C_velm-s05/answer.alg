begin
integer n , inf , r , i , j , k , s , count ;
integer array g [ 1 : 10 , 1 : 10 ] , fw [ 1 : 10 , 1 : 10 ] , dist [ 1 : 10 ] ;

integer procedure modulo ( a , b ) ; value a , b ; integer a , b ;
modulo := a - ( ( a % b ) * b ) ;

integer procedure rulea ( u , v , w ) ; value u , v , w ; integer u , v , w ;
rulea := w ;

integer procedure ruleb ( u , v , w ) ; value u , v , w ; integer u , v , w ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure outnum ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

procedure dijkstra ( src , len , d ) ; value src ; integer src ; integer procedure len ; integer array d ;
begin
integer array heap [ 1 : 200 ] , key [ 1 : 200 ] ;
integer size , cur , kd , t , nd ;

procedure push ( node , dk ) ; value node , dk ; integer node , dk ;
begin
integer p , q ;
size := size + 1 ;
p := size ;
siftup :
if p > 1 then
begin
q := p % 2 ;
if key [ q ] > dk then
begin
heap [ p ] := heap [ q ] ;
key [ p ] := key [ q ] ;
p := q ;
goto siftup
end
end ;
heap [ p ] := node ;
key [ p ] := dk
end ;

procedure pop ( node , dk ) ; integer node , dk ;
begin
integer p , c , lastnode , lastkey ;
node := heap [ 1 ] ;
dk := key [ 1 ] ;
lastnode := heap [ size ] ;
lastkey := key [ size ] ;
size := size - 1 ;
p := 1 ;
siftdown :
c := 2 * p ;
if c <= size then
begin
if c < size then
begin
if key [ c + 1 ] < key [ c ] then c := c + 1
end ;
if key [ c ] < lastkey then
begin
heap [ p ] := heap [ c ] ;
key [ p ] := key [ c ] ;
p := c ;
goto siftdown
end
end ;
heap [ p ] := lastnode ;
key [ p ] := lastkey
end ;

begin if 1 < ( n + 1 ) then for t := 1 , t + 1 while t < ( n + 1 ) do d [ t ] := inf end ;
d [ src ] := 0 ;
size := 0 ;
push ( src , 0 ) ;
again :
if size > 0 then
begin
pop ( cur , kd ) ;
if kd = d [ cur ] then
begin
begin if 1 < ( n + 1 ) then for t := 1 , t + 1 while t < ( n + 1 ) do
begin
if g [ cur , t ] > 0 then
begin
nd := kd + len ( cur , t , g [ cur , t ] ) ;
if nd < d [ t ] then
begin
d [ t ] := nd ;
push ( t , nd )
end
end
end end
end ;
goto again
end
end ;

procedure printdist ( d ) ; integer array d ;
begin
integer t ;
begin if 1 < ( n + 1 ) then for t := 1 , t + 1 while t < ( n + 1 ) do
begin
if d [ t ] = inf then outnum ( - 1 ) else outnum ( d [ t ] )
end end
end ;

n := 10 ;
inf := 1000000000 ;

r := 2024 ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin if 1 < ( n + 1 ) then for j := 1 , j + 1 while j < ( n + 1 ) do
begin
g [ i , j ] := 0 ;
if i != j then
begin
r := modulo ( ( 75 * r ) + 74 , 65537 ) ;
if modulo ( r , 5 ) < 2 then g [ i , j ] := modulo ( r , 17 ) + 1
end
end end end ;

dijkstra ( 1 , rulea , dist ) ;
printdist ( dist ) ;
dijkstra ( 1 , ruleb , dist ) ;
printdist ( dist ) ;

begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin if 1 < ( n + 1 ) then for j := 1 , j + 1 while j < ( n + 1 ) do
begin
fw [ i , j ] := inf ;
if g [ i , j ] > 0 then fw [ i , j ] := ruleb ( i , j , g [ i , j ] ) ;
if i = j then fw [ i , j ] := 0
end end end ;

begin if 1 < ( n + 1 ) then for k := 1 , k + 1 while k < ( n + 1 ) do
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin if 1 < ( n + 1 ) then for j := 1 , j + 1 while j < ( n + 1 ) do
begin
if ( fw [ i , k ] < inf ) & ( fw [ k , j ] < inf ) then
begin
s := fw [ i , k ] + fw [ k , j ] ;
if s < fw [ i , j ] then fw [ i , j ] := s
end
end end end end ;

count := 0 ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin
s := 0 ;
begin if 1 < ( n + 1 ) then for j := 1 , j + 1 while j < ( n + 1 ) do
begin
if fw [ i , j ] < inf then
begin
s := s + fw [ i , j ] ;
if i != j then count := count + 1
end
end end ;
outnum ( s )
end end ;
outnum ( count )
end
