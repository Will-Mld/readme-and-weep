begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then begin state := 1 ; random := 1 end
else begin t := 25173 * ( state + 13849 ) ; state := t - ( 65536 * ( t % 65536 ) ) ; random := state end
end ;
integer r ;
r := random ( true ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := random ( false ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := random ( false ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := random ( false ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" )
end
