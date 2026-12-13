begin
  procedure sum (integer lower, integer upper; procedure term);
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

  real index;
  realterm;
end
