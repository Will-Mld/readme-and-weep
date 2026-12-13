begin
  var result1, result2, result3, result4 : real;
  var i, j : integer;
  var current_i : integer;
  array a[1:3, 1:4] of integer;
  array b[1:4, 1:3] of integer;

  procedure sum(lower, upper, summand) value;
    value : real;
    lower, upper : integer;
    summand : procedure of integer returning real;
    var k : integer;
  begin
    sum := 0.0;
    for k := lower to upper do
      sum := sum + summand(k)
    end
  end

  procedure summand1(i) value;
    value : real;
    i : integer;
  begin
    summand1 := real(i * i)
  end

  procedure summand2(k) value;
    value : real;
    k : integer;
  begin
    summand2 := 1.0 / real(k)
  end

  procedure inner_sum(j) value;
    value : real;
    j : integer;
  begin
    inner_sum := real(a[current_i, j] * b[j, current_i])
  end

  procedure outer_sum(i) value;
    value : real;
    i : integer;
  begin
    current_i := i;
    outer_sum := sum(1, 4, inner_sum)
  end

  procedure summand4(n) value;
    value : real;
    n : integer;
  begin
    summand4 := 1.0 / (real(n) * (real(n) + 1.0))
  end

  for i := 1 to 3 do
    for j := 1 to 4 do
      a[i, j] := i + j
    end
  for j := 1 to 4 do
    for i := 1 to 3 do
      b[j, i] := j - i
    end

  result1 := sum(1, 10, summand1);
  result2 := sum(1, 100, summand2);
  result3 := sum(1, 3, outer_sum);
  result4 := sum(1, 50, summand4);

  outreal(1, result1);
  outstring(1, "\n");
  outreal(1, result2);
  outstring(1, "\n");
  outreal(1, result3);
  outstring(1, "\n");
  outreal(1, result4);
  outstring(1, "\n");
  stop
end
