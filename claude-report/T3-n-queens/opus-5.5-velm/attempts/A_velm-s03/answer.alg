begin
real n , full , count ;

procedure place ( c , l , r , p ) ; value c , l , r , p ;
real c , l , r , p ;
begin
real cc , ll , rr , pp ;
cc := c ;
ll := l ;
rr := r ;
pp := p ;
if cc = ( full - 1 ) then count := count + 1 ;
if cc < ( full - 1 ) & pp < full then
begin
if ( entier ( cc / pp ) - ( 2 * entier ( cc / ( 2 * pp ) ) ) ) = 0
& ( entier ( ll / pp ) - ( 2 * entier ( ll / ( 2 * pp ) ) ) ) = 0
& ( entier ( rr / pp ) - ( 2 * entier ( rr / ( 2 * pp ) ) ) ) = 0 then
place ( cc + pp , ( ll + pp ) * 2 , entier ( ( rr + pp ) / 2 ) , 1 ) ;
place ( cc , ll , rr , pp * 2 )
end
end ;

procedure board ;
begin
n := n + 1 ;
full := full * 2 ;
count := 0 ;
place ( 0 , 0 , 0 , 1 ) ;
outinteger ( 1 , entier ( n ) ) ;
outinteger ( 1 , entier ( count ) ) ;
outstring ( 1 , "\n" ) ;
if n < 10 then board
end ;

n := 0 ;
full := 1 ;
board
end
