begin
real r ;
real procedure f ( n ) ; real n ;
f := if n < 2 then 1 else n * f ( n - 1 ) ;
procedure p ( n ) ; real n ;
begin real k ; k := n ;
if n > 0 then begin p ( n - 1 ) ; outinteger ( 1 , k ) ; n := 0 end
end ;
r := 4 ; p ( r ) ; outinteger ( 1 , r ) ; outinteger ( 1 , f ( 5 ) )
end
