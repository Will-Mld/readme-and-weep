begin
integer c , i , j , k , m , v , p ;
integer array w [ 1 : 8 ] ;

procedure print ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

integer procedure modu ( a , b ) ; value a , b ; integer a , b ;
begin
integer r ;
r := a - ( b * ( a % b ) ) ;
if r < 0 then r := r + b ;
modu := r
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
next :
if d <= hi then
begin
total := total + e ;
d := d + 1 ;
goto next
end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin
integer best , t ;
d := lo ;
best := e ;
d := d + 1 ;
next :
if d <= hi then
begin
t := e ;
if t > best then best := t ;
d := d + 1 ;
goto next
end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin
integer q ;
d := init ;
begin if 1 < ( n + 1 ) then for q := 1 , q + 1 while q < ( n + 1 ) do d := e end ;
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
begin if 1 < 9 then for p := 1 , p + 1 while p < 9 do
w [ p ] := modu ( ( 5 * ( p * p ) ) + ( ( 3 * p ) + 2 ) , 11 ) end ;

print ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ;
print ( c ) ;

print ( S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ;
print ( c ) ;

print ( It ( v , 3 , 6 , modu ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ;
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
begin if 1 < 9 then for p := 1 , p + 1 while p < 9 do print ( w [ p ] ) end ;

print ( c )
end
