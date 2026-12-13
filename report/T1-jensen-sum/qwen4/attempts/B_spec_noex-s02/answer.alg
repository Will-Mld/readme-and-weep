begin
  integer i, j, p, q, r1, r3;
  real h2, h4;
  integer array a[1:3,1:4], b[1:4,1:3];

  real procedure sum(ix, lo, hi, f);
    integer ix, lo, hi;
    real f;
    begin
      real acc;
      acc := 0;
      for ix := lo step 1 until hi do
        acc := acc + f;
      sum := acc
    end;

  for p := 1 step 1 until 3 do
    for q := 1 step 1 until 4 do
      begin
        a[p,q] := p + q;
        b[q,p] := q - p
      end
