begin
integer array w [ 0 : 11 , 0 : 11 ] , g [ 0 : 11 , 0 : 11 ] , d [ 0 : 11 ] , hk [ 0 : 199 ] , hn [ 0 : 199 ] ;
integer r , u , v , s , c , size , inf ;

integer procedure mod ( a , m ) ; value a , m ; integer a , m ;
mod := a - ( ( a % m ) * m ) ;

integer procedure rulea ( u , v , w ) ; value u , v , w ; integer u , v , w ;
rulea := w ;

integer procedure ruleb ( u , v , w ) ; value u , v , w ; integer u , v , w ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure out ( x ) ; value x ; integer x ;
begin outinteger ( 1 , x ) ; outstring ( 1 , "\n" ) end ;

procedure push ( k , n ) ; value k , n ; integer k , n ;
begin integer i , p ;
size := size + 1 ;
i := size ;
up :
if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > k then
begin
hk [ i ] := hk [ p ] ; hn [ i ] := hn [ p ] ;
i := p ;
goto up
end
end ;
hk [ i ] := k ; hn [ i ] := n
end ;

procedure pop ( k , n ) ; integer k , n ;
begin integer i , j , lk , ln1 ;
k := hk [ 1 ] ; n := hn [ 1 ] ;
lk := hk [ size ] ; ln1 := hn [ size ] ;
size := size - 1 ;
i := 1 ;
down :
j := 2 * i ;
if j <= size then
begin
if j < size then
begin
if hk [ j + 1 ] < hk [ j ] then j := j + 1
end ;
if hk [ j ] < lk then
begin
hk [ i ] := hk [ j ] ; hn [ i ] := hn [ j ] ;
i := j ;
goto down
end
end ;
hk [ i ] := lk ; hn [ i ] := ln1
end ;

procedure dijkstra ( src , len ) ; value src ; integer src ; integer procedure len ;
begin integer i , k , n , nd ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do d [ i ] := inf end ;
d [ src ] := 0 ;
size := 0 ;
push ( 0 , src ) ;
next :
if size > 0 then
begin
pop ( k , n ) ;
if k = d [ n ] then
begin
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
if w [ n , i ] > 0 then
begin
nd := k + len ( n , i , w [ n , i ] ) ;
if nd < d [ i ] then
begin d [ i ] := nd ; push ( nd , i ) end
end
end end
end ;
goto next
end ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
if d [ i ] = inf then out ( - 1 ) else out ( d [ i ] )
end end
end ;

inf := 100000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
w [ u , v ] := 0 ;
g [ u , v ] := inf ;
if u = v then g [ u , v ] := 0 else
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) < 2 then
begin
w [ u , v ] := mod ( r , 17 ) + 1 ;
g [ u , v ] := ruleb ( u , v , w [ u , v ] )
end
end
end end end ;

dijkstra ( 1 , rulea ) ;
dijkstra ( 1 , ruleb ) ;

begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
if ( g [ u , s ] + g [ s , v ] ) < g [ u , v ] then
g [ u , v ] := g [ u , s ] + g [ s , v ]
end end end end ;

c := 0 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin
s := 0 ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
if g [ u , v ] < inf then
begin
s := s + g [ u , v ] ;
if u != v then c := c + 1
end
end end ;
out ( s )
end end ;
out ( c )
end
