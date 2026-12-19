begin
integer x , n , j ; integer array a [ 0 : 4 ] ;
integer procedure mod ( x , m ) ; value x , m ; integer x , m ;
begin
integer r , q ;
q := m ; r := x ;
r := r - ( ( r % q ) * q ) ;
if r < 0 then r := r + q ;
mod := r
end ;
outinteger ( 1 , mod ( - 7 , 3 ) ) ; outinteger ( 1 , mod ( 7 , 3 ) ) ; outinteger ( 1 , mod ( - 6 , 3 ) ) ;
outinteger ( 1 , mod ( 100 , 10007 ) ) ; outinteger ( 1 , ( - 8 ) % 3 ) ; outinteger ( 1 , 8 % 3 ) ; outinteger ( 1 , 11 % 4 ) ;
begin if 0 < 5 then for x := 0 , x + 1 while x < 5 do a [ x ] := 10 * x end ;
begin if 0 < 5 then for x := 0 , x + 1 while x < 5 do outinteger ( 1 , a [ x ] ) end ;
x := 3 ; n := - x ; outinteger ( 1 , n ) ; outinteger ( 1 , iabs ( n ) ) ; outinteger ( 1 , sign ( n ) * sign ( x ) ) ;
if 3 < 3 then outstring ( 1 , "BAD" ) ; if 2 < 3 then outstring ( 1 , "ok" ) ; if 3 < 2 then outstring ( 1 , "BAD" ) ;
if 3 = 3 then outstring ( 1 , "ok" ) ; if ( - 6 ) < 0 then outstring ( 1 , "ok" )
end
