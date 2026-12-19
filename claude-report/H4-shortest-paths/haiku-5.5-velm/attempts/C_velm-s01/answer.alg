begin
integer hs , pk , pn , rv , tmp , m , u , v , k , s , t , tot , cnt ;
integer array hk [ 1 : 199 ] , hn [ 1 : 199 ] ;
integer array wt [ 1 : 10 , 1 : 10 ] , fw [ 1 : 10 , 1 : 10 ] ;
integer array dd [ 1 : 10 ] , dA [ 1 : 10 ] , dB [ 1 : 10 ] , vis [ 1 : 10 ] ;
integer procedure lenA ( ua , va ) ; value ua , va ; integer ua , va ; lenA := wt [ ua , va ] ;
integer procedure lenB ( ua , va ) ; value ua , va ; integer ua , va ; lenB := ( ( wt [ ua , va ] * wt [ ua , va ] ) + ( 3 * ua ) ) + va ;
procedure hpush ( kk , nn ) ; value kk , nn ; integer kk , nn ;
begin integer ci , cp , tk , tn ;
hs := hs + 1 ; hk [ hs ] := kk ; hn [ hs ] := nn ;
ci := hs ;
sup : if ci > 1 then begin
cp := ( ci % 2 ) ;
if hk [ cp ] > hk [ ci ] then begin
tk := hk [ cp ] ; hk [ cp ] := hk [ ci ] ; hk [ ci ] := tk ;
tn := hn [ cp ] ; hn [ cp ] := hn [ ci ] ; hn [ ci ] := tn ;
ci := cp ;
goto sup
end
end
end ;
procedure hpop ;
begin integer ci , cc , tk , tn ;
pk := hk [ 1 ] ; pn := hn [ 1 ] ;
hk [ 1 ] := hk [ hs ] ; hn [ 1 ] := hn [ hs ] ;
hs := hs - 1 ;
ci := 1 ;
sdn : cc := 2 * ci ;
if cc <= hs then begin
if ( cc + 1 ) <= hs then begin if hk [ cc + 1 ] < hk [ cc ] then cc := cc + 1 end ;
if hk [ cc ] < hk [ ci ] then begin
tk := hk [ cc ] ; hk [ cc ] := hk [ ci ] ; hk [ ci ] := tk ;
tn := hn [ cc ] ; hn [ cc ] := hn [ ci ] ; hn [ ci ] := tn ;
ci := cc ;
goto sdn
end
end
end ;
procedure dijk ( lf ) ; integer procedure lf ;
begin integer ci , cu , cv , cd , cnd ;
begin if 1 < 11 then for ci := 1 , ci + 1 while ci < 11 do begin dd [ ci ] := 100000000 ; vis [ ci ] := 0 end end ;
dd [ 1 ] := 0 ;
hs := 0 ;
hpush ( 0 , 1 ) ;
ml : if hs > 0 then begin
hpop ;
cu := pn ; cd := pk ;
if vis [ cu ] = 0 then begin
vis [ cu ] := 1 ;
begin if 1 < 11 then for cv := 1 , cv + 1 while cv < 11 do if wt [ cu , cv ] > 0 then begin
cnd := cd + lf ( cu , cv ) ;
if cnd < dd [ cv ] then begin dd [ cv ] := cnd ; hpush ( cnd , cv ) end
end end
end ;
goto ml
end
end ;
rv := 2024 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do wt [ u , v ] := 0 end end ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if u != v then begin
tmp := ( 75 * rv ) + 74 ;
rv := tmp - ( 65537 * ( tmp % 65537 ) ) ;
m := rv - ( 5 * ( rv % 5 ) ) ;
if m <= 1 then wt [ u , v ] := ( rv - ( 17 * ( rv % 17 ) ) ) + 1
end end end ;
dijk ( lenA ) ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do if dd [ u ] >= 100000000 then dA [ u ] := - 1 else dA [ u ] := dd [ u ] end ;
dijk ( lenB ) ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do if dd [ u ] >= 100000000 then dB [ u ] := - 1 else dB [ u ] := dd [ u ] end ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if u = v then fw [ u , v ] := 0 else if wt [ u , v ] > 0 then fw [ u , v ] := lenB ( u , v ) else fw [ u , v ] := 100000000 end end ;
begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if ( fw [ u , k ] + fw [ k , v ] ) < fw [ u , v ] then fw [ u , v ] := fw [ u , k ] + fw [ k , v ] end end end ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do outinteger ( 1 , dA [ u ] ) end ;
outstring ( 1 , "\n" ) ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do outinteger ( 1 , dB [ u ] ) end ;
outstring ( 1 , "\n" ) ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do begin tot := 0 ; begin if 1 < 11 then for t := 1 , t + 1 while t < 11 do if fw [ s , t ] < 100000000 then tot := tot + fw [ s , t ] end ; outinteger ( 1 , tot ) end end ;
outstring ( 1 , "\n" ) ;
cnt := 0 ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do begin if 1 < 11 then for t := 1 , t + 1 while t < 11 do if ( s != t ) & ( fw [ s , t ] < 100000000 ) then cnt := cnt + 1 end end ;
outinteger ( 1 , cnt ) ;
outstring ( 1 , "\n" ) ;
end
