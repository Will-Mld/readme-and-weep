begin
  integer temp, mod;
  temp := 10;
  mod := temp - 3 * (temp % 3);
  outinteger(1, mod);
  temp := 17;
  mod := temp - 5 * (temp % 5);
  outinteger(1, mod);
end
