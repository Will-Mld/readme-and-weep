begin
integer i , dummy ;
integer array v [ 1 : 19 ] ;

integer procedure random ( restart ) ;

Boolean restart ;
begin
own integer state ;
integer t ;
if restart then
state := 1
else
begin
t := 25173 * ( state + 13849 ) ;
state := t - ( ( t % 65536 ) * 65536 )
end ;
random := state
end ;

procedure sort ( a , n , before ) ;

integer array a ;
integer n ;
Boolean procedure before ;
begin
integer k , j , key ;
begin if 2 < n then for k := 2 , k + 1 while k < n do
begin
key := a [ k ] ;
j := k - 1 ;
loop :
if j >= 1 then
begin
if before ( key , a [ j ] ) then
begin
a [ j + 1 ] := a [ j ] ;
j := j - 1 ;
goto loop
end
end ;
a [ j + 1 ] := key
end end
end ;

Boolean procedure less ( x , y ) ;

integer x , y ;
less := x < y ;

Boolean procedure bymod ( x , y ) ;

integer x , y ;
begin
integer p , q ;
p := x - ( ( x % 100 ) * 100 ) ;
q := y - ( ( y % 100 ) * 100 ) ;
bymod := p < q | ( p = q & x > y )
end ;

procedure print ;
begin
integer k ;
begin if 1 < 20 then for k := 1 , k + 1 while k < 20 do
begin
outinteger ( 1 , v [ k ] ) ;
outstring ( 1 , "\n" )
end end
end ;

dummy := random ( true ) ;
begin if 1 < 20 then for i := 1 , i + 1 while i < 20 do
v [ i ] := random ( false ) end ;
sort ( v , 20 , less ) ;
print ;
sort ( v , 20 , bymod ) ;
print
end
