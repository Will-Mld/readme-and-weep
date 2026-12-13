begin
  integer i, s;
  s := 1;
  for i := 1 step 1 until 5 do begin s := (25173 * s + 13849) % 65536; outinteger(1, s) end
end
