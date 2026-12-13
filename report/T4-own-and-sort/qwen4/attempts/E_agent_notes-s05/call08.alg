begin
  begin
    integer a, b;
    a := 70000;
    b := a / 65536;
    outinteger(1, b); outstring(1, "\n");
    b := 130000 / 65536;
    outinteger(1, b); outstring(1, "\n");
    a := 39022 - 65536 * (a / 65536);
    outinteger(1, a); outstring(1, "\n")
  end
end
