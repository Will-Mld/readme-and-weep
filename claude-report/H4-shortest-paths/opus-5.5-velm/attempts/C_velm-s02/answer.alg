begin
integer r , u , v , i , j , k , sum , cnt , inf ;
integer array wt , d [ 1 : 10 , 1 : 10 ] , da [ 1 : 10 ] ;

integer procedure rmod ( a , b ) ; value a , b ; integer a , b ;
rmod := a - ( ( a % b ) * b ) ;

integer procedure rulea ( u , v , w ) ; value u , v , w ; integer u , v , w ;
rulea := w ;

integer procedure ruleb ( u , v , w ) ; value u , v , w ; integer u , v , w ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure line ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

procedure dijkstra ( src , len , dist ) ; value src ;
integer src ; integer procedure len ; integer array dist ;
begin
integer hs , x , y , nd , kd ;
integer array hk , hn [ 1 : 200 ] ;
Boolean array done [ 1 : 10 ] ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer c , p ;
hs := hs + 1 ;
c := hs ;
up : if c > 1 then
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

procedure pop ( key , node ) ; integer key , node ;
begin
integer c , p , lk , lnode ;
key := hk [ 1 ] ;
node := hn [ 1 ] ;
lk := hk [ hs ] ;
lnode := hn [ hs ] ;
hs := hs - 1 ;
p := 1 ;
down : c := 2 * p ;
if c <= hs then
begin
if c < hs then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < lk then
begin
hk [ p ] := hk [ c ] ;
hn [ p ] := hn [ c ] ;
p := c ;
goto down
end
end ;
hk [ p ] := lk ;
hn [ p ] := lnode
end ;

begin if 1 < 11 then for y := 1 , y + 1 while y < 11 do
begin
dist [ y ] := inf ;
done [ y ] := false
end end ;
hs := 0 ;
dist [ src ] := 0 ;
push ( 0 , src ) ;
next : if hs > 0 then
begin
pop ( kd , x ) ;
if ! done [ x ] then
begin
done [ x ] := true ;
begin if 1 < 11 then for y := 1 , y + 1 while y < 11 do
begin
if wt [ x , y ] > 0 then
begin
nd := kd + len ( x , y , wt [ x , y ] ) ;
if nd < dist [ y ] then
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

procedure show ( dist ) ; integer array dist ;
begin
integer q ;
begin if 1 < 11 then for q := 1 , q + 1 while q < 11 do
begin
if dist [ q ] < inf then line ( dist [ q ] ) else line ( - 1 )
end end
end ;

inf := 1000000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
wt [ u , v ] := 0 ;
if u != v then
begin
r := rmod ( ( 75 * r ) + 74 , 65537 ) ;
if rmod ( r , 5 ) < 2 then wt [ u , v ] := rmod ( r , 17 ) + 1
end
end end end ;

dijkstra ( 1 , rulea , da ) ;
show ( da ) ;
dijkstra ( 1 , ruleb , da ) ;
show ( da ) ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
begin
if i = j then d [ i , j ] := 0
else if wt [ i , j ] > 0 then d [ i , j ] := ruleb ( i , j , wt [ i , j ] )
else d [ i , j ] := inf
end end end ;

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
begin
if ( d [ i , k ] < inf ) & ( d [ k , j ] < inf ) then
begin
if ( d [ i , k ] + d [ k , j ] ) < d [ i , j ] then
d [ i , j ] := d [ i , k ] + d [ k , j ]
end
end end end end ;

cnt := 0 ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
sum := 0 ;
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
begin
if d [ i , j ] < inf then
begin
sum := sum + d [ i , j ] ;
if i != j then cnt := cnt + 1
end
end end ;
line ( sum )
end end ;
line ( cnt )
end
