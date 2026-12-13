procedure A(k, x1, x2, x3, x4, x5);
  integer k;
  procedure x1; procedure x2; procedure x3; procedure x4; procedure x5;
  procedure B;
    begin
      k := k - 1;
      A := A(k, B, x1, x2, x3, x4)
    end;
  begin
    if k <= 0 then
      A := x4 + x5
    else
      B
  end

begin
  integer k;
  procedure const2; const2 := 2;
  procedure const_neg3; const_neg3 := -3;
  procedure const1; const1 := 1;
  procedure const_neg1; const_neg1 := -1;
  procedure const4; const4 := 4;

  for k := 0 step 1 until 10 do
    begin
      integer result;
      result := A(k, const2, const_neg3, const1, const_neg1, const4);
      outinteger(1, result);
      outstring(1, "\n")
    end
end
