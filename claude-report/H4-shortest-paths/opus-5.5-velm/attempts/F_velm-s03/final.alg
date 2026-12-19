begin
integer inf , r , t , u , v , i , j , k , s , count ;
integer array w , f [ 1 : 10 , 1 : 10 ] , dist [ 1 : 10 ] ;

integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
mod := a - ( ( a % b ) * b ) ;

integer procedure lenA ( u , v , w ) ; value u , v , w ; integer u , v , w ;
lenA := w ;

integer procedure lenB ( u , v , w ) ; value u , v , w ; integer u , v , w ;
lenB := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure dijkstra ( src , len , d ) ; value src ; integer src ; integer procedure len ; integer array d ;
begin
integer array hkey , hnode [ 1 : 200 ] ;
integer size , x , y , c , key , nd ;

procedure swap ( a , b ) ; value a , b ; integer a , b ;
begin
integer h ;
h := hkey [ a ] ; hkey [ a ] := hkey [ b ] ; hkey [ b ] := h ;
h := hnode [ a ] ; hnode [ a ] := hnode [ b ] ; hnode [ b ] := h
end ;

procedure push ( ky , n ) ; value ky , n ; integer ky , n ;
begin
integer p , q ;
size := size + 1 ;
hkey [ size ] := ky ; hnode [ size ] := n ;
p := size ;
up :
if p > 1 then
begin
q := p % 2 ;
if hkey [ p ] < hkey [ q ] then
begin
swap ( p , q ) ;
p := q ;
goto up
end
end
end ;

procedure pop ;
begin
integer p , q ;
key := hkey [ 1 ] ; nd := hnode [ 1 ] ;
hkey [ 1 ] := hkey [ size ] ; hnode [ 1 ] := hnode [ size ] ;
size := size - 1 ;
p := 1 ;
down :
q := 2 * p ;
if q <= size then
begin
if q < size then
begin
if hkey [ q + 1 ] < hkey [ q ] then q := q + 1
end ;
if hkey [ q ] < hkey [ p ] then
begin
swap ( p , q ) ;
p := q ;
goto down
end
end
end ;

begin if 1 < 11 then for x := 1 , x + 1 while x < 11 do d [ x ] := inf end ;
size := 0 ;
d [ src ] := 0 ;
push ( 0 , src ) ;
next :
if size > 0 then
begin
pop ;
if key = d [ nd ] then
begin
x := nd ;
begin if 1 < 11 then for y := 1 , y + 1 while y < 11 do
if w [ x , y ] > 0 then
begin
c := key + len ( x , y , w [ x , y ] ) ;
if c < d [ y ] then
begin
d [ y ] := c ;
push ( c , y )
end
end end
end ;
goto next
end
end ;

procedure show ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

inf := 1000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
w [ u , v ] := 0 ;
if u != v then
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) < 2 then w [ u , v ] := mod ( r , 17 ) + 1
end
end end end ;

dijkstra ( 1 , lenA , dist ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
show ( if dist [ i ] < inf then dist [ i ] else - 1 ) end ;
dijkstra ( 1 , lenB , dist ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
show ( if dist [ i ] < inf then dist [ i ] else - 1 ) end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
f [ i , j ] := if i = j then 0 else if w [ i , j ] > 0 then lenB ( i , j , w [ i , j ] ) else inf end end ;
begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
if ( f [ i , k ] + f [ k , j ] ) < f [ i , j ] then f [ i , j ] := f [ i , k ] + f [ k , j ] end end end ;

count := 0 ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
s := 0 ;
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
if f [ i , j ] < inf then
begin
s := s + f [ i , j ] ;
if i != j then count := count + 1
end end ;
show ( s )
end end ;
show ( count )
end
