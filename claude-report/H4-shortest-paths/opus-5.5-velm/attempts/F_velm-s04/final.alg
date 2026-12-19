begin
integer array wt , fd [ 1 : 10 , 1 : 10 ] , dist [ 1 : 10 ] , hk , hv [ 1 : 200 ] ;
integer r , u , v , k , sum , hs , inf , cnt ;

integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
mod := a - ( ( a % b ) * b ) ;

integer procedure rulea ( wa , ua , va ) ; value wa , ua , va ; integer wa , ua , va ;
rulea := wa ;

integer procedure ruleb ( wb , ub , vb ) ; value wb , ub , vb ; integer wb , ub , vb ;
ruleb := ( wb * wb ) + ( ( 3 * ub ) + vb ) ;

procedure out ( num ) ; value num ; integer num ;
begin outinteger ( 1 , num ) ; outstring ( 1 , "\n" ) end ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin integer i , p ;
hs := hs + 1 ; i := hs ;
up : if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > key then
begin hk [ i ] := hk [ p ] ; hv [ i ] := hv [ p ] ; i := p ; goto up end
end ;
hk [ i ] := key ; hv [ i ] := node
end ;

procedure pop ( key , node ) ; integer key , node ;
begin integer i , c , lk , lv ;
key := hk [ 1 ] ; node := hv [ 1 ] ;
lk := hk [ hs ] ; lv := hv [ hs ] ;
hs := hs - 1 ; i := 1 ;
down : c := 2 * i ;
if c <= hs then
begin
if c < hs then
begin if hk [ c + 1 ] < hk [ c ] then c := c + 1 end ;
if hk [ c ] < lk then
begin hk [ i ] := hk [ c ] ; hv [ i ] := hv [ c ] ; i := c ; goto down end
end ;
hk [ i ] := lk ; hv [ i ] := lv
end ;

procedure dijkstra ( src , len ) ; value src ; integer src ; integer procedure len ;
begin integer x , y , dx , nd ;
begin if 1 < 11 then for x := 1 , x + 1 while x < 11 do dist [ x ] := inf end ;
dist [ src ] := 0 ; hs := 0 ;
push ( 0 , src ) ;
next : if hs > 0 then
begin
pop ( dx , x ) ;
if dx = dist [ x ] then
begin
begin if 1 < 11 then for y := 1 , y + 1 while y < 11 do
if wt [ x , y ] > 0 then
begin
nd := dx + len ( wt [ x , y ] , x , y ) ;
if nd < dist [ y ] then
begin dist [ y ] := nd ; push ( nd , y ) end
end end
end ;
goto next
end ;
begin if 1 < 11 then for x := 1 , x + 1 while x < 11 do
if dist [ x ] = inf then out ( - 1 ) else out ( dist [ x ] ) end
end ;

inf := 100000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
wt [ u , v ] := 0 ;
fd [ u , v ] := if u = v then 0 else inf ;
if u != v then
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) < 2 then
begin
wt [ u , v ] := mod ( r , 17 ) + 1 ;
fd [ u , v ] := ruleb ( wt [ u , v ] , u , v )
end
end
end end end ;

dijkstra ( 1 , rulea ) ;
dijkstra ( 1 , ruleb ) ;

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if ( fd [ u , k ] + fd [ k , v ] ) < fd [ u , v ] then fd [ u , v ] := fd [ u , k ] + fd [ k , v ] end end end ;

cnt := 0 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin
sum := 0 ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if fd [ u , v ] < inf then
begin
sum := sum + fd [ u , v ] ;
if u != v then cnt := cnt + 1
end end ;
out ( sum )
end end ;
out ( cnt )
end
