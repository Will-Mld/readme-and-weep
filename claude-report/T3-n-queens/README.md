# T3 N-queens: N-queens by backtracking

[Report](../README.md) · [The same task with the local models](../../report/T3-n-queens/README.md)

**What it tests:** recursive procedures, Boolean arrays, arrays with computed bounds.

## Results

| Model and language | Result | Correct per condition |
|---|---|---|
| [Opus 5.5](opus-5.5/README.md) | **All correct** | A 3/3 · B 3/3 · C 3/3 · D 3/3 · E 10/10 · F 10/10 |
| [Opus 5.5 in Tarn](opus-5.5-tarn/README.md) | **All correct** | C-Tarn 3/3 · F-Tarn 4/4 |
| [Opus 5.5 in Velm](opus-5.5-velm/README.md) | **With the report: all correct** | A-Velm 1/5 · C-Velm 5/5 · E-Velm 5/5 · F-Velm 5/5 |
| [Sonnet 5.5](sonnet-5.5/README.md) | **All correct** | A 3/3 · C 3/3 |
| [Sonnet 5.5 in Tarn](sonnet-5.5-tarn/README.md) | **All correct** | C-Tarn 3/3 |
| [Sonnet 5.5 in Velm](sonnet-5.5-velm/README.md) | **With the report: all correct** | C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3 |
| [Haiku 5.5](haiku-5.5/README.md) | **Mixed** | A 1/3 · C 3/3 |
| [Haiku 5.5 in Tarn](haiku-5.5-tarn/README.md) | **All correct** | C-Tarn 3/3 |
| [Haiku 5.5 in Velm](haiku-5.5-velm/README.md) | **With the report: mixed** | C-Velm 1/3 · E-Velm 0/3 · F-Velm 3/3 |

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

## Reference solutions

The models never saw them. Both were checked with the same compiler.

ALGOL 60 ([reference.alg](reference.alg)):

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

Velm ([reference.velm](reference.velm)):

```velm
soru
   lyn T3 reference: n-queens by backtracking, arrays with computed bounds;
   tek n;
   rax n := 1 jeb 1 gom 11 pul
   soru
      tek count, i;
      cay hup col[1:n + 1], up[2:1 + 2 * n], down[1 - n:n];

      dov place(r);
         tek r;
      soru
         tek c;
         kiv r > n dau count := count + 1
         mez
            rax c := 1 jeb 1 gom n + 1 pul
               kiv !col[c] & !up[r + c] & !down[r - c] dau
               soru
                  col[c] := up[r + c] := down[r - c] := lej;
                  place(r + 1);
                  col[c] := up[r + c] := down[r - c] := pyx
               nelo
      nelo place;

      rax i := 1 jeb 1 gom n + 1 pul col[i] := pyx;
      rax i := 2 jeb 1 gom 1 + 2 * n pul up[i] := pyx;
      rax i := 1 - n jeb 1 gom n pul down[i] := pyx;
      count := 0;
      place(1);
      skn(1, n); skn(1, count); sks(1, "\n")
   nelo
nelo
```
