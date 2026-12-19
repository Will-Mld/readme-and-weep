begin
integer c , i , j , k , m , v , t ;
integer array w [ 0 : 19 ] ;

integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
begin
integer r ;
r := a - ( ( a % b ) * b ) ;
r := r + b ;
mod := r - ( ( r % b ) * b )
end ;

integer procedure F ( x ) ; value x ; integer x ;
begin
c := c + 1 ;
F := ( x * c ) + 3
end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin
integer total , z ;
total := 0 ;
z := lo - 1 ;
for z := z + 1 while z <= hi do
begin
d := z ;
total := total + e
end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin
integer best , u , z ;
d := lo ;
best := e ;
z := lo ;
for z := z + 1 while z <= hi do
begin
d := z ;
u := e ;
best := ( ( best + u ) + iabs ( best - u ) ) % 2
end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin
integer q ;
d := init ;
q := 0 ;
for q := q + 1 while q <= n do d := e ;
It := d
end ;

integer procedure Inc ( x , s ) ; value s ; integer x , s ;
begin
x := x + s ;
Inc := x
end ;

integer procedure Rc ( n , x ) ; value n ; integer n , x ;
Rc := if n <= 0 then x + x else Rc ( n - 1 , ( 3 * x ) - n ) ;

procedure Swap ( x , y ) ; integer x , y ;
begin
integer t ;
t := x ;
x := y ;
y := t
end ;

procedure print ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

c := 0 ;
i := 0 ;
j := 0 ;
k := 0 ;
m := 0 ;
v := 0 ;
t := 0 ;
for t := t + 1 while t <= 8 do
w [ t ] := mod ( ( ( 5 * ( t * t ) ) + ( 3 * t ) ) + 2 , 11 ) ;

print ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ;
print ( c ) ;
print ( S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ;
print ( c ) ;
print ( It ( v , 3 , 6 , mod ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ;
print ( c ) ;
print ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ) ;
print ( c ) ;
print ( Rc ( 5 , F ( 2 ) ) ) ;
print ( c ) ;
print ( Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ;
print ( c ) ;
m := 10 ;
print ( S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ) ;
print ( m ) ;
i := 3 ;
Swap ( i , w [ i ] ) ;
print ( i ) ;
t := 0 ;
for t := t + 1 while t <= 8 do print ( w [ t ] ) ;
print ( c )
end
