begin
  procedure random; value random;
    integer random;
    Boolean restart;
    integer state;
  begin
    if restart then state := 1 else state := (25173 * state + 13849) mod 65536;
    random := state;
  end
  ;
end.
