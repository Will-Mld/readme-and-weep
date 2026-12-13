begin
  integer procedure counter;
    begin
      own integer c;
      c := c + 1;
      counter := c
    end counter;
  begin
    integer i;
    for i := 1 step 1 until 5 do
      begin outinteger(1, counter); outstring(1, "\n") end
  end
end
