begin
integer i , j , k , t , c , s , d , q , deg , tr , tot ;
integer array xs [ 0 : 36 ] ;
integer array a [ 1 : 6 , 1 : 6 ] , lm [ 1 : 6 , 1 : 6 ] , um [ 1 : 6 , 1 : 6 ] , cc [ 1 : 6 , 1 : 6 ] , bm [ 1 : 6 , 1 : 7 ] , res [ 1 : 6 , 1 : 7 ] ;
integer array bv [ 1 : 6 ] , iu [ 1 : 6 ] , w [ 1 : 6 ] , pc [ 0 : 9 ] , rr [ 0 : 9 ] , pv [ 0 : 9 ] , uc [ 0 : 5 ] , cf [ 0 : 12 ] , tt [ 0 : 12 ] ;
integer procedure md ( x ) ; value x ; integer x ;
begin integer r ; r := x - ( ( x % 32003 ) * 32003 ) ; if r < 0 then r := r + 32003 ; md := r end ;
integer procedure inv ( x ) ; value x ; integer x ;
begin integer i , r ; r := 1 ; begin if 1 < 32002 then for i := 1 , i + 1 while i < 32002 do r := md ( r * x ) end ; inv := r end ;
procedure reset ;
begin integer k ; deg := 0 ; begin if 0 < 14 then for k := 0 , k + 1 while k < 14 do cf [ k ] := 0 end ; cf [ 0 ] := 1 end ;
procedure mulq ( q0 , q1 , q2 ) ; value q0 , q1 , q2 ; integer q0 , q1 , q2 ;
begin integer k , dg ;
dg := 2 ; if q2 = 0 then dg := 1 ;
begin if 0 < 14 then for k := 0 , k + 1 while k < 14 do tt [ k ] := 0 end ;
begin if 0 < ( deg + 1 ) then for k := 0 , k + 1 while k < ( deg + 1 ) do begin
tt [ k ] := md ( tt [ k ] + ( q0 * cf [ k ] ) ) ;
tt [ k + 1 ] := md ( tt [ k + 1 ] + ( q1 * cf [ k ] ) ) ;
tt [ k + 2 ] := md ( tt [ k + 2 ] + ( q2 * cf [ k ] ) )
end end ;
begin if 0 < ( deg + ( dg + 1 ) ) then for k := 0 , k + 1 while k < ( deg + ( dg + 1 ) ) do cf [ k ] := tt [ k ] end ;
deg := deg + dg
end ;
xs [ 0 ] := 12345 ;
begin if 1 < 37 then for t := 1 , t + 1 while t < 37 do xs [ t ] := md ( ( xs [ t - 1 ] * xs [ t - 1 ] ) + ( ( 7 * xs [ t - 1 ] ) + 3 ) ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do a [ i , j ] := xs [ ( 6 * ( i - 1 ) ) + j ] end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do bv [ i ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) end ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do begin
lm [ k , k ] := 1 ;
begin if k < 7 then for j := k , j + 1 while j < 7 do begin
s := a [ k , j ] ;
begin if 1 < k then for t := 1 , t + 1 while t < k do s := md ( s - ( lm [ k , t ] * um [ t , j ] ) ) end ;
um [ k , j ] := md ( s )
end end ;
iu [ k ] := inv ( um [ k , k ] ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then k + 1 else i + 1 ) while qxc1x0 ( i < 7 ) do begin
s := a [ i , k ] ;
begin if 1 < k then for t := 1 , t + 1 while t < k do s := md ( s - ( lm [ i , t ] * um [ t , k ] ) ) end ;
lm [ i , k ] := md ( s * iu [ k ] )
end end
end end ;
d := 1 ; begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do d := md ( d * um [ k , k ] ) end ;
outinteger ( 1 , d ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 8 then for c := 1 , c + 1 while c < 8 do bm [ i , c ] := 0 end end ;
begin if 1 < 7 then for c := 1 , c + 1 while c < 7 do bm [ c , c ] := 1 end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do bm [ i , 7 ] := bv [ i ] end ;
begin if 1 < 8 then for c := 1 , c + 1 while c < 8 do begin
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin
s := bm [ i , c ] ;
begin if 1 < i then for t := 1 , t + 1 while t < i do s := md ( s - ( lm [ i , t ] * w [ t ] ) ) end ;
w [ i ] := md ( s )
end end ;
begin if 6 > 0 then for i := 6 , i + ( - 1 ) while i > 0 do begin
s := w [ i ] ;
begin Boolean qxp2x0 ; Boolean procedure qxc2x0 ( c ) ; Boolean c ; begin qxp2x0 := false ; qxc2x0 := c end ; qxp2x0 := true ; for t := ( if qxp2x0 then i + 1 else t + 1 ) while qxc2x0 ( t < 7 ) do s := md ( s - ( um [ i , t ] * res [ t , c ] ) ) end ;
res [ i , c ] := md ( s * iu [ i ] )
end end
end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , res [ i , 7 ] ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for c := 1 , c + 1 while c < 7 do outinteger ( 1 , res [ 1 , c ] ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do s := md ( s + ( a [ i , k ] * a [ k , j ] ) ) end ;
cc [ i , j ] := s
end end end ;
tr := 0 ; tot := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do begin
tot := tot + cc [ i , j ] ;
if i = j then tr := tr + cc [ i , j ]
end end end ;
outinteger ( 1 , md ( tr ) ) ; outinteger ( 1 , md ( tot ) ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , um [ i , i ] ) end ; outstring ( 1 , "\n" ) ;
reset ;
mulq ( - 3 , 1 , 0 ) ; mulq ( 7 , 1 , 0 ) ; mulq ( - 12 , 1 , 0 ) ; mulq ( 4 , 1 , 0 ) ;
begin if 0 < 5 then for k := 0 , k + 1 while k < 5 do uc [ k ] := cf [ k ] end ;
begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do pc [ t ] := md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) end ;
begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do rr [ t ] := pc [ t ] end ;
begin if 9 > 3 then for k := 9 , k + ( - 1 ) while k > 3 do begin
q := rr [ k ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do rr [ k - ( 4 + j ) ] := md ( rr [ k - ( 4 + j ) ] - ( q * uc [ j ] ) ) end
end end ;
begin if 0 < 4 then for k := 0 , k + 1 while k < 4 do outinteger ( 1 , rr [ k ] ) end ; outstring ( 1 , "\n" ) ;
reset ;
mulq ( - 3 , 1 , 0 ) ; mulq ( - 12 , 1 , 0 ) ;
outinteger ( 1 , cf [ 0 ] ) ; outinteger ( 1 , cf [ 1 ] ) ; outstring ( 1 , "\n" ) ;
reset ;
mulq ( - 3 , 1 , 0 ) ; mulq ( 7 , 1 , 0 ) ; mulq ( - 12 , 1 , 0 ) ; mulq ( 4 , 1 , 0 ) ;
mulq ( - 3 , 1 , 0 ) ; mulq ( - 12 , 1 , 0 ) ; mulq ( 9 , 5 , 1 ) ; mulq ( - 2 , 1 , 0 ) ;
begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do pv [ k ] := cf [ k ] end ;
begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do outinteger ( 1 , pv [ k ] ) end ; outstring ( 1 , "\n" )
end
