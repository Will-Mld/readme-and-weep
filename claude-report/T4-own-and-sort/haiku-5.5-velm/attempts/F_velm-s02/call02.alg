begin
integer i , ignore ;
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then state := 1 else begin t := 25173 * ( state + 13849 ) ; state := t - ( 65536 * ( t % 65536 ) ) end ;
random := state
end ;
ignore := random ( true ) ;
outinteger ( 1 , ignore ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do begin ignore := random ( false ) ; outinteger ( 1 , ignore ) ; outstring ( 1 , "\n" ) end end
end
