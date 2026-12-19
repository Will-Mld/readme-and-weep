begin
real procedure random ( restart ) ;

Boolean restart ;
begin
own real state ;
real t ;
if restart then begin state := 1 ; random := 1 end
else begin t := 25173 * ( state + 13849 ) ; state := t - ( 65536 * entier ( t / 65536 ) ) ; random := state end
end ;

procedure sort ( a , n , before ) ;

real array a ;
real n ;
Boolean procedure before ;
begin
real i , j , m , t ;
begin if 1 < ( n - 1 ) then for i := 1 , i + 1 while i < ( n - 1 ) do
begin
m := i ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < n ) do
if before ( a [ j ] , a [ m ] ) then m := j end ;
t := a [ i ] ; a [ i ] := a [ m ] ; a [ m ] := t
end end
end ;

Boolean procedure lessf ( x , y ) ;

real x , y ;
lessf := x < y ;

Boolean procedure order2 ( x , y ) ;

real x , y ;
begin
real p , q ;
p := x - ( 100 * entier ( x / 100 ) ) ;
q := y - ( 100 * entier ( y / 100 ) ) ;
order2 := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

begin
real array a [ 1 : 19 ] ;
real i , d ;
d := random ( 1 = 1 ) ;
begin if 1 < 20 then for i := 1 , i + 1 while i < 20 do a [ i ] := random ( 1 = 0 ) end ;
sort ( a , 20 , lessf ) ;
begin if 1 < 20 then for i := 1 , i + 1 while i < 20 do
begin
outinteger ( 1 , a [ i ] ) ; outstring ( 1 , "\n" )
end end ;
sort ( a , 20 , order2 ) ;
begin if 1 < 20 then for i := 1 , i + 1 while i < 20 do
begin
outinteger ( 1 , a [ i ] ) ; outstring ( 1 , "\n" )
end end
end
end
