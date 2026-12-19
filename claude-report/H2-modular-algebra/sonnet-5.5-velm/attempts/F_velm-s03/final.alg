begin
integer p , i , j , k , x , det , s , t , da , db , d ;
integer array a [ 1 : 6 , 1 : 6 ] , m [ 1 : 6 , 1 : 13 ] , c [ 1 : 6 , 1 : 6 ] , diag [ 1 : 6 ] ;
integer array pp [ - 1 : 11 ] , uu [ - 1 : 11 ] , vv [ - 1 : 11 ] , prod [ - 1 : 11 ] , g [ - 1 : 11 ] , h [ - 1 : 11 ] ;

integer procedure md ( v ) ; value v ; integer v ;
begin integer r ;
r := v - ( p * ( v % p ) ) ;
if r < 0 then r := r + p ;
md := r
end ;

integer procedure inv ( v ) ; value v ; integer v ;
begin integer r , n ;
r := 1 ;
begin if 1 < ( p - 1 ) then for n := 1 , n + 1 while n < ( p - 1 ) do r := md ( r * v ) end ;
inv := r
end ;

procedure out ( v ) ; value v ; integer v ;
begin outinteger ( 1 , v ) ; outstring ( 1 , "\n" ) end ;

procedure set1 ( q ) ; integer array q ;
begin integer n ;
begin if - 1 < 12 then for n := - 1 , n + 1 while n < 12 do q [ n ] := 0 end ;
q [ 0 ] := 1
end ;

procedure mulby ( q , c0 , c1 , c2 ) ; value c0 , c1 , c2 ; integer array q ; integer c0 , c1 , c2 ;
begin integer n ;
begin if 10 > ( - 1 ) then for n := 10 , n + ( - 1 ) while n > ( - 1 ) do
q [ n ] := md ( md ( c0 * q [ n ] ) + ( ( if n >= 1 then md ( c1 * q [ n - 1 ] ) else 0 )
+ ( if n >= 2 then md ( c2 * q [ n - 2 ] ) else 0 ) ) ) end
end ;

procedure remd ( q , dq , w , dw ) ; value dq , dw ; integer array q , w ; integer dq , dw ;
begin integer n , l , fac , iv ;
iv := inv ( w [ dw ] ) ;
begin if dq > ( dw - 1 ) then for n := dq , n + ( - 1 ) while n > ( dw - 1 ) do
begin
fac := md ( q [ n ] * iv ) ;
begin if 0 < ( dw + 1 ) then for l := 0 , l + 1 while l < ( dw + 1 ) do
q [ ( n - dw ) + l ] := md ( q [ ( n - dw ) + l ] - md ( fac * w [ l ] ) ) end
end end
end ;

p := 32003 ;
x := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
x := md ( ( x * x ) + ( ( 7 * x ) + 3 ) ) ;
a [ i , j ] := x
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do m [ i , j ] := 0 end ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do m [ i , j ] := a [ i , j ] end ;
m [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
m [ i , 7 + i ] := 1
end end ;
det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
diag [ k ] := m [ k , k ] ;
det := md ( det * m [ k , k ] ) ;
s := inv ( m [ k , k ] ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then k + 1 else i + 1 ) while qxc1x0 ( i < 7 ) do
begin
t := md ( m [ i , k ] * s ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do m [ i , j ] := md ( m [ i , j ] - md ( t * m [ k , j ] ) ) end
end end
end end ;
begin if 6 > 0 then for k := 6 , k + ( - 1 ) while k > 0 do
begin
s := inv ( m [ k , k ] ) ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do m [ k , j ] := md ( m [ k , j ] * s ) end ;
begin if 1 < k then for i := 1 , i + 1 while i < k do
begin
t := m [ i , k ] ;
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do m [ i , j ] := md ( m [ i , j ] - md ( t * m [ k , j ] ) ) end
end end
end end ;
out ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( m [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do out ( m [ 1 , j ] ) end ;
s := 0 ; t := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
c [ i , j ] := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do c [ i , j ] := md ( c [ i , j ] + md ( a [ i , k ] * a [ k , j ] ) ) end ;
t := md ( t + c [ i , j ] ) ;
if i = j then s := md ( s + c [ i , j ] )
end end end ;
out ( s ) ; out ( t ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( diag [ i ] ) end ;

set1 ( uu ) ; set1 ( vv ) ;
mulby ( uu , md ( - 3 ) , 1 , 0 ) ;
mulby ( uu , 7 , 1 , 0 ) ;
mulby ( uu , md ( - 12 ) , 1 , 0 ) ;
mulby ( uu , 4 , 1 , 0 ) ;
mulby ( vv , md ( - 3 ) , 1 , 0 ) ;
mulby ( vv , md ( - 12 ) , 1 , 0 ) ;
mulby ( vv , 9 , 5 , 1 ) ;
mulby ( vv , md ( - 2 ) , 1 , 0 ) ;

begin if - 1 < 12 then for i := - 1 , i + 1 while i < 12 do pp [ i ] := 0 end ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do pp [ i ] := md ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) end ;
remd ( pp , 9 , uu , 4 ) ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( pp [ i ] ) end ;

begin if - 1 < 12 then for i := - 1 , i + 1 while i < 12 do begin g [ i ] := vv [ i ] ; h [ i ] := uu [ i ] end end ;
da := 5 ; db := 4 ;
qxstep :
remd ( g , da , h , db ) ;
d := db - 1 ;
skip :
if d >= 0 then
if g [ d ] = 0 then begin d := d - 1 ; goto skip end ;
begin if - 1 < 12 then for i := - 1 , i + 1 while i < 12 do
begin t := g [ i ] ; g [ i ] := h [ i ] ; h [ i ] := t end end ;
da := db ; db := d ;
if db >= 0 then goto qxstep ;
s := inv ( g [ da ] ) ;
if da != 2 then outstring ( 1 , "BADDEGREE\n" ) ;
out ( md ( g [ 0 ] * s ) ) ; out ( md ( g [ 1 ] * s ) ) ;

begin if - 1 < 12 then for i := - 1 , i + 1 while i < 12 do prod [ i ] := 0 end ;
begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do
begin if 0 < 6 then for j := 0 , j + 1 while j < 6 do
prod [ i + j ] := md ( prod [ i + j ] + md ( uu [ i ] * vv [ j ] ) ) end end ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( prod [ i ] ) end
end
