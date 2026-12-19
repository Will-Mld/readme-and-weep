begin
integer array hk [ 1 : 299 ] , hv [ 1 : 299 ] ;
integer hn , topk , topv , a , i , j , k , u , v , idx , r , x , y , s , t , cnt , ssum ;
integer array W [ 1 : 10 , 1 : 10 ] , FD [ 1 : 10 , 1 : 10 ] ;
integer array dd [ 1 : 10 ] , vis [ 1 : 10 ] ;
integer array rv [ 0 : 90 ] ;

procedure hpush ( kk , vv ) ; value kk , vv ; integer kk , vv ;
begin integer i , pa , tk , tv ;
hn := hn + 1 ; i := hn ; hk [ i ] := kk ; hv [ i ] := vv ;
up : if i > 1 then begin
pa := i % 2 ;
if hk [ pa ] > hk [ i ] then begin
tk := hk [ pa ] ; hk [ pa ] := hk [ i ] ; hk [ i ] := tk ;
tv := hv [ pa ] ; hv [ pa ] := hv [ i ] ; hv [ i ] := tv ;
i := pa ; goto up
end
end
end ;

procedure hpop ;
begin integer i , c , tk , tv ;
topk := hk [ 1 ] ; topv := hv [ 1 ] ;
hk [ 1 ] := hk [ hn ] ; hv [ 1 ] := hv [ hn ] ; hn := hn - 1 ;
i := 1 ;
dn : c := 2 * i ;
if c > hn then goto fin ;
if c < hn then begin if hk [ c + 1 ] < hk [ c ] then c := c + 1 end ;
if hk [ c ] < hk [ i ] then begin
tk := hk [ c ] ; hk [ c ] := hk [ i ] ; hk [ i ] := tk ;
tv := hv [ c ] ; hv [ c ] := hv [ i ] ; hv [ i ] := tv ;
i := c ; goto dn
end ;
fin :
end ;

integer procedure lenA ( p , q ) ; value p , q ; integer p , q ;
lenA := W [ p , q ] ;

integer procedure lenB ( p , q ) ; value p , q ; integer p , q ;
lenB := ( W [ p , q ] * W [ p , q ] ) + ( ( 3 * p ) + q ) ;

procedure dijk ( src , lenf ) ; value src ; integer src ; integer procedure lenf ;
begin integer i , x , d , y , nd ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin dd [ i ] := 1000000 ; vis [ i ] := 0 end end ;
dd [ src ] := 0 ; hn := 0 ; hpush ( 0 , src ) ;
dl : if hn = 0 then goto dend ;
hpop ;
x := topv ; d := topk ;
if vis [ x ] = 0 then begin
vis [ x ] := 1 ;
begin if 1 < 11 then for y := 1 , y + 1 while y < 11 do if W [ x , y ] > 0 then begin
nd := d + lenf ( x , y ) ;
if nd < dd [ y ] then begin dd [ y ] := nd ; hpush ( nd , y ) end
end end
end ;
goto dl ;
dend :
end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do W [ i , j ] := 0 end end ;
rv [ 0 ] := 2024 ;
begin if 1 < 91 then for idx := 1 , idx + 1 while idx < 91 do begin
a := ( 75 * rv [ idx - 1 ] ) + 74 ;
rv [ idx ] := a - ( 65537 * ( a % 65537 ) )
end end ;

idx := 0 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if u != v then begin
idx := idx + 1 ; r := rv [ idx ] ;
if ( r - ( 5 * ( r % 5 ) ) ) <= 1 then W [ u , v ] := ( r - ( 17 * ( r % 17 ) ) ) + 1
end end end ;

dijk ( 1 , lenA ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do if dd [ i ] = 1000000 then outinteger ( 1 , - 1 ) else outinteger ( 1 , dd [ i ] ) end ;
outstring ( 1 , "\n" ) ;

dijk ( 1 , lenB ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do if dd [ i ] = 1000000 then outinteger ( 1 , - 1 ) else outinteger ( 1 , dd [ i ] ) end ;
outstring ( 1 , "\n" ) ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
if i = j then FD [ i , j ] := 0 else if W [ i , j ] > 0 then FD [ i , j ] := ( W [ i , j ] * W [ i , j ] ) + ( ( 3 * i ) + j ) else FD [ i , j ] := 1000000 end end ;

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
if ( ( FD [ i , k ] + FD [ k , j ] ) < FD [ i , j ] ) then FD [ i , j ] := FD [ i , k ] + FD [ k , j ] end end end ;

begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do begin
ssum := 0 ;
begin if 1 < 11 then for t := 1 , t + 1 while t < 11 do if FD [ s , t ] < 1000000 then ssum := ssum + FD [ s , t ] end ;
outinteger ( 1 , ssum )
end end ;
outstring ( 1 , "\n" ) ;

cnt := 0 ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do begin if 1 < 11 then for t := 1 , t + 1 while t < 11 do
if FD [ s , t ] < 1000000 then cnt := cnt + 1 end end ;
outinteger ( 1 , cnt - 10 ) ;
outstring ( 1 , "\n" )
end
