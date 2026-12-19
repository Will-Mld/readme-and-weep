begin
integer array has , wt [ 1 : 10 , 1 : 10 ] ;
integer array da , db [ 1 : 10 ] ;
integer array e [ 1 : 10 , 1 : 10 ] ;
integer r , x , u , v , i , j , k , s , sum , count , inf ;

integer procedure rulea ( a , b , w ) ; value a , b , w ; integer a , b , w ;
rulea := w ;

integer procedure ruleb ( a , b , w ) ; value a , b , w ; integer a , b , w ;
ruleb := ( w * w ) + ( ( 3 * a ) + b ) ;

procedure dijkstra ( rule , src , d ) ; value src ; integer src ; integer array d ; integer procedure rule ;
begin
integer array hd , hn [ 1 : 200 ] ;
Boolean array done [ 1 : 10 ] ;
integer size , top , td , nd , q , n ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer c , p ;
size := size + 1 ;
c := size ;
up : if c > 1 then
begin
p := c % 2 ;
if hd [ p ] > key then
begin
hd [ c ] := hd [ p ] ;
hn [ c ] := hn [ p ] ;
c := p ;
goto up
end
end ;
hd [ c ] := key ;
hn [ c ] := node
end ;

procedure pop ;
begin
integer c , p , key , node ;
top := hn [ 1 ] ;
td := hd [ 1 ] ;
key := hd [ size ] ;
node := hn [ size ] ;
size := size - 1 ;
p := 1 ;
down : c := 2 * p ;
if c <= size then
begin
if c < size then
begin
if hd [ c + 1 ] < hd [ c ] then c := c + 1
end ;
if hd [ c ] < key then
begin
hd [ p ] := hd [ c ] ;
hn [ p ] := hn [ c ] ;
p := c ;
goto down
end
end ;
hd [ p ] := key ;
hn [ p ] := node
end ;

begin if 1 < 11 then for q := 1 , q + 1 while q < 11 do
begin
d [ q ] := - 1 ;
done [ q ] := false
end end ;
size := 0 ;
d [ src ] := 0 ;
push ( 0 , src ) ;
main : if size > 0 then
begin
pop ;
if ! done [ top ] then
begin
done [ top ] := true ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
if has [ top , n ] = 1 then
begin
nd := td + rule ( top , n , wt [ top , n ] ) ;
if d [ n ] < 0 | nd < d [ n ] then
begin
d [ n ] := nd ;
push ( nd , n )
end
end end
end ;
goto main
end
end ;

r := 2024 ;
inf := 1000000 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
has [ u , v ] := 0 ;
wt [ u , v ] := 0 ;
if u != v then
begin
x := ( 75 * r ) + 74 ;
r := x - ( 65537 * ( x % 65537 ) ) ;
if ( r - ( 5 * ( r % 5 ) ) ) <= 1 then
begin
has [ u , v ] := 1 ;
wt [ u , v ] := ( r - ( 17 * ( r % 17 ) ) ) + 1
end
end
end end end ;

dijkstra ( rulea , 1 , da ) ;
dijkstra ( ruleb , 1 , db ) ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
begin
e [ i , j ] := inf ;
if has [ i , j ] = 1 then e [ i , j ] := ruleb ( i , j , wt [ i , j ] ) ;
if i = j then e [ i , j ] := 0
end end end ;

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
if e [ i , k ] < inf & e [ k , j ] < inf then
begin
if ( e [ i , k ] + e [ k , j ] ) < e [ i , j ] then
e [ i , j ] := e [ i , k ] + e [ k , j ]
end end end end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
outinteger ( 1 , da [ i ] ) ;
outstring ( 1 , "\n" )
end end ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin
outinteger ( 1 , db [ i ] ) ;
outstring ( 1 , "\n" )
end end ;

count := 0 ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do
begin
sum := 0 ;
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
if e [ s , j ] < inf then
begin
sum := sum + e [ s , j ] ;
if s != j then count := count + 1
end end ;
outinteger ( 1 , sum ) ;
outstring ( 1 , "\n" )
end end ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end
