begin integer c , i , j , k , m , v ;
integer array w [ 1 : 8 ] ;

integer procedure F ( x ) ; value x ; integer x ;
begin c := ( c + 1 ) ; F := ( ( x * c ) + 3 ) end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer acc ; acc := 0 ; d := lo ;
Lp : if d > hi then goto Dn ;
acc := ( acc + e ) ;
d := ( d + 1 ) ;
goto Lp ;
Dn : S := acc
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer best , cur ; d := lo ; cur := e ; best := cur ; d := ( lo + 1 ) ;
Lp : if d > hi then goto Dn ;
cur := e ;
if cur > best then best := cur ;
d := ( d + 1 ) ;
goto Lp ;
Dn : Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin integer q ; d := init ; q := 0 ;
Lp : if q >= n then goto Dn ;
d := e ;
q := ( q + 1 ) ;
goto Lp ;
Dn : It := d
end ;

integer procedure Md ( a , mm ) ; value a , mm ; integer a , mm ;
begin integer r ; r := ( a - ( mm * ( a % mm ) ) ) ; if r < 0 then r := ( r + mm ) ; Md := r end ;

integer procedure Inc ( x , s ) ; value s ; integer x , s ;
begin x := ( x + s ) ; Inc := x end ;

integer procedure Rc ( n , x ) ; value n ; integer n , x ;
if n = 0 then Rc := ( x + x ) else Rc := Rc ( ( n - 1 ) , ( ( 3 * x ) - n ) ) ;

procedure Swap ( x , y ) ; integer x , y ;
begin integer t ; t := x ; x := y ; y := t end ;

procedure Pr ( q ) ; value q ; integer q ;
begin outinteger ( 1 , q ) ; outstring ( 1 , "\n" ) end ;

i := 1 ;
Ini : if i > 8 then goto Ini2 ;
w [ i ] := Md ( ( ( ( 5 * ( i * i ) ) + ( 3 * i ) ) + 2 ) , 11 ) ;
i := ( i + 1 ) ;
goto Ini ;
Ini2 : i := 0 ;

Pr ( S ( i , 1 , 6 , ( F ( i ) + ( w [ i ] * i ) ) ) ) ;
Pr ( c ) ;

Pr ( S ( i , 1 , 4 , S ( j , i , 5 , ( ( F ( ( j - i ) ) * 2 ) - j ) ) ) ) ;
Pr ( c ) ;

Pr ( It ( v , 3 , 6 , Md ( ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) ) , 10007 ) ) ) ;
Pr ( c ) ;

Pr ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( ( F ( i ) * k ) - w [ i ] ) ) ) ) ;
Pr ( c ) ;

Pr ( Rc ( 5 , F ( 2 ) ) ) ;
Pr ( c ) ;

Pr ( Rc ( 4 , S ( i , 1 , 3 , ( F ( i ) + i ) ) ) ) ;
Pr ( c ) ;

m := 10 ;
Pr ( S ( i , 1 , 5 , ( ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ) ) ;
Pr ( m ) ;

i := 3 ;
Swap ( i , w [ i ] ) ;
Pr ( i ) ;
Pr ( w [ 1 ] ) ; Pr ( w [ 2 ] ) ; Pr ( w [ 3 ] ) ; Pr ( w [ 4 ] ) ;
Pr ( w [ 5 ] ) ; Pr ( w [ 6 ] ) ; Pr ( w [ 7 ] ) ; Pr ( w [ 8 ] ) ;

Pr ( c )
end
