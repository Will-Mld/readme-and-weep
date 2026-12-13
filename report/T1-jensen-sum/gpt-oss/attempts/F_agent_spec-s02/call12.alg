begin
  procedure sum (lower, upper; term);
    integer lower, upper; procedure term;
    begin
      integer i;
      real s;
      s := 0.0;
      for i := lower step 1 until upper do
        index := i;
        s := s + term;
      end;
      sum := s;
    end;

  integer index;

  realprocedure dummy;
    dummy := 0.0;
  end;

  real result;
  result := sum(1, 10, dummy);
  outreal(1, result);
  outstring(1, "\n");
end
