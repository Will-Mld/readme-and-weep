begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k;
    integer k;
    integer procedure x1, x2, x3, x4, x5;
  begin
    integer res;
    integer procedure B;
    begin
      integer t;
      k := k - 1;
      t := A(k, B, x1, x2, x3, x4);
      res := t;
      B := t
    end B;
    integer u, v;
    if k <= 0 then begin u := x4; v := x5; res := u + v end
    else u := B;
    A := res
  end A;
  integer procedure c2; c2 := 2;
  integer procedure m3; m3 := -3;
  integer procedure c1; c1 := 1;
  integer procedure m1; m1 := -1;
  integer procedure c4; c4 := 4;
  integer i;
  for i := 0 step 1 until 10 do
  begin
    outinteger(1, A(i, c2, m3, c1, m1, c4));
    outstring(1, "\n")
  end
end
