begin
integer array r [ 0 : 90 ] ;
integer array ed [ 1 : 10 , 1 : 10 ] ;
integer array dist [ 1 : 10 ] , vis [ 1 : 10 ] ;
integer array fw [ 1 : 10 , 1 : 10 ] ;
integer array hk [ 1 : 199 ] , hn [ 1 : 199 ] ;
integer array dA [ 1 : 10 ] , dB [ 1 : 10 ] , sB [ 1 : 10 ] ;
integer hsz , pk , pn , inf , t , u , v , w , x , m5 , m17 , i , j , k , s , tt , cnt , tot ;

integer procedure lenA ( a , b , c ) ; value a , b , c ; integer a , b , c ;
lenA := c ;

integer procedure lenB ( a , b , c ) ; value a , b , c ; integer a , b , c ;
lenB := c * ( c + ( 3 * ( a + b ) ) ) ;

procedure hpush ( kk , nd ) ; value kk , nd ; integer kk , nd ;
begin integer cc , p , tmp ;
hsz := hsz + 1 ; cc := hsz ; hk [ cc ] := kk ; hn [ cc ] := nd ;
Up : if cc > 1 then begin
p := cc % 2 ;
if hk [ p ] > hk [ cc ] then begin
tmp := hk [ p ] ; hk [ p ] := hk [ cc ] ; hk [ cc ] := tmp ;
tmp := hn [ p ] ; hn [ p ] := hn [ cc ] ; hn [ cc ] := tmp ;
cc := p ; goto Up
end
end
end ;

procedure hpop ;
begin integer cc , l , tmp ;
pk := hk [ 1 ] ; pn := hn [ 1 ] ;
hk [ 1 ] := hk [ hsz ] ; hn [ 1 ] := hn [ hsz ] ; hsz := hsz - 1 ;
cc := 1 ;
Dn : l := 2 * cc ;
if l <= hsz then begin
if l < hsz then begin if hk [ l + 1 ] < hk [ l ] then l := l + 1 end ;
if hk [ l ] < hk [ cc ] then begin
tmp := hk [ l ] ; hk [ l ] := hk [ cc ] ; hk [ cc ] := tmp ;
tmp := hn [ l ] ; hn [ l ] := hn [ cc ] ; hn [ cc ] := tmp ;
cc := l ; goto Dn
end
end
end ;

procedure Dijkstra ( src , lf ) ; value src ; integer src ; integer procedure lf ;
begin integer i , u , v , w , d , nd ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin dist [ i ] := inf ; vis [ i ] := 0 end end ;
dist [ src ] := 0 ; hsz := 0 ; hpush ( 0 , src ) ;
Lp : if hsz > 0 then begin
hpop ; d := pk ; u := pn ;
if vis [ u ] = 0 then begin
vis [ u ] := 1 ;
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do if ed [ u , v ] > 0 then begin
w := ed [ u , v ] ; nd := d + lf ( u , v , w ) ;
if nd < dist [ v ] then begin
dist [ v ] := nd ; hpush ( nd , v )
end
end end
end ;
goto Lp
end
end ;

procedure pr ( q ) ; value q ; integer q ;
if q >= inf then outinteger ( 1 , - 1 ) else outinteger ( 1 , q ) ;

inf := 1000000 ;
r [ 0 ] := 2024 ;
begin if 1 < 91 then for i := 1 , i + 1 while i < 91 do begin x := 75 * ( r [ i - 1 ] + 74 ) ; r [ i ] := x - ( 65537 * ( x % 65537 ) ) end end ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do ed [ i , j ] := 0 end end ;
t := 0 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
if u != v then begin
t := t + 1 ; x := r [ t ] ; m5 := x - ( 5 * ( x % 5 ) ) ;
if m5 <= 1 then begin
m17 := x - ( 17 * ( x % 17 ) ) ; ed [ u , v ] := m17 + 1
end
end end end ;

Dijkstra ( 1 , lenA ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do dA [ i ] := dist [ i ] end ;
Dijkstra ( 1 , lenB ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do dB [ i ] := dist [ i ] end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do begin
fw [ i , j ] := inf ;
if i = j then fw [ i , j ] := 0 ;
if ed [ i , j ] > 0 then fw [ i , j ] := lenB ( i , j , ed [ i , j ] )
end end end ;

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do begin if 1 < 11 then for j := 1 , j + 1 while j < 11 do
if ( fw [ i , k ] < inf ) & ( fw [ k , j ] < inf ) & ( ( fw [ i , k ] + fw [ k , j ] ) < fw [ i , j ] ) then fw [ i , j ] := fw [ i , k ] + fw [ k , j ] end end end ;

cnt := 0 ;
begin if 1 < 11 then for s := 1 , s + 1 while s < 11 do begin
tot := 0 ;
begin if 1 < 11 then for tt := 1 , tt + 1 while tt < 11 do if fw [ s , tt ] < inf then begin
tot := tot + fw [ s , tt ] ; if s != tt then cnt := cnt + 1
end end ;
sB [ s ] := tot
end end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do pr ( dA [ i ] ) end ;
outstring ( 1 , "\n" ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do pr ( dB [ i ] ) end ;
outstring ( 1 , "\n" ) ;
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do pr ( sB [ i ] ) end ;
outstring ( 1 , "\n" ) ;
outinteger ( 1 , cnt ) ;
outstring ( 1 , "\n" )
end
