begin
integer c , i , j , k , m , v , t ;
integer array w [ 1 : 8 ] ;

integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
begin integer r ;
r := a - ( b * ( a % b ) ) ;
if r < 0 then r := r + b ;
mod := r
end ;

integer procedure F ( x ) ; value x ; integer x ;
begin
c := c + 1 ;
F := ( x * c ) + 3
end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer total ;
total := 0 ;
d := lo ;
L : if d <= hi then begin
total := total + e ;
d := d + 1 ;
goto L
end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer best , val ; Boolean first ;
first := true ;
best := 0 ;
d := lo ;
L : if d <= hi then begin
val := e ;
if first then best := val
else if val > best then best := val ;
first := false ;
d := d + 1 ;
goto L
end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin integer q ;
d := init ;
q := 0 ;
L : if q < n then begin
d := e ;
q := q + 1 ;
goto L
end ;
It := d
end ;

integer procedure Inc ( x , s ) ; value s ; integer x , s ;
begin
x := x + s ;
Inc := x
end ;

integer procedure Rc ( n , x ) ; value n ; integer n , x ;
begin
if n = 0 then Rc := x + x
else Rc := Rc ( n - 1 , ( 3 * x ) - n )
end ;

procedure Swap ( x , y ) ; integer x , y ;
begin integer t ;
t := x ;
x := y ;
y := t
end ;

procedure out ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

c := i := j := k := m := v := 0 ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do
w [ t ] := mod ( ( 5 * ( t * t ) ) + ( ( 3 * t ) + 2 ) , 11 ) end ;

out ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ;
out ( c ) ;
out ( S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ;
out ( c ) ;
out ( It ( v , 3 , 6 , mod ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ;
out ( c ) ;
out ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ) ;
out ( c ) ;
out ( Rc ( 5 , F ( 2 ) ) ) ;
out ( c ) ;
out ( Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ;
out ( c ) ;
m := 10 ;
out ( S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ) ;
out ( m ) ;
i := 3 ;
Swap ( i , w [ i ] ) ;
out ( i ) ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do out ( w [ t ] ) end ;
out ( c )
end
