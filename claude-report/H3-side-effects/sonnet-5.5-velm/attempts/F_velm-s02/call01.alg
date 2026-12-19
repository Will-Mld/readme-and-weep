begin
integer c , i , j , k , m , v , t ;
integer array w [ 1 : 8 ] ;

procedure out ( a ) ; value a ; integer a ;
begin outinteger ( 1 , a ) ; outstring ( 1 , "\n" ) end ;

integer procedure F ( x ) ; value x ; integer x ;
begin c := c + 1 ; F := ( x * c ) + 3 end ;

integer procedure md ( a , b ) ; value a , b ; integer a , b ;
begin integer r ;
r := a - ( ( a % b ) * b ) ;
if r < 0 then r := r + b ;
md := r
end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer total ;
total := 0 ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do total := total + ( e ) end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer best , cur ; Boolean first ;
first := true ; best := 0 ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do
begin cur := e ;
if first then best := cur else if cur > best then best := cur ;
first := false
end end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin integer q ;
d := init ;
begin if 1 < ( n + 1 ) then for q := 1 , q + 1 while q < ( n + 1 ) do d := e end ;
It := d
end ;

integer procedure Inc ( x , s ) ; value s ; integer x , s ;
begin x := x + s ; Inc := x end ;

integer procedure Rc ( n , x ) ; value n ; integer n , x ;
begin
if n = 0 then Rc := x + x
else Rc := Rc ( n - 1 , ( 3 * x ) - n )
end ;

procedure Swap ( x , y ) ; integer x , y ;
begin integer t ;
t := x ; x := y ; y := t
end ;

c := i := j := k := m := v := 0 ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do w [ t ] := md ( ( 5 * ( t * t ) ) + ( ( 3 * t ) + 2 ) , 11 ) end ;

out ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ; out ( c ) ;
out ( S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ; out ( c ) ;
out ( It ( v , 3 , 6 , md ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ; out ( c ) ;
out ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ) ; out ( c ) ;
out ( Rc ( 5 , F ( 2 ) ) ) ; out ( c ) ;
out ( Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ; out ( c ) ;
m := 10 ;
out ( S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ) ; out ( m ) ;
i := 3 ;
Swap ( i , w [ i ] ) ;
out ( i ) ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do out ( w [ t ] ) end ;
out ( c )
end
