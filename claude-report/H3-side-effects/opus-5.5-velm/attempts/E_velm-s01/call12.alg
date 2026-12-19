begin
integer c , i , j , k , m , v , t ;
integer array w [ 1 : 7 ] ;

integer procedure mod ( a , b ) ; integer a , b ;
begin
integer r ;
r := a - ( ( a % b ) * b ) ;
if r < 0 then r := r + b ;
mod := r
end ;

integer procedure F ( x ) ; integer x ;
begin
c := c + 1 ;
F := x * ( c + 3 )
end ;

integer procedure S ( d , lo , hi , e ) ; value d , e ; integer d , lo , hi , e ;
begin
integer total ;
total := 0 ;
begin if lo < hi then for d := lo , d + 1 while d < hi do total := total + e end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value d , e ; integer d , lo , hi , e ;
begin
integer best , u ;
d := lo ;
best := e ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for d := ( if qxp1x0 then lo + 1 else d + 1 ) while qxc1x0 ( d < hi ) do
begin
u := e ;
if u > best then best := u
end end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value d , e ; integer d , init , n , e ;
begin
integer q ;
d := init ;
begin if 1 < n then for q := 1 , q + 1 while q < n do d := e end ;
It := d
end ;

integer procedure Inc ( x , s ) ; value x ; integer x , s ;
begin
x := x + s ;
Inc := x
end ;

integer procedure Rc ( n , x ) ; value x ; integer n , x ;
Rc := if n = 0 then x + x else Rc ( n - 1 , 3 * ( x - n ) ) ;

procedure Swap ( x , y ) ; value x , y ; integer x , y ;
begin
integer t ;
t := x ;
x := y ;
y := t
end ;

procedure print ( n ) ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

c := i := j := k := m := v := 0 ;
begin if 1 < 8 then for t := 1 , t + 1 while t < 8 do w [ t ] := mod ( 5 * ( t * ( t + ( 3 * ( t + 2 ) ) ) ) , 11 ) end ;

print ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ;
print ( c ) ;
print ( S ( i , 1 , 4 , S ( j , i , 5 , F ( j - i ) * ( 2 - j ) ) ) ) ;
print ( c ) ;
print ( It ( v , 3 , 6 , mod ( 7 * ( v - ( F ( v ) + ( 3 * v ) ) ) , 10007 ) ) ) ;
print ( c ) ;
print ( Mx ( k , 1 , 7 , S ( i , 1 , k , F ( i ) * ( k - w [ i ] ) ) ) ) ;
print ( c ) ;
print ( Rc ( 5 , F ( 2 ) ) ) ;
print ( c ) ;
print ( Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ;
print ( c ) ;
m := 10 ;
print ( S ( i , 1 , 5 , 3 * ( i + ( Inc ( m , i ) * 2 ) ) ) ) ;
print ( m ) ;
i := 3 ;
Swap ( i , w [ i ] ) ;
print ( i ) ;
begin if 1 < 8 then for t := 1 , t + 1 while t < 8 do print ( w [ t ] ) end ;
print ( c )
end
