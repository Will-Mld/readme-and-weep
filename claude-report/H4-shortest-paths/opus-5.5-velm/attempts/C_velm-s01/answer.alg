begin
integer array W , D [ 1 : 10 , 1 : 10 ] , dist [ 1 : 10 ] ;
integer r , u , v , k , sum , count , inf ;

integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
mod := a - ( ( a % b ) * b ) ;

integer procedure lenA ( w , u , v ) ; value w , u , v ; integer w , u , v ;
lenA := w ;

integer procedure lenB ( w , u , v ) ; value w , u , v ; integer w , u , v ;
lenB := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure out ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

procedure dijkstra ( n , s , G , len , dst ) ; value n , s ;
integer n , s ; integer array G , dst ; integer procedure len ;
begin
integer array key , nod [ 1 : ( ( n * n ) + 2 ) - 1 ] ;
Boolean array done [ 1 : ( n + 1 ) - 1 ] ;
integer size , p , q , d , nd ;

procedure push ( kk , x ) ; value kk , x ; integer kk , x ;
begin
integer i , h ;
size := size + 1 ;
i := size ;
up : if i > 1 then
begin
h := i % 2 ;
if key [ h ] > kk then
begin
key [ i ] := key [ h ] ;
nod [ i ] := nod [ h ] ;
i := h ;
goto up
end
end ;
key [ i ] := kk ;
nod [ i ] := x
end ;

procedure pop ( kk , x ) ; integer kk , x ;
begin
integer i , c , lk , lx ;
kk := key [ 1 ] ;
x := nod [ 1 ] ;
lk := key [ size ] ;
lx := nod [ size ] ;
size := size - 1 ;
i := 1 ;
down : c := 2 * i ;
if c <= size then
begin
if c < size then
begin
if key [ c + 1 ] < key [ c ] then c := c + 1
end ;
if key [ c ] < lk then
begin
key [ i ] := key [ c ] ;
nod [ i ] := nod [ c ] ;
i := c ;
goto down
end
end ;
key [ i ] := lk ;
nod [ i ] := lx
end ;

begin if 1 < ( n + 1 ) then for q := 1 , q + 1 while q < ( n + 1 ) do
begin
dst [ q ] := - 1 ;
done [ q ] := false
end end ;
dst [ s ] := 0 ;
size := 0 ;
push ( 0 , s ) ;
next : if size > 0 then
begin
pop ( d , p ) ;
if ! done [ p ] then
begin
done [ p ] := true ;
begin if 1 < ( n + 1 ) then for q := 1 , q + 1 while q < ( n + 1 ) do
begin
if G [ p , q ] > 0 then
begin
nd := d + len ( G [ p , q ] , p , q ) ;
if ( dst [ q ] < 0 ) | ( nd < dst [ q ] ) then
begin
dst [ q ] := nd ;
push ( nd , q )
end
end
end end
end ;
goto next
end
end ;

inf := 100000000 ;
r := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
W [ u , v ] := 0 ;
if u != v then
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) < 2 then W [ u , v ] := mod ( r , 17 ) + 1
end
end end end ;

dijkstra ( 10 , 1 , W , lenA , dist ) ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do out ( dist [ v ] ) end ;

dijkstra ( 10 , 1 , W , lenB , dist ) ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do out ( dist [ v ] ) end ;

begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
D [ u , v ] := inf ;
if W [ u , v ] > 0 then D [ u , v ] := lenB ( W [ u , v ] , u , v ) ;
if u = v then D [ u , v ] := 0
end end end ;

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
if ( D [ u , k ] + D [ k , v ] ) < D [ u , v ] then
D [ u , v ] := D [ u , k ] + D [ k , v ]
end end end end ;

count := 0 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin
sum := 0 ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
if D [ u , v ] < inf then
begin
sum := sum + D [ u , v ] ;
if u != v then count := count + 1
end
end end ;
out ( sum )
end end ;
out ( count )
end
