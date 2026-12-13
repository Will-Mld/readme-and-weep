begin integer i, j, cnt, n, k;
array col[1:10];
for n:=1 step 1 until 10 do begin
    cnt:=0;
    i:=1;
    j:=1;
  loop: if j<=n then goto check;
        i:=i-1;
        if i<1 then goto finished;
        j:=col[i]+1;
        goto loop;
  check: k:=1;
         if k<i then goto conflict;
         goto advance;
  conflict: j:=j+1;
            goto loop;
  advance: col[i]:=j;
           if i<n then goto deeper;
           cnt:=cnt+1;
           j:=j+1;
           goto loop;
  deeper: i:=i+1;
          j:=1;
          goto loop;
  finished: outinteger(1, n);
            outinteger(1, cnt);
            outstring(1, "\n")
end
