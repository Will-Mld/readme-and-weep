begin
integer r ;
procedure p ( n ) ; integer n ;
begin integer k ; k := n ;
if n > 0 then begin p ( n - 1 ) ; outinteger ( 1 , k ) ; n := 0 end
end ;
r := 4 ; p ( r ) ; outinteger ( 1 , r )
end
