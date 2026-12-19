begin
integer c , i , j , k , m , v , q ;
integer array w [ 1 : 8 ] ;

integer procedure md ( a , n ) ; value a , n ; integer a , n ;
begin integer r ;
r := a - ( ( a % n ) * n ) ;
if r < 0 then r := r + n ;
md := r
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
again :
if d <= hi then
begin
total := total + e ;
d := d + 1 ;
goto again
end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer best , t ;
d := lo ;
best := e ;
d := d + 1 ;
again :
if d <= hi then
begin
t := e ;
if t > best then best := t ;
d := d + 1 ;
goto again
end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin integer p ;
d := init ;
begin if 1 < ( n + 1 ) then for p := 1 , p + 1 while p < ( n + 1 ) do d := e end ;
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

procedure out ( a ) ; value a ; integer a ;
begin
outinteger ( 1 , a ) ;
outstring ( 1 , "\n" )
end ;

c := 0 ; i := 0 ; j := 0 ; k := 0 ; m := 0 ; v := 0 ;
begin if 1 < 9 then for q := 1 , q + 1 while q < 9 do
w [ q ] := md ( ( 5 * ( q * q ) ) + ( ( 3 * q ) + 2 ) , 11 ) end ;

out ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ;
out ( c ) ;

out ( S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ;
out ( c ) ;

out ( It ( v , 3 , 6 , md ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ;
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
begin if 1 < 9 then for q := 1 , q + 1 while q < 9 do out ( w [ q ] ) end ;

out ( c )
end
