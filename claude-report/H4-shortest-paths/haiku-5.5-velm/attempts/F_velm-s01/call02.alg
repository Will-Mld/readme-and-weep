begin
integer x , t , k , u , v , rv , m5 , i , j , s , cnt , total , q ;
integer array rr [ 0 : 91 ] ;
integer array ed [ 0 : 11 , 0 : 11 ] , wt [ 0 : 11 , 0 : 11 ] , fw [ 0 : 11 , 0 : 11 ] ;
integer array dd [ 0 : 11 ] , dn [ 0 : 11 ] ;
integer array hk [ 0 : 319 ] , hv [ 0 : 319 ] ;
integer hs , pk , pv ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin integer c , p , q , t1 , t2 ;
hs := hs + 1 ; c := hs ; hk [ c ] := key ; hv [ c ] := node ;
for q := 1 while ( c > 1 ) & ( hk [ c % 2 ] > hk [ c ] ) do
begin p := c % 2 ;
t1 := hk [ c ] ; hk [ c ] := hk [ p ] ; hk [ p ] := t1 ;
t2 := hv [ c ] ; hv [ c ] := hv [ p ] ; hv [ p ] := t2 ;
c := p
end
end ;

procedure pop ;
begin integer c , m , l , r , q , qxgo , t1 , t2 ;
pk := hk [ 1 ] ; pv := hv [ 1 ] ;
hk [ 1 ] := hk [ hs ] ; hv [ 1 ] := hv [ hs ] ; hs := hs - 1 ;
c := 1 ; qxgo := 1 ;
for q := 1 while qxgo = 1 do
begin
l := 2 * c ; r := l + 1 ; m := c ;
if ( l <= hs ) & ( hk [ l ] < hk [ m ] ) then m := l ;
if ( r <= hs ) & ( hk [ r ] < hk [ m ] ) then m := r ;
if m = c then qxgo := 0 else
begin
t1 := hk [ c ] ; hk [ c ] := hk [ m ] ; hk [ m ] := t1 ;
t2 := hv [ c ] ; hv [ c ] := hv [ m ] ; hv [ m ] := t2 ;
c := m
end
end
end ;

procedure dijk ( len ) ; integer procedure len ;
begin integer i , u , v , nd , q ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin dd [ i ] := 1000000 ; dn [ i ] := 0 end end ;
dd [ 1 ] := 0 ; hs := 0 ;
push ( 0 , 1 ) ;
for q := 1 while hs > 0 do
begin
pop ; u := pv ;
if dn [ u ] = 0 then
begin
dn [ u ] := 1 ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if ( ed [ u , v ] = 1 ) & ( dn [ v ] = 0 ) then
begin
nd := dd [ u ] + len ( u , v ) ;
if nd < dd [ v ] then begin dd [ v ] := nd ; push ( nd , v ) end
end end
end
end
end ;

integer procedure lenA ( a , b ) ; value a , b ; integer a , b ;
lenA := wt [ a , b ] ;
integer procedure lenB ( a , b ) ; value a , b ; integer a , b ;
lenB := ( wt [ a , b ] * wt [ a , b ] ) + ( ( 3 * a ) + b ) ;

rr [ 0 ] := 2024 ;
begin if 1 < 91 then for t := 1 , t + 1 while t < 91 do
begin x := ( 75 * rr [ t - 1 ] ) + 74 ; rr [ t ] := x - ( ( x % 65537 ) * 65537 ) end end ;

begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin ed [ u , v ] := 0 ; wt [ u , v ] := 0 ; fw [ u , v ] := 1000000 end end end ;

k := 0 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if u != v then begin
k := k + 1 ; rv := rr [ k ] ;
m5 := rv - ( ( rv % 5 ) * 5 ) ;
if ( m5 = 0 ) | ( m5 = 1 ) then begin
ed [ u , v ] := 1 ;
wt [ u , v ] := ( rv - ( ( rv % 17 ) * 17 ) ) + 1 ;
fw [ u , v ] := ( wt [ u , v ] * wt [ u , v ] ) + ( ( 3 * u ) + v )
end
end end end ;

dijk ( lenA ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin if dd [ i ] >= 1000000 then outinteger ( 1 , - 1 ) else outinteger ( 1 , dd [ i ] ) end end ;
outstring ( 1 , "\n" ) ;

dijk ( lenB ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin if dd [ i ] >= 1000000 then outinteger ( 1 , - 1 ) else outinteger ( 1 , dd [ i ] ) end end ;
outstring ( 1 , "\n" ) ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do fw [ i , i ] := 0 end ;
begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
if ( fw [ i , k ] < 1000000 ) & ( fw [ k , j ] < 1000000 ) then
if ( fw [ i , k ] + fw [ k , j ] ) < fw [ i , j ] then fw [ i , j ] := fw [ i , k ] + fw [ k , j ] end end end ;

begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do begin
total := 0 ;
begin if 1 < 11 then for t := 1 , t + 1 while t < 11 do if fw [ s , t ] < 1000000 then total := total + fw [ s , t ] end ;
outinteger ( 1 , total )
end end ;
outstring ( 1 , "\n" ) ;

cnt := 0 ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do begin if 1 < 11 then for t := 1 , t + 1 while t < 11 do
if ( s != t ) & ( fw [ s , t ] < 1000000 ) then cnt := cnt + 1 end end ;
outinteger ( 1 , cnt ) ; outstring ( 1 , "\n" ) ;
end
