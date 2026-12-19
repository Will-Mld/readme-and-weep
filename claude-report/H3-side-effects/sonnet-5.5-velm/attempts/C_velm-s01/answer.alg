begin
integer c , i , j , k , m , v , r , t ;
integer array w [ 1 : 8 ] ;

integer procedure md ( a , n ) ; value a , n ; integer a , n ;
begin
integer q ;
q := a - ( n * ( a % n ) ) ;
if q < 0 then q := q + n ;
md := q
end ;

integer procedure F ( x ) ; value x ; integer x ;
begin
c := c + 1 ;
F := ( x * c ) + 3
end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin
integer tot ;
tot := 0 ;
d := lo ;
L : if d <= hi then
begin
tot := tot + ( e ) ;
d := d + 1 ;
goto L
end ;
S := tot
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin
integer best , cur ;
Boolean first ;
best := 0 ;
first := true ;
d := lo ;
L : if d <= hi then
begin
cur := e ;
if first | ( cur > best ) then best := cur ;
first := false ;
d := d + 1 ;
goto L
end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin
integer qxstep ;
d := init ;
begin if 1 < ( n + 1 ) then for qxstep := 1 , qxstep + 1 while qxstep < ( n + 1 ) do d := e end ;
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
integer tmp ;
tmp := x ;
x := y ;
y := tmp
end ;

c := i := j := k := m := v := 0 ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do
w [ t ] := md ( ( 5 * ( t * t ) ) + ( ( 3 * t ) + 2 ) , 11 ) end ;

r := S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

r := S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

r := It ( v , 3 , 6 , md ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

r := Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

r := Rc ( 5 , F ( 2 ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

r := Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

m := 10 ;
r := S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , m ) ; outstring ( 1 , "\n" ) ;

i := 3 ;
Swap ( i , w [ i ] ) ;
outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do
begin
outinteger ( 1 , w [ t ] ) ;
outstring ( 1 , "\n" )
end end ;

outinteger ( 1 , c ) ; outstring ( 1 , "\n" )
end
