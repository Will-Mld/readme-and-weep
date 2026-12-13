begin
  integer procedure const2;
    begin
      const2 := 2
    end const2;
  integer procedure constM3;
    begin
      constM3 := -3
    end constM3;
  integer procedure const1;
    begin
      const1 := 1
    end const1;
  integer procedure constM1;
    begin
      constM1 := -1
    end constM1;
  integer procedure const4;
    begin
      const4 := 4
    end const4;

  integer procedure A(k, x1, x2, x3, x4, x5);
    integer k;
    integer procedure x1;
    integer procedure x2;
    integer procedure x3;
    integer procedure x4;
    integer procedure x5;
    integer procedure B;
    begin
      integer procedure B;
        begin
          k := k - 1;
          B := A(k, B, x1, x2, x3, x4);
        end B;
      if k <= 0 then
        A := x4 + x5
      else
        A := B
    end A;

  begin
    integer i;
    for i := 0 step 1 until 10 do
      begin
        outinteger(1, A(i, const2, constM3, const1, constM1, const4));
        outstring(1, "\n")
      end
  end
end
