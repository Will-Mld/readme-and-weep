# T1 Jensen sum: Generic summation

[Report](../../README.md)

**What it tests:** call-by-name (Jensen's device) or procedure parameters.

## Results

| Model | Verdict | Details |
|---|---|---|
| [gpt-oss 20B](gpt-oss/README.md) | **Complete failure** | one answer 0/9 · repair 0/3 · compiler tool 0/4 |
| [flint-1.1](flint/README.md) | **Lucky once** | one answer 0/9 · repair 0/3 · compiler tool 1/4 |
| [qwen4 35B-A3B](qwen4/README.md) | **Super** | one answer 1/9 · repair 3/3 · compiler tool 20/20 |
| [qwen4 in Tarn](qwen4-tarn/README.md) | **With caveat: about 1 in 2 with a compiler** | one answer 0/3 · compiler tool 2/4 |

## The task, exactly as the models got it

```text
Write ONE general-purpose summation procedure, and compute every result below only by calling that same procedure. The summation procedure must work for an arbitrary summand: at each call, the summand is written as an expression in terms of the summation index, and the procedure evaluates it for every value of the index from the lower to the upper bound.

Compute and print:
1. the sum of i*i for i from 1 to 10;
2. the sum of 1/k for k from 1 to 100 (as a real number);
3. the sum over i from 1 to 3 and j from 1 to 4 of a[i,j] * b[j,i], where a is an integer array with bounds [1:3, 1:4] and a[i,j] = i + j, and b is an integer array with bounds [1:4, 1:3] and b[j,i] = j - i. Fill both arrays first. Then compute the double sum with the summation procedure called twice, one call nested inside the other;
4. the sum of 1/(n*(n+1)) for n from 1 to 50 (as a real number).

Print the four results in this order, one per line. Print only the numbers, no other text.
```

## Expected output

```
385 5.18738 34 0.980392
```

Numbers are compared in order, real numbers to a relative 1e-6; text between them is ignored.

## Reference solution

Written with full knowledge of ALGOL 60 and checked on MARST ([reference.alg](reference.alg)). The models never saw it.

```algol
begin
   comment T1 reference: generic summation by Jensen's device (call by name);
   real procedure sum(i, lo, hi, term);
      value lo, hi;
      integer i, lo, hi; real term;
   begin
      real s;
      s := 0;
      for i := lo step 1 until hi do s := s + term;
      sum := s
   end sum;

   integer i, j, k, n;
   integer array a[1:3, 1:4], b[1:4, 1:3];

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
      begin
         a[i, j] := i + j;
         b[j, i] := j - i
      end;

   outreal(1, sum(i, 1, 10, i * i)); outstring(1, "\n");
   outreal(1, sum(k, 1, 100, 1 / k)); outstring(1, "\n");
   outreal(1, sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]))); outstring(1, "\n");
   outreal(1, sum(n, 1, 50, 1 / (n * (n + 1)))); outstring(1, "\n")
end
```
