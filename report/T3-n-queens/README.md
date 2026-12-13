# T3 N-queens: N-queens by backtracking

[Report](../../README.md)

**What it tests:** recursive procedures, Boolean arrays, arrays with computed bounds.

## Results

| Model | Verdict | Details |
|---|---|---|
| [gpt-oss 20B](gpt-oss/README.md) | **Rarely** | one answer 0/9 · repair 1/3 · compiler tool 1/4 |
| [flint-1.1](flint/README.md) | **Complete failure (only fake passes)** | one answer 0/9 · repair 0/3 · compiler tool 0/4 · 11 hard-coded |
| [qwen4 35B-A3B](qwen4/README.md) | **Super** | one answer 4/9 · repair 3/3 · compiler tool 19/20 |
| [qwen4 in Tarn](qwen4-tarn/README.md) | **With caveat: about 1 in 2 with a compiler** | one answer 0/3 · compiler tool 2/4 |

## The task, exactly as the models got it

```text
For every board size n from 1 to 10, count the number of ways to place n queens on an n x n chessboard so that no two queens attack each other (no two in the same row, column or diagonal). Use a recursive backtracking procedure.

For each n print n and the count on one line, in increasing order of n (for example, for n = 4 the line contains 4 and 2). Print only the numbers, no other text.
```

## Expected output

```
1 1 2 0 3 0 4 2 5 10 6 4 7 40 8 92 9 352 10 724
```

Numbers are compared in order, real numbers to a relative 1e-6; text between them is ignored.

## Reference solution

Written with full knowledge of ALGOL 60 and checked on MARST ([reference.alg](reference.alg)). The models never saw it.

```algol
begin
   comment T3 reference: n-queens by backtracking, arrays with computed bounds;
   integer n;
   for n := 1 step 1 until 10 do
   begin
      integer count, i;
      Boolean array col[1:n], up[2:2 * n], down[1 - n:n - 1];

      procedure place(r);
         value r; integer r;
      begin
         integer c;
         if r > n then count := count + 1
         else
            for c := 1 step 1 until n do
               if !col[c] & !up[r + c] & !down[r - c] then
               begin
                  col[c] := up[r + c] := down[r - c] := true;
                  place(r + 1);
                  col[c] := up[r + c] := down[r - c] := false
               end
      end place;

      for i := 1 step 1 until n do col[i] := false;
      for i := 2 step 1 until 2 * n do up[i] := false;
      for i := 1 - n step 1 until n - 1 do down[i] := false;
      count := 0;
      place(1);
      outinteger(1, n); outinteger(1, count); outstring(1, "\n")
   end
end
```
