begin
integer procedure rnd(restart); Boolean restart;
  begin own integer state;
    if restart then begin state:=1; rnd:=1 end else begin state:=(25173*state+13849)%65536; rnd:=state end
  end
end rnd;
integer junk;
junk:=rnd(true);
outinteger(1,junk)
end
