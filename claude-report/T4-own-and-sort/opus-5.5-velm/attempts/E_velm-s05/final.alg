begin
integer array a [ 1 : 19 ] ;
integer i ;

integer procedure random ( restart ) ;
Boolean restart ;
begin
own integer state ;
integer t ;
if restart then state := 1
else begin
t := ( 25173 * state ) + 13849 ;
state := t - ( ( t % 65536 ) * 65536 )
end ;
random := state
end ;

integer procedure mod ( x , m ) ;
integer x , m ;
mod := x - ( ( x % m ) * m ) ;

Boolean procedure less ( x , y ) ;
integer x , y ;
less := x < y ;

Boolean procedure lastdigits ( x , y ) ;
integer x , y ;
lastdigits := ( mod ( x , 100 ) < mod ( y , 100 ) )
| ( ( mod ( x , 100 ) = mod ( y , 100 ) ) & ( x > y ) ) ;

procedure sort ( a , n , before ) ;
integer n ; integer array a ; Boolean procedure before ;
begin
integer i , j , key ;
Boolean moving ;
begin if 2 < ( n + 1 ) then for i := 2 , i + 1 while i < ( n + 1 ) do
begin
key := a [ i ] ;
j := i - 1 ;
moving := true ;
for j := j while moving do
begin
if j < 1 then moving := false
else if before ( key , a [ j ] ) then
begin
a [ j + 1 ] := a [ j ] ;
j := j - 1
end
else moving := false
end ;
a [ j + 1 ] := key
end end
end ;

procedure print ;
begin
integer k ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do
begin
outinteger ( 1 , a [ k ] ) ;
outstring ( 1 , "\n" )
end end
end ;

i := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do a [ i ] := random ( false ) end ;
sort ( a , 20 , less ) ;
print ;
sort ( a , 20 , lastdigits ) ;
print
end
