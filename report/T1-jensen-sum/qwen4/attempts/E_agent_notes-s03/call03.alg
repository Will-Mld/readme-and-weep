begin
  real procedure apply(f, x); real procedure f; real x; apply := f(x);
  real procedure sq(x); real x; sq := x * x;
  outreal(1, apply(sq, 3.0)); outstring(1, "\n")
end.
