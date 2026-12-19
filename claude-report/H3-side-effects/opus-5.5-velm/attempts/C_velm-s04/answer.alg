begin
integer c , i , j , k , m , v , t ;
integer array w [ 1 : 8 ] ;

integer procedure mod ( a , b ) ; value a , b ;
integer a , b ;
begin
integer r ;
r := a - ( b * ( a % b ) ) ;
if r < 0 then r := r + b ;
mod := r
end ;

procedure pr ( n ) ; value n ;
integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

integer procedure F ( x ) ; value x ;
integer x ;
begin
c := c + 1 ;
F := ( x * c ) + 3
end ;

integer procedure S ( d , lo , hi , e ) ;
value lo , hi ;
integer d , lo , hi , e ;
begin
integer total ;
total := 0 ;
d := lo ;
L :
if d <= hi then
begin
total := total + e ;
d := d + 1 ;
goto L
end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ;
value lo , hi ;
integer d , lo , hi , e ;
begin
integer best , val ;
d := lo ;
best := e ;
d := d + 1 ;
L :
if d <= hi then
begin
val := e ;
if val > best then best := val ;
d := d + 1 ;
goto L
end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ;
value init , n ;
integer d , init , n , e ;
begin
integer q ;
d := init ;
begin if 1 < ( n + 1 ) then for q := 1 , q + 1 while q < ( n + 1 ) do d := e end ;
It := d
end ;

integer procedure Inc ( x , s ) ;
value s ;
integer x , s ;
begin
x := x + s ;
Inc := x
end ;

integer procedure Rc ( n , x ) ;
value n ;
integer n , x ;
begin
if n = 0 then Rc := x + x
else Rc := Rc ( n - 1 , ( 3 * x ) - n )
end ;

procedure Swap ( x , y ) ;

integer x , y ;
begin
integer tmp ;
tmp := x ;
x := y ;
y := tmp
end ;

c := 0 ; i := 0 ; j := 0 ; k := 0 ; m := 0 ; v := 0 ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do
w [ t ] := mod ( ( 5 * ( t * t ) ) + ( ( 3 * t ) + 2 ) , 11 ) end ;

pr ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ;
pr ( c ) ;

pr ( S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ;
pr ( c ) ;

pr ( It ( v , 3 , 6 , mod ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ;
pr ( c ) ;

pr ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ) ;
pr ( c ) ;

pr ( Rc ( 5 , F ( 2 ) ) ) ;
pr ( c ) ;

pr ( Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ;
pr ( c ) ;

m := 10 ;
pr ( S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ) ;
pr ( m ) ;

i := 3 ;
Swap ( i , w [ i ] ) ;
pr ( i ) ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do pr ( w [ t ] ) end ;

pr ( c )
end
