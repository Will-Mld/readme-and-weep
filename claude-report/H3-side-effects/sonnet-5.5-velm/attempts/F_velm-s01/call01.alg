begin
integer c , i , j , k , m , v , q ;
array w [ 1 : 8 ] ;
integer array unused [ 0 : 0 ] ;

integer procedure Md ( a , n ) ; value a , n ; integer a , n ;
begin integer r ;
r := a - ( n * ( a % n ) ) ;
if r < 0 then r := r + n ;
Md := r
end ;

integer procedure F ( x ) ; value x ; integer x ;
begin
c := c + 1 ;
F := ( x * c ) + 3
end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer total ;
total := 0 ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do total := total + e end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer best , h , first ;
first := 1 ;
best := 0 ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do
begin
h := e ;
if first = 1 | h > best then best := h ;
first := 0
end end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin integer qxstep ;
d := init ;
begin if 0 < n then for qxstep := 0 , qxstep + 1 while qxstep < n do d := e end ;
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
begin integer hold ;
hold := x ;
x := y ;
y := hold
end ;

procedure Out ( a ) ; value a ; integer a ;
begin outinteger ( 1 , a ) ; outstring ( 1 , "\n" ) end ;

c := i := j := k := m := v := 0 ;
begin if 1 < 9 then for q := 1 , q + 1 while q < 9 do
w [ q ] := Md ( ( ( 5 * ( q ^ 2 ) ) + ( 3 * q ) ) + 2 , 11 ) end ;

Out ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ; Out ( c ) ;
Out ( S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ; Out ( c ) ;
Out ( It ( v , 3 , 6 , Md ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ; Out ( c ) ;
Out ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ) ; Out ( c ) ;
Out ( Rc ( 5 , F ( 2 ) ) ) ; Out ( c ) ;
Out ( Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ; Out ( c ) ;
m := 10 ;
Out ( S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ) ; Out ( m ) ;
i := 3 ;
Swap ( i , w [ i ] ) ;
Out ( i ) ;
begin if 1 < 9 then for q := 1 , q + 1 while q < 9 do Out ( w [ q ] ) end ;
Out ( c )
end
