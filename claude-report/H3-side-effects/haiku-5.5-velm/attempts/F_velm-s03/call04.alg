begin
integer c , i , j , k , m , v ;
integer array w [ 1 : 8 ] ;
integer procedure F ( x ) ; value x ; integer x ;
begin c := c + 1 ; F := ( x * c ) + 3 end ;
integer procedure Md ( p , q ) ; value p , q ; integer p , q ;
begin integer r ; r := p - ( ( p % q ) * q ) ; if r < 0 then r := r + q ; Md := r end ;
integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer total ; total := 0 ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do total := total + e end ;
S := total
end ;
integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer best , t ; best := - 1000000 ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do begin t := e ; if t > best then best := t end end ;
Mx := best
end ;
integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin integer q ; d := init ;
begin if 1 < ( n + 1 ) then for q := 1 , q + 1 while q < ( n + 1 ) do d := e end ;
It := d
end ;
integer procedure Inc ( x , s ) ; value s ; integer x , s ;
begin x := x + s ; Inc := x end ;
integer procedure Rc ( n , x ) ; value n ; integer n , x ;
begin if n = 0 then Rc := x + x else Rc := Rc ( n - 1 , ( 3 * x ) - n ) end ;
procedure Swap ( x , y ) ; integer x , y ;
begin integer t ; t := x ; x := y ; y := t end ;
begin
w [ 1 ] := 10 ; w [ 2 ] := 6 ; w [ 3 ] := 1 ; w [ 4 ] := 6 ; w [ 5 ] := 10 ; w [ 6 ] := 2 ; w [ 7 ] := 4 ; w [ 8 ] := 5 ;
c := 0 ; i := 0 ; j := 0 ; k := 0 ; m := 0 ; v := 0 ;
outinteger ( 1 , S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , It ( v , 3 , 6 , Md ( ( 7 * v ) + ( ( 3 * v ) - F ( v ) ) , 10007 ) ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , Rc ( 5 , F ( 2 ) ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
m := 10 ;
outinteger ( 1 , S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , m ) ; outstring ( 1 , "\n" ) ;
i := 3 ;
Swap ( i , w [ i ] ) ;
outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , w [ 1 ] ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , w [ 2 ] ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , w [ 3 ] ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , w [ 4 ] ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , w [ 5 ] ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , w [ 6 ] ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , w [ 7 ] ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , w [ 8 ] ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" )
end
end
