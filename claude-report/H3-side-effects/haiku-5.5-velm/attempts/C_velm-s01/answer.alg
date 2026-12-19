begin integer c , i , j , k , m , v ;
integer array w [ 1 : 8 ] ;

integer procedure Md ( a , b ) ; value a , b ; integer a , b ;
begin integer r ;
r := a - ( ( a % b ) * b ) ;
if r < 0 then r := r + b ;
Md := r
end ;

integer procedure F ( x ) ; value x ; integer x ;
begin
c := c + 1 ;
F := ( ( x * c ) + 3 )
end ;

integer procedure Inc ( x , s ) ; value s ; string x ; integer s ;
begin
x := x + s ;
Inc := x
end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; string d , e ; integer lo , hi ;
begin integer total ;
total := 0 ;
begin if lo < hi then for d := lo , d + 1 while d < hi do total := total + e end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; string d , e ; integer lo , hi ;
begin integer best , t ;
best := - 1000000000 ;
begin if lo < hi then for d := lo , d + 1 while d < hi do
begin
t := e ;
if t > best then best := t
end end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; string d , e ; integer init , n ;
begin integer p ;
d := init ;
begin if 1 < n then for p := 1 , p + 1 while p < n do d := e end ;
It := d
end ;

integer procedure Rc ( n , x ) ; value n ; integer n ; string x ;
begin
if n = 0 then Rc := x + x else Rc := Rc ( n - 1 , ( 3 * x ) - n )
end ;

procedure Swap ( x , y ) ; string x , y ;
begin integer t ;
t := x ;
x := y ;
y := t
end ;

procedure Pr ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

c := 0 ; i := 0 ; j := 0 ; k := 0 ; m := 0 ; v := 0 ;
begin if 1 < 8 then for i := 1 , i + 1 while i < 8 do w [ i ] := Md ( ( ( 5 * i ) * i ) + ( ( 3 * i ) + 2 ) , 11 ) end ;
c := 0 ; i := 0 ; j := 0 ; k := 0 ; m := 0 ; v := 0 ;

Pr ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ;
Pr ( c ) ;
Pr ( S ( i , 1 , 4 , S ( j , i , 5 , ( ( F ( j - i ) ) * 2 ) - j ) ) ) ;
Pr ( c ) ;
Pr ( It ( v , 3 , 6 , Md ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ;
Pr ( c ) ;
Pr ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( ( F ( i ) ) * k ) - w [ i ] ) ) ) ;
Pr ( c ) ;
Pr ( Rc ( 5 , F ( 2 ) ) ) ;
Pr ( c ) ;
Pr ( Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ;
Pr ( c ) ;
m := 10 ;
Pr ( S ( i , 1 , 5 , ( 3 * i ) + ( ( Inc ( m , i ) ) * 2 ) ) ) ;
Pr ( m ) ;
i := 3 ;
Swap ( i , w [ i ] ) ;
Pr ( i ) ;
Pr ( w [ 1 ] ) ;
Pr ( w [ 2 ] ) ;
Pr ( w [ 3 ] ) ;
Pr ( w [ 4 ] ) ;
Pr ( w [ 5 ] ) ;
Pr ( w [ 6 ] ) ;
Pr ( w [ 7 ] ) ;
Pr ( w [ 8 ] ) ;
Pr ( c ) ;
end
