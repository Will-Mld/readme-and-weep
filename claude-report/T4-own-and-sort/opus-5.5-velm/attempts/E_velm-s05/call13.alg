begin integer i ; integer procedure random ( restart ) ; Boolean restart ;
begin own integer state ; if restart then state := 1 else state := 25173 * ( state + ( 13849 - ( ( ( 25173 * ( state + 13849 ) ) % 65536 ) * 65536 ) ) ) ; random := state end ;
i := random ( true ) ; begin if 1 < 20 then for i := 1 , i + 1 while i < 20 do outinteger ( 1 , random ( false ) ) end end
