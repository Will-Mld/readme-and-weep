begin
integer array W [ 1 : 10 , 1 : 10 ] , D [ 1 : 10 , 1 : 10 ] , dist [ 1 : 10 ] ;
integer r , u , v , k , s , cnt , inf ;

integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
mod := a - ( ( a % b ) * b ) ;

integer procedure ruleA ( w , u , v ) ; value w , u , v ; integer w , u , v ;
ruleA := w ;

integer procedure ruleB ( w , u , v ) ; value w , u , v ; integer w , u , v ;
ruleB := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure out ( i ) ; value i ; integer i ;
begin outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) end ;

procedure dijkstra ( src , len , d ) ; value src ; integer src ; integer procedure len ; integer array d ;
begin
integer array hk [ 1 : 200 ] , hn [ 1 : 200 ] ;
Boolean array done [ 1 : 10 ] ;
integer size , i , x , key , nd ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer p , q ;
size := size + 1 ;
p := size ;
up : if p > 1 then
begin
q := p % 2 ;
if hk [ q ] > key then
begin
hk [ p ] := hk [ q ] ; hn [ p ] := hn [ q ] ;
p := q ;
goto up
end
end ;
hk [ p ] := key ; hn [ p ] := node
end ;

procedure pop ( key , node ) ; integer key , node ;
begin
integer p , c , lk , ln1 ;
key := hk [ 1 ] ; node := hn [ 1 ] ;
lk := hk [ size ] ; ln1 := hn [ size ] ;
size := size - 1 ;
p := 1 ;
down : c := 2 * p ;
if c <= size then
begin
if c < size then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < lk then
begin
hk [ p ] := hk [ c ] ; hn [ p ] := hn [ c ] ;
p := c ;
goto down
end
end ;
hk [ p ] := lk ; hn [ p ] := ln1
end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin d [ i ] := inf ; done [ i ] := false end end ;
size := 0 ;
d [ src ] := 0 ;
push ( 0 , src ) ;
next : if size > 0 then
begin
pop ( key , x ) ;
if ! done [ x ] then
begin
done [ x ] := true ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
if W [ x , i ] > 0 then
begin
nd := key + len ( W [ x , i ] , x , i ) ;
if nd < d [ i ] then
begin d [ i ] := nd ; push ( nd , i ) end
end end
end ;
goto next
end
end ;

procedure show ( d ) ; integer array d ;
begin
integer i ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
if d [ i ] = inf then out ( - 1 ) else out ( d [ i ] ) end
end ;

inf := 1000000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
W [ u , v ] := 0 ;
D [ u , v ] := if u = v then 0 else inf ;
if u != v then
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) < 2 then
begin
W [ u , v ] := mod ( r , 17 ) + 1 ;
D [ u , v ] := ruleB ( W [ u , v ] , u , v )
end
end
end end end ;

dijkstra ( 1 , ruleA , dist ) ;
show ( dist ) ;
dijkstra ( 1 , ruleB , dist ) ;
show ( dist ) ;

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if D [ u , k ] < inf & D [ k , v ] < inf then
begin
s := D [ u , k ] + D [ k , v ] ;
if s < D [ u , v ] then D [ u , v ] := s
end end end end ;

cnt := 0 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin
s := 0 ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if D [ u , v ] < inf then
begin
s := s + D [ u , v ] ;
if u != v then cnt := cnt + 1
end end ;
out ( s )
end end ;
out ( cnt )
end
