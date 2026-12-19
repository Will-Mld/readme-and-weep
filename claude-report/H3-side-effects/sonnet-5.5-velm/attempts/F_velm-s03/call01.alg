begin
integer c , i , j , k , m , v , t , q ;
array w [ 1 : 8 ] ;
integer array wi [ 1 : 8 ] ;

procedure pr ( n ) ; value n ; integer n ;
begin outinteger ( 1 , n ) ; outstring ( 1 , "\n" ) end ;

integer procedure F ( x ) ; value x ; integer x ;
begin c := c + 1 ; F := ( x * c ) + 3 end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer total ;
total := 0 ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do total := total + e end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer best , cur ;
best := - maxint ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do
begin cur := e ; if cur > best then best := cur end end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin integer r ;
d := init ;
begin if 1 < ( n + 1 ) then for r := 1 , r + 1 while r < ( n + 1 ) do d := e end ;
It := d
end ;

integer procedure Inc ( x , s ) ; value s ; integer x , s ;
begin x := x + s ; Inc := x end ;

integer procedure Rc ( n , x ) ; value n ; integer n , x ;
Rc := if n = 0 then x + x else Rc ( n - 1 , ( 3 * x ) - n ) ;

procedure Swap ( x , y ) ; integer x , y ;
begin integer tmp ;
tmp := x ; x := y ; y := tmp
end ;

integer procedure md ( a , b ) ; value a , b ; integer a , b ;
begin integer r ;
r := a - ( b * ( a % b ) ) ;
if r < 0 then r := r + b ;
md := r
end ;

c := i := j := k := m := v := 0 ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do
wi [ t ] := md ( ( 5 * ( t * t ) ) + ( ( 3 * t ) + 2 ) , 11 ) end ;

begin
integer array w [ 1 : 8 ] ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do w [ t ] := wi [ t ] end ;

q := S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ; pr ( q ) ; pr ( c ) ;
q := S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ; pr ( q ) ; pr ( c ) ;
q := It ( v , 3 , 6 , md ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ; pr ( q ) ; pr ( c ) ;
q := Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ; pr ( q ) ; pr ( c ) ;
q := Rc ( 5 , F ( 2 ) ) ; pr ( q ) ; pr ( c ) ;
q := Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ; pr ( q ) ; pr ( c ) ;
m := 10 ;
q := S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ; pr ( q ) ; pr ( m ) ;
i := 3 ;
Swap ( i , w [ i ] ) ;
pr ( i ) ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do pr ( w [ t ] ) end ;
pr ( c )
end
end
