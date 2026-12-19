begin
integer r , u , v , t , s , sum , count , inf , k , i , j ;
integer array W [ 1 : 10 , 1 : 10 ] , D [ 1 : 10 , 1 : 10 ] , d [ 1 : 10 ] ;

integer procedure lenA ( a , b , c ) ; value a , b , c ; integer a , b , c ;
lenA := c ;

integer procedure lenB ( a , b , c ) ; value a , b , c ; integer a , b , c ;
lenB := ( c * c ) + ( ( 3 * a ) + b ) ;

procedure put ( x ) ; value x ; integer x ;
begin outinteger ( 1 , x ) ; outstring ( 1 , "\n" ) end ;

procedure dijkstra ( source , dist , len ) ; value source ;
integer source ; integer array dist ; integer procedure len ;
begin
integer array key , node [ 1 : 200 ] ;
integer size , x , dx , y , nd ;
Boolean array done [ 1 : 10 ] ;

procedure swap ( p , q ) ; value p , q ; integer p , q ;
begin integer h ;
h := key [ p ] ; key [ p ] := key [ q ] ; key [ q ] := h ;
h := node [ p ] ; node [ p ] := node [ q ] ; node [ q ] := h
end ;

procedure push ( kk , nn ) ; value kk , nn ; integer kk , nn ;
begin integer c ; Boolean up ;
size := size + 1 ;
key [ size ] := kk ; node [ size ] := nn ;
c := size ;
up := c > 1 ;
for c := c while up do
begin
if key [ c ] < key [ c % 2 ] then
begin swap ( c , c % 2 ) ; c := c % 2 ; up := c > 1 end
else up := false
end
end ;

procedure pop ( kk , nn ) ; integer kk , nn ;
begin integer p , c ; Boolean down ;
kk := key [ 1 ] ; nn := node [ 1 ] ;
key [ 1 ] := key [ size ] ; node [ 1 ] := node [ size ] ;
size := size - 1 ;
p := 1 ;
down := true ;
for p := p while down do
begin
c := 2 * p ;
if c > size then down := false
else
begin
if c < size then
begin if key [ c + 1 ] < key [ c ] then c := c + 1 end ;
if key [ c ] < key [ p ] then
begin swap ( p , c ) ; p := c end
else down := false
end
end
end ;

begin if 1 < 11 then for x := 1 , x + 1 while x < 11 do
begin dist [ x ] := - 1 ; done [ x ] := false end end ;
size := 0 ;
dist [ source ] := 0 ;
push ( 0 , source ) ;
for y := 0 while size > 0 do
begin
pop ( dx , x ) ;
if ! done [ x ] then
begin
done [ x ] := true ;
begin if 1 < 11 then for y := 1 , y + 1 while y < 11 do
if W [ x , y ] > 0 then
begin
nd := dx + len ( x , y , W [ x , y ] ) ;
if dist [ y ] < 0 | nd < dist [ y ] then
begin dist [ y ] := nd ; push ( nd , y ) end
end end ;
y := 0
end
end
end ;

r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
W [ u , v ] := 0 ;
if u != v then
begin
t := ( 75 * r ) + 74 ;
r := t - ( ( t % 65537 ) * 65537 ) ;
t := r - ( ( r % 5 ) * 5 ) ;
if t = 0 | t = 1 then
W [ u , v ] := ( r - ( ( r % 17 ) * 17 ) ) + 1
end
end end end ;

dijkstra ( 1 , d , lenA ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do put ( d [ i ] ) end ;
dijkstra ( 1 , d , lenB ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do put ( d [ i ] ) end ;

inf := 1000000000 ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
begin
if i = j then D [ i , j ] := 0
else if W [ i , j ] > 0 then D [ i , j ] := lenB ( i , j , W [ i , j ] )
else D [ i , j ] := inf
end end end ;
begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
if D [ i , k ] < inf & D [ k , j ] < inf then
begin
if ( D [ i , k ] + D [ k , j ] ) < D [ i , j ] then
D [ i , j ] := D [ i , k ] + D [ k , j ]
end end end end ;
count := 0 ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do
begin
sum := 0 ;
begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
if D [ s , j ] < inf then
begin
sum := sum + D [ s , j ] ;
if s != j then count := count + 1
end end ;
put ( sum )
end end ;
put ( count )
end
