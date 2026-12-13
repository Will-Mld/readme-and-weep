begin
  integer procedure B(z);
    integer z;
    B: begin
         outinteger(1, z);
         B := z + 1
       end;
  begin
    outinteger(1, B(5));
    outstring(1, "\n")
  end
end.
