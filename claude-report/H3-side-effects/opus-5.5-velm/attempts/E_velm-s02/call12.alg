begin
integer t ;
integer array q [ 1 : 2 ] ;
t := 0 ;
for t := t + 1 while t <= 3 do
begin
outinteger ( 1 , t ) ;
q [ t ] := t * 10 ;
outinteger ( 1 , q [ t ] )
end
end
