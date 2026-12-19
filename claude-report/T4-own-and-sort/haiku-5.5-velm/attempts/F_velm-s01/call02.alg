begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then begin state := 1 ; random := 1 end
else begin t := 25173 * ( state + 13849 ) ; state := t - ( ( t % 65536 ) * 65536 ) ; random := state end
end ;
integer k , r ;
r := random ( true ) ;
begin if 1 < 6 then for k := 1 , k + 1 while k < 6 do begin r := random ( false ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) end end
end
