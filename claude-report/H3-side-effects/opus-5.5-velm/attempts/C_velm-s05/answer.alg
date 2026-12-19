begin
integer c , i , j , k , m , v , r , q ;
integer array w [ 1 : 8 ] ;

procedure out ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
begin
integer z ;
z := a - ( ( a % b ) * b ) ;
if z < 0 then z := z + b ;
mod := z
end ;

integer procedure F ( x ) ; value x ; integer x ;
begin
c := c + 1 ;
F := ( x * c ) + 3
end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin
integer total ;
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
begin
integer best , cur ;
d := lo ;
best := e ;
again :
d := d + 1 ;
if d <= hi then
begin
cur := e ;
if cur > best then best := cur ;
goto again
end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin
integer cnt ;
d := init ;
begin if 1 < ( n + 1 ) then for cnt := 1 , cnt + 1 while cnt < ( n + 1 ) do d := e end ;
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
begin
integer t ;
t := x ;
x := y ;
y := t
end ;

c := 0 ; i := 0 ; j := 0 ; k := 0 ; m := 0 ; v := 0 ;
begin if 1 < 9 then for q := 1 , q + 1 while q < 9 do
w [ q ] := mod ( ( 5 * ( q * q ) ) + ( ( 3 * q ) + 2 ) , 11 ) end ;

r := S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ;
out ( r ) ; out ( c ) ;

r := S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ;
out ( r ) ; out ( c ) ;

r := It ( v , 3 , 6 , mod ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ;
out ( r ) ; out ( c ) ;

r := Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ;
out ( r ) ; out ( c ) ;

r := Rc ( 5 , F ( 2 ) ) ;
out ( r ) ; out ( c ) ;

r := Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ;
out ( r ) ; out ( c ) ;

m := 10 ;
r := S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ;
out ( r ) ; out ( m ) ;

i := 3 ;
Swap ( i , w [ i ] ) ;
out ( i ) ;
begin if 1 < 9 then for q := 1 , q + 1 while q < 9 do out ( w [ q ] ) end ;

out ( c )
end
