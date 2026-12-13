begin
  integer array b[1:20];
  integer i, d;

  comment helper reducing an integer modulo 100 ;
  integer procedure rem100(v);
    value v;
    integer v;
    begin
      rem100 := v - 100 * entier(v / 100.0)
    end rem100;

  comment linear congruential generator, its state is an own variable of this function ;
  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer st;
      if restart then
        begin
          st := 1;
          random := 1
        end
      else
        begin
          st := 25173 * st + 13849;
          st := st - 65536 * entier(st / 65536.0);
          random := st
        end
    end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    begin
      less := x < y
    end less;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    begin
      modless := (rem100(x) < rem100(y)) | ((rem100(x) = rem100(y)) & (x > y))
    end modless;

  comment in place bubble sort, the order is the Boolean function before ;
  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
    begin
      integer t, p, q;
      for p := 1 step 1 until n - 1 do
        for q := 1 step 1 until n - p do
          if before(a[q + 1], a[q]) then
            begin
              t := a[q];
              a[q] := a[q + 1];
              a[q + 1] := t
            end
    end sort;

  d := random(true);

  for i := 1 step 1 until 20 do
    b[i] := random(false);

  sort(b, 20, less);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end;

  sort(b, 20, modless);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end
end
