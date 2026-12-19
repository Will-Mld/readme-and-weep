begin
integer c , i , j , k , m , v , q ;
integer array w [ 1 : 8 ] ;

integer procedure Mod ( a , b ) ; value a , b ; integer a , b ;
begin integer r ;
r := a - ( ( a % b ) * b ) ;
if r < 0 then r := r + b ;
Mod := r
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
begin integer best , t ;
d := lo ;
best := e ;
d := d + 1 ;
L : if d <= hi then begin
t := e ;
if t > best then best := t ;
d := d + 1 ;
goto L
end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin integer r ;
d := init ;
begin if 1 < ( n + 1 ) then for r := 1 , r + 1 while r < ( n + 1 ) do d := e end ;
It := d
end ;

integer procedure Inc ( x , s ) ; value s ; integer x , s ;
begin
x := x + s ;
Inc := x
end ;

integer procedure Rc ( n , x ) ; value n ; integer n , x ;
if n = 0 then Rc := x + x
else Rc := Rc ( n - 1 , ( 3 * x ) - n ) ;

procedure Swap ( x , y ) ; integer x , y ;
begin integer t ;
t := x ;
x := y ;
y := t
end ;

procedure P ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

c := i := j := k := m := v := 0 ;
begin if 1 < 9 then for q := 1 , q + 1 while q < 9 do
w [ q ] := Mod ( ( 5 * ( q * q ) ) + ( ( 3 * q ) + 2 ) , 11 ) end ;

P ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ;
P ( c ) ;
P ( S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ;
P ( c ) ;
P ( It ( v , 3 , 6 , Mod ( ( ( 7 * v ) + ( 3 * v ) ) - F ( v ) , 10007 ) ) ) ;
P ( c ) ;
P ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ) ;
P ( c ) ;
P ( Rc ( 5 , F ( 2 ) ) ) ;
P ( c ) ;
P ( Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ;
P ( c ) ;
m := 10 ;
P ( S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ) ;
P ( m ) ;
i := 3 ;
Swap ( i , w [ i ] ) ;
P ( i ) ;
begin if 1 < 9 then for q := 1 , q + 1 while q < 9 do P ( w [ q ] ) end ;
P ( c )
end
