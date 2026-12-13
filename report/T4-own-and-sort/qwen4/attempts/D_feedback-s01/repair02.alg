begin
   integer procedure random(restart); Boolean restart;
      begin own integer state;
         if restart then state := 1
         else
            begin
               state := 25173 * state + 13849;
               state := state - 65536 * entier(state / 65536)
            end;
         random := state
      end
