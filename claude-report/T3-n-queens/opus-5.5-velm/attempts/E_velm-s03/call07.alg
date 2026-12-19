begin
real array a [ 1 : 2 ] ;
procedure p ( k ) ; value k ; label k ; real k ;
begin a [ k ] := k ; outinteger ( 1 , a [ k ] ) end ;
p ( 2 )
end
