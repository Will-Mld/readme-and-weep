begin integer c , i , j , k , m , v ;
array w [ 1 : 8 ] ;
integer procedure Md ( a , b ) ; value a , b ; integer a , b ;
begin integer r ;
r := a - ( b * ( a % b ) ) ;
if r < 0 then r := r + b ;
Md := r
end ;
integer procedure F ( x ) ; value x ; integer x ;
begin c := c + 1 ; F := ( x * c ) + 3 end ;
integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer tot ;
tot := 0 ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do tot := tot + e end ;
S := tot
end ;
integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer cur , best ;
best := - 1000000000 ;
begin if lo < ( hi + 1 ) then for d := lo , d + 1 while d < ( hi + 1 ) do begin cur := e ; if cur > best then best := cur end end ;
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
if n = 0 then Rc := x + x else Rc := Rc ( n - 1 , ( 3 * x ) - n ) ;
procedure Swap ( x , y ) ; integer x , y ;
begin integer t ; t := x ; x := y ; y := t end ;
c := 0 ; i := 0 ; j := 0 ; k := 0 ; m := 0 ; v := 0 ;
begin if 1 < 9 then for i := 1 , i + 1 while i < 9 do w [ i ] := Md ( ( 5 * ( i * i ) ) + ( ( 3 * i ) + 2 ) , 11 ) end ;
i := 0 ;
outinteger ( 1 , S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , It ( v , 3 , 6 , Md ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ; outstring ( 1 , "\n" ) ;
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
