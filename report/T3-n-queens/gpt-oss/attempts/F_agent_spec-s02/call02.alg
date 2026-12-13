1 begin
2    integer n, total, i;
3    integer col[1:10];
4    integer diag1[1:19];
5    integer diag2[1:20];

6    procedure NQueens(n, total);
7       integer n; integer total;
8    begin
9       integer i;
10       for i := 1 step 1 until 10 do col[i] := 0;
11       for i := 1 step 1 until 19 do diag1[i] := 0;
12       for i := 1 step 1 until 20 do diag2[i] := 0;

13       procedure backtrack(r);
14          integer r;
15       begin
16          if r > n then
17             total := total + 1
18          else
19             begin
20                integer c;
21                for c := 1 step 1 until n do
22                   if col[c] = 0 & diag1[r - c + n] = 0 & diag2[r + c] = 0 then
23                      begin
24                         col[c] := 1;
25                         diag1[r - c + n] := 1;
26                         diag2[r + c] := 1;
27                         backtrack(r + 1);
28                         col[c] := 0;
29                         diag1[r - c + n] := 0;
30                         diag2[r + c] := 0;
31                      end
32             end
33       end;

34       backtrack(1);
35    end;

36    for n := 1 step 1 until 10 do
37       begin
38          total := 0;
39          NQueens(n, total);
40          outinteger(1, n);
41          outinteger(1, total);
42          outchar(1, "\n", 1);
43       end

44    end
