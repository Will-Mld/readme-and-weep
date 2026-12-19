begin
integer i , j , k , s , t , d , da , db , qd , it , dt , tr , tot , tdg , qq , ivb , g0 , g1 ;
integer array A [ 1 : 6 , 1 : 6 ] , M [ 1 : 6 , 1 : 6 ] , L [ 1 : 6 , 1 : 6 ] , CC [ 1 : 6 , 1 : 6 ] ;
integer array XS [ 0 : 36 ] , bv [ 1 : 6 ] , rv [ 1 : 6 ] , yv [ 1 : 6 ] , sv [ 1 : 6 ] ;
integer array PP [ 0 : 9 ] , UP [ 0 : 4 ] , VP [ 0 : 5 ] , WP [ 0 : 9 ] , Q [ 0 : 14 ] , AG [ 0 : 14 ] , BG [ 0 : 14 ] , TG [ 0 : 14 ] ;

integer procedure md ( v ) ; value v ; integer v ;
begin integer rr ;
rr := v - ( 32003 * ( v % 32003 ) ) ;
md := if rr < 0 then rr + 32003 else rr
end ;

integer procedure pw ( ba , ex ) ; value ba , ex ; integer ba , ex ;
begin integer res , bs , ee , ll ;
res := 1 ; bs := md ( ba ) ; ee := ex ;
begin if 1 < 17 then for ll := 1 , ll + 1 while ll < 17 do
begin
if ( ee - ( 2 * ( ee % 2 ) ) ) = 1 then res := md ( res * bs ) ;
bs := md ( bs * bs ) ;
ee := ee % 2
end end ;
pw := res
end ;

procedure initq ;
begin integer kz ;
begin if 0 < 14 then for kz := 0 , kz + 1 while kz < 14 do Q [ kz ] := 0 end ;
Q [ 0 ] := 1 ; qd := 0
end ;

procedure mullin ( rt ) ; value rt ; integer rt ;
begin integer kk ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for kk := ( if qxp1x0 then qd + 1 else kk + ( - 1 ) ) while qxc1x0 ( kk > ( - 1 ) ) do
Q [ kk ] := md ( ( if kk >= 1 then Q [ kk - 1 ] else 0 ) - ( rt * Q [ kk ] ) ) end ;
qd := qd + 1
end ;

procedure mulq ( a1 , a0 ) ; value a1 , a0 ; integer a1 , a0 ;
begin integer kq ;
begin Boolean qxp2x0 ; Boolean procedure qxc2x0 ( c ) ; Boolean c ; begin qxp2x0 := false ; qxc2x0 := c end ; qxp2x0 := true ; for kq := ( if qxp2x0 then qd + 2 else kq + ( - 1 ) ) while qxc2x0 ( kq > ( - 1 ) ) do
Q [ kq ] := md ( ( ( if kq >= 2 then Q [ kq - 2 ] else 0 ) + ( a1 * ( if kq >= 1 then Q [ kq - 1 ] else 0 ) ) ) + ( a0 * Q [ kq ] ) ) end ;
qd := qd + 2
end ;

procedure sol ;
begin integer ri , cj , acc ;
begin if 1 < 7 then for ri := 1 , ri + 1 while ri < 7 do
begin
acc := rv [ ri ] ;
begin if 1 < ri then for cj := 1 , cj + 1 while cj < ri do acc := md ( acc - ( L [ ri , cj ] * yv [ cj ] ) ) end ;
yv [ ri ] := acc
end end ;
begin if 6 > 0 then for ri := 6 , ri + ( - 1 ) while ri > 0 do
begin
acc := yv [ ri ] ;
begin Boolean qxp3x0 ; Boolean procedure qxc3x0 ( c ) ; Boolean c ; begin qxp3x0 := false ; qxc3x0 := c end ; qxp3x0 := true ; for cj := ( if qxp3x0 then ri + 1 else cj + 1 ) while qxc3x0 ( cj < 7 ) do acc := md ( acc - ( M [ ri , cj ] * sv [ cj ] ) ) end ;
sv [ ri ] := md ( acc * pw ( M [ ri , ri ] , 32001 ) )
end end
end ;

procedure remp ;
begin integer dd , kk2 , qq2 , ivb2 ;
ivb2 := pw ( BG [ db ] , 32001 ) ;
begin if da > ( db - 1 ) then for dd := da , dd + ( - 1 ) while dd > ( db - 1 ) do
begin
qq2 := md ( AG [ dd ] * ivb2 ) ;
begin if 0 < ( db + 1 ) then for kk2 := 0 , kk2 + 1 while kk2 < ( db + 1 ) do AG [ ( dd - db ) + kk2 ] := md ( AG [ ( dd - db ) + kk2 ] - ( qq2 * BG [ kk2 ] ) ) end
end end ;
da := - 1 ;
begin Boolean qxp4x0 ; Boolean procedure qxc4x0 ( c ) ; Boolean c ; begin qxp4x0 := false ; qxc4x0 := c end ; qxp4x0 := true ; for dd := ( if qxp4x0 then db - 1 else dd + ( - 1 ) ) while qxc4x0 ( dd > ( - 1 ) ) do if da < 0 & AG [ dd ] != 0 then da := dd end
end ;

XS [ 0 ] := 12345 ;
begin if 1 < 37 then for t := 1 , t + 1 while t < 37 do XS [ t ] := md ( ( ( ( XS [ t - 1 ] * XS [ t - 1 ] ) + ( 7 * XS [ t - 1 ] ) ) + 3 ) ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do A [ i , j ] := XS [ ( 6 * ( i - 1 ) ) + j ] end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do bv [ i ] := md ( ( ( ( 3 * i ) * i ) + ( 7 * i ) ) + 1 ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do M [ i , j ] := A [ i , j ] end end ;

begin if 1 < 6 then for k := 1 , k + 1 while k < 6 do
begin Boolean qxp5x0 ; Boolean procedure qxc5x0 ( c ) ; Boolean c ; begin qxp5x0 := false ; qxc5x0 := c end ; qxp5x0 := true ; for i := ( if qxp5x0 then k + 1 else i + 1 ) while qxc5x0 ( i < 7 ) do
begin
L [ i , k ] := md ( M [ i , k ] * pw ( M [ k , k ] , 32001 ) ) ;
begin if k < 7 then for j := k , j + 1 while j < 7 do M [ i , j ] := md ( M [ i , j ] - ( L [ i , k ] * M [ k , j ] ) ) end
end end end ;

dt := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do dt := md ( dt * M [ k , k ] ) end ;
outinteger ( 1 , dt ) ; outstring ( 1 , "\n" ) ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do rv [ i ] := bv [ i ] end ;
sol ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , sv [ i ] ) end ;
outstring ( 1 , "\n" ) ;

begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do rv [ i ] := if i = j then 1 else 0 end ;
sol ;
outinteger ( 1 , sv [ 1 ] )
end end ;
outstring ( 1 , "\n" ) ;

begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do s := md ( s + ( A [ i , k ] * A [ k , j ] ) ) end ;
CC [ i , j ] := s
end end end ;
tr := 0 ; tot := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do tr := md ( tr + CC [ i , i ] ) end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do tot := md ( tot + CC [ i , j ] ) end end ;
outinteger ( 1 , tr ) ; outinteger ( 1 , tot ) ; outstring ( 1 , "\n" ) ;

begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do outinteger ( 1 , M [ k , k ] ) end ;
outstring ( 1 , "\n" ) ;

begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do PP [ t ] := md ( ( ( ( 29 * t ) * t ) * t ) + ( ( 17 * t ) + 5 ) ) end ;
initq ; mullin ( 3 ) ; mullin ( 31996 ) ; mullin ( 12 ) ; mullin ( 31999 ) ;
begin if 0 < 5 then for k := 0 , k + 1 while k < 5 do UP [ k ] := Q [ k ] end ;
begin if 9 > 3 then for d := 9 , d + ( - 1 ) while d > 3 do
begin
qq := PP [ d ] ;
begin if 0 < 5 then for k := 0 , k + 1 while k < 5 do PP [ ( d - 4 ) + k ] := md ( PP [ ( d - 4 ) + k ] - ( qq * UP [ k ] ) ) end
end end ;
begin if 0 < 4 then for k := 0 , k + 1 while k < 4 do outinteger ( 1 , PP [ k ] ) end ;
outstring ( 1 , "\n" ) ;

initq ; mullin ( 3 ) ; mullin ( 12 ) ; mulq ( 5 , 9 ) ; mullin ( 2 ) ;
begin if 0 < 6 then for k := 0 , k + 1 while k < 6 do VP [ k ] := Q [ k ] end ;
begin if 0 < 14 then for k := 0 , k + 1 while k < 14 do AG [ k ] := 0 end ;
begin if 0 < 14 then for k := 0 , k + 1 while k < 14 do BG [ k ] := 0 end ;
begin if 0 < 5 then for k := 0 , k + 1 while k < 5 do AG [ k ] := UP [ k ] end ;
begin if 0 < 6 then for k := 0 , k + 1 while k < 6 do BG [ k ] := VP [ k ] end ;
da := 4 ; db := 5 ;
begin if 1 < 14 then for it := 1 , it + 1 while it < 14 do
if db >= 0 then
begin
remp ;
begin if 0 < 14 then for k := 0 , k + 1 while k < 14 do TG [ k ] := AG [ k ] end ;
tdg := da ;
begin if 0 < 14 then for k := 0 , k + 1 while k < 14 do AG [ k ] := BG [ k ] end ;
da := db ;
begin if 0 < 14 then for k := 0 , k + 1 while k < 14 do BG [ k ] := TG [ k ] end ;
db := tdg
end end ;
ivb := pw ( AG [ da ] , 32001 ) ;
g0 := md ( AG [ 0 ] * ivb ) ; g1 := md ( AG [ 1 ] * ivb ) ;
outinteger ( 1 , g0 ) ; outinteger ( 1 , g1 ) ; outstring ( 1 , "\n" ) ;

begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do WP [ k ] := 0 end ;
begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do begin if 0 < 6 then for j := 0 , j + 1 while j < 6 do WP [ i + j ] := md ( WP [ i + j ] + ( UP [ i ] * VP [ j ] ) ) end end ;
begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do outinteger ( 1 , WP [ k ] ) end ;
outstring ( 1 , "\n" )
end
