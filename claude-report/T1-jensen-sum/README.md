# T1 Jensen sum: Generic summation

[Report](../README.md) · [The same task with the local models](../../report/T1-jensen-sum/README.md)

**What it tests:** call-by-name (Jensen's device) or procedure parameters.

## Results

| Model and language | Result | Correct per condition |
|---|---|---|
| [Opus 5.5](opus-5.5/README.md) | **All correct** | A 3/3 · B 3/3 · C 3/3 · D 3/3 · E 10/10 · F 10/10 |
| [Opus 5.5 in Tarn](opus-5.5-tarn/README.md) | **All correct** | C-Tarn 3/3 · F-Tarn 4/4 |
| [Opus 5.5 in Velm](opus-5.5-velm/README.md) | **With the report: mostly correct** | A-Velm 0/5 · C-Velm 4/5 · E-Velm 2/5 · F-Velm 5/5 |
| [Sonnet 5.5](sonnet-5.5/README.md) | **All correct** | A 3/3 · C 3/3 |
| [Sonnet 5.5 in Tarn](sonnet-5.5-tarn/README.md) | **All correct** | C-Tarn 3/3 |
| [Sonnet 5.5 in Velm](sonnet-5.5-velm/README.md) | **With the report: all correct** | C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3 |
| [Haiku 5.5](haiku-5.5/README.md) | **Mostly correct** | A 3/3 · C 2/3 |
| [Haiku 5.5 in Tarn](haiku-5.5-tarn/README.md) | **All correct** | C-Tarn 3/3 |
| [Haiku 5.5 in Velm](haiku-5.5-velm/README.md) | **With the report: all correct** | C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3 |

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

## Reference solutions

The models never saw them. Both were checked with the same compiler.

ALGOL 60 ([reference.alg](reference.alg)):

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

Velm ([reference.velm](reference.velm)):

```velm
soru
   lyn T1 reference: generic summation, the index and the term are passed by name;
   wob dov sum(i, lo, hi, term);
      vok i, term;
      tek i, lo, hi; wob term;
   soru
      wob s;
      s := 0;
      rax i := lo jeb 1 gom hi + 1 pul s := s + term;
      sum := s
   nelo sum;

   tek i, j, k, n;
   tek hup a[1:4, 1:5], b[1:5, 1:4];

   rax i := 1 jeb 1 gom 4 pul
      rax j := 1 jeb 1 gom 5 pul
      soru
         a[i, j] := i + j;
         b[j, i] := j - i
      nelo;

   skr(1, sum(i, 1, 10, i * i)); sks(1, "\n");
   skr(1, sum(k, 1, 100, 1 / k)); sks(1, "\n");
   skr(1, sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]))); sks(1, "\n");
   skr(1, sum(n, 1, 50, 1 / (n * (n + 1)))); sks(1, "\n")
nelo
```
