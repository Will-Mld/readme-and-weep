begin
  integer k, result;

  procedure const2;
  begin
    const2 := 2;
  end;

  procedure constm3;
  begin
    constm3 := -3;
  end;

  procedure const1;
  begin
    const1 := 1;
  end;

  procedure constm1;
  begin
    constm1 := -1;
  end;

  procedure const4;
  begin
    const4 := 4;
  end;

  procedure A(k, x1, x2, x3, x4, x5);
    value k;
    integer k;
    procedure x1, x2, x3, x4, x5;
    begin
      if k <= 0 then
        A := x4 + x5
      else
        begin
          procedure B;
          begin
            k := k - 1;
            B := A(k, B, x1, x2, x3, x4);
            A := B
          end;
          B
        end
    end;

  for k := 0 step 1 until 10 do
    begin
      result := A(k, const2, constm3, const1, constm1, const4);
      outinteger(1, result);
      outstring(1, "\n")
    end

end.
