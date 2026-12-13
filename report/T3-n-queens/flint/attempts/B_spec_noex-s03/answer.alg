begin
  integer N, cnt, r, c, i, n;
  Boolean bad;
  array col[1:10];
  procedure try_row;
    begin
      if r > N then cnt := cnt + 1;
      else begin c := 1; try_col; end;
    end;
  end;
  procedure try_col;
    begin
      if c <= N then begin
        i := 1;
        bad := false;
        check;
        if !bad then begin
          col[r] := c;
          r := r + 1;
          try_row;
          r := r - 1;
        end;
        c := c + 1;
        try_col;
      end;
    end;
  end;
  procedure check;
    begin
      if i >= r then bad := false;
      else begin
        if col[i] = c then bad := true;
        else begin
          if abs(r-i) = abs(c-col[i]) then bad := true;
          else begin
            i := i + 1;
            check;
          end;
        end;
      end;
    end;
  end;
  procedure doN;
    begin
      if n <= 10 then begin
        N := n;
        cnt := 0;
        r := 1;
        try_row;
        outinteger(1, n);
        outinteger(1, cnt);
        outstring(1, "\n");
        n := n + 1;
        doN;
      end;
    end;
  end;
  n := 1;
  doN;
end
