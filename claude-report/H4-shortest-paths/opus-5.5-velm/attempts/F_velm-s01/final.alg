begin
integer array w , d [ 1 : 10 , 1 : 10 ] , dist [ 1 : 10 ] ;
integer r , u , v , k , s , cnt , inf ;

integer procedure mod ( a , m ) ; value a , m ; integer a , m ;
mod := a - ( ( a % m ) * m ) ;

integer procedure lenA ( u , v , w ) ; value u , v , w ; integer u , v , w ;
lenA := w ;

integer procedure lenB ( u , v , w ) ; value u , v , w ; integer u , v , w ;
lenB := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure dijkstra ( src , len ) ; value src ; integer src ; integer procedure len ;
begin
integer array hk , hn [ 1 : 200 ] ;
integer size , key , x , y , nd ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin integer i , p ;
size := size + 1 ; i := size ;
up : if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > key then
begin hk [ i ] := hk [ p ] ; hn [ i ] := hn [ p ] ; i := p ; goto up end
end ;
hk [ i ] := key ; hn [ i ] := node
end ;

procedure pop ( key , node ) ; integer key , node ;
begin integer i , c , lk , lnode ;
key := hk [ 1 ] ; node := hn [ 1 ] ;
lk := hk [ size ] ; lnode := hn [ size ] ;
size := size - 1 ; i := 1 ;
down : c := 2 * i ;
if c <= size then
begin
if c < size then
begin if hk [ c + 1 ] < hk [ c ] then c := c + 1 end ;
if hk [ c ] < lk then
begin hk [ i ] := hk [ c ] ; hn [ i ] := hn [ c ] ; i := c ; goto down end
end ;
hk [ i ] := lk ; hn [ i ] := lnode
end ;

begin if 1 < 11 then for y := 1 , y + 1 while y < 11 do dist [ y ] := inf end ;
size := 0 ; dist [ src ] := 0 ;
push ( 0 , src ) ;
next : if size > 0 then
begin
pop ( key , x ) ;
if key = dist [ x ] then
begin
begin if 1 < 11 then for y := 1 , y + 1 while y < 11 do
if w [ x , y ] > 0 then
begin
nd := key + len ( x , y , w [ x , y ] ) ;
if nd < dist [ y ] then
begin dist [ y ] := nd ; push ( nd , y ) end
end end
end ;
goto next
end
end ;

procedure out ( n ) ; value n ; integer n ;
begin outinteger ( 1 , n ) ; outstring ( 1 , "\n" ) end ;

procedure show ;
begin integer t ;
begin if 1 < 11 then for t := 1 , t + 1 while t < 11 do
if dist [ t ] < inf then out ( dist [ t ] ) else out ( - 1 ) end
end ;

inf := 100000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
w [ u , v ] := 0 ;
d [ u , v ] := if u = v then 0 else inf ;
if u != v then
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) < 2 then
begin
w [ u , v ] := mod ( r , 17 ) + 1 ;
d [ u , v ] := lenB ( u , v , w [ u , v ] )
end
end
end end end ;

dijkstra ( 1 , lenA ) ; show ;
dijkstra ( 1 , lenB ) ; show ;

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if ( d [ u , k ] + d [ k , v ] ) < d [ u , v ] then d [ u , v ] := d [ u , k ] + d [ k , v ] end end end ;

cnt := 0 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin
s := 0 ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if d [ u , v ] < inf then
begin
s := s + d [ u , v ] ;
if u != v then cnt := cnt + 1
end end ;
out ( s )
end end ;
out ( cnt )
end
