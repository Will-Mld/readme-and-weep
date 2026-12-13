begin
  /* constant procedures for the top‑level arguments */
  procedure p2;
    integer p2;
    begin
      p2 := 2
    end p2;

  procedure pneg3;
    integer pneg3;
    begin
      pneg3 := -3
    end pneg3;

  procedure p1;
    integer p1;
    begin
      p1 := 1
    end p1;

  procedure pneg1;
    integer pneg1;
    begin
      pneg1 := -1
    end pneg1;

  procedure p4;
    integer p4;
    begin
      p4 := 4
    end p4;

  /* the recursive procedure A */
  procedure A(k, x1, x2, x3, x4, x5);
    integer k;
    procedure x1;
    procedure x2;
    procedure x3;
    procedure x4;
    procedure x5;
    procedure B;
      integer B;
    begin
      k := k - 1;
      B := A(k, B, x1, x2, x3, x4);
      A := B
    end B;
    if k <= 0 then
      A := x4 + x5
    else
      A := B
    end
  end A;

  integer k, res;
  for k := 0 step 1 until 10 do
    begin
      res := A(k, p2, pneg3, p1, pneg1, p4);
      outinteger(1, res);
      outstring(1, "\n")
    end
end.
