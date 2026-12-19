# T4 own + sort: Generator with private state, sorting with a comparison parameter

[Report](../README.md) · [The same task with the local models](../../report/T4-own-and-sort/README.md)

**What it tests:** own variables, procedure parameters, integer division (no mod operator).

## Results

| Model and language | Result | Correct per condition |
|---|---|---|
| [Opus 5.5](opus-5.5/README.md) | **All correct** | A 3/3 · B 3/3 · C 3/3 · D 3/3 · E 10/10 · F 10/10 |
| [Opus 5.5 in Tarn](opus-5.5-tarn/README.md) | **All correct** | C-Tarn 3/3 · F-Tarn 4/4 |
| [Opus 5.5 in Velm](opus-5.5-velm/README.md) | **With the report: all correct** | A-Velm 0/5 · C-Velm 5/5 · E-Velm 4/5 · F-Velm 5/5 |
| [Sonnet 5.5](sonnet-5.5/README.md) | **All correct** | A 3/3 · C 3/3 |
| [Sonnet 5.5 in Tarn](sonnet-5.5-tarn/README.md) | **All correct** | C-Tarn 3/3 |
| [Sonnet 5.5 in Velm](sonnet-5.5-velm/README.md) | **With the report: mostly correct** | C-Velm 2/3 · E-Velm 0/3 · F-Velm 3/3 |
| [Haiku 5.5](haiku-5.5/README.md) | **Mixed** | A 1/3 · C 2/3 |
| [Haiku 5.5 in Tarn](haiku-5.5-tarn/README.md) | **All correct** | C-Tarn 3/3 |
| [Haiku 5.5 in Velm](haiku-5.5-velm/README.md) | **With the report: mixed** | C-Velm 0/3 · E-Velm 0/3 † · F-Velm 3/3 |

## The task, exactly as the models got it

```text
1. Write an integer function random with one Boolean parameter restart. It keeps an integer state that must survive between calls; that state must be declared inside the function itself, not as a variable of the main program or of any enclosing block. If restart is true, random sets the state to 1 and returns 1. Otherwise it replaces the state by (25173 * state + 13849) mod 65536 and returns the new state.

2. Write a sorting procedure that sorts the elements a[1], ..., a[n] of an integer array in place. The order is given to the sorting procedure as a parameter: a Boolean function before(x, y) that is true when x must come before y.

3. Main program: call random(true) once, then fill an integer array of 20 elements with the next 20 values returned by random(false). Sort the array with the comparison "x is less than y" and print the 20 values. Then sort the same array again with the comparison "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y" and print the 20 values again.

Print the 40 numbers in this order, one per line. Print only the numbers, no other text.
```

## Expected output

```
3882 8573 14513 16421 19417 20196 20919 21259 26076 30502 32824 35284 36303 39022 44130 45005 51934 61087 63139 65216 30502 36303 45005 14513 65216 19417 20919 16421 39022 32824 44130 51934 63139 21259 8573 26076 3882 35284 61087 20196
```

Numbers are compared in order, real numbers to a relative 1e-6; text between them is ignored.

## Reference solutions

The models never saw them. Both were checked with the same compiler.

ALGOL 60 ([reference.alg](reference.alg)):

```algol
begin
   comment T4 reference: own state, comparison passed as a procedure, mod via integer division;
   integer procedure random(restart);
      value restart; Boolean restart;
   begin
      own integer state;
      if restart then state := 1
      else
      begin
         integer t;
         t := 25173 * state + 13849;
         state := t - (t % 65536) * 65536
      end;
      random := state
   end random;

   procedure sort(a, n, before);
      value n;
      integer array a; integer n; Boolean procedure before;
   begin
      integer i, j, x;
      for i := 2 step 1 until n do
      begin
         x := a[i]; j := i - 1;
      shift:
         if j >= 1 then
         begin
            if before(x, a[j]) then
            begin
               a[j + 1] := a[j]; j := j - 1; go to shift
            end
         end;
         a[j + 1] := x
      end
   end sort;

   Boolean procedure less(x, y);
      value x, y; integer x, y;
      less := x < y;

   Boolean procedure bymod(x, y);
      value x, y; integer x, y;
   begin
      integer mx, my;
      mx := x - (x % 100) * 100;
      my := y - (y % 100) * 100;
      bymod := mx < my | (mx = my & x > y)
   end bymod;

   integer array v[1:20];
   integer i, r;

   r := random(true);
   for i := 1 step 1 until 20 do v[i] := random(false);
   sort(v, 20, less);
   for i := 1 step 1 until 20 do begin outinteger(1, v[i]); outstring(1, "\n") end;
   sort(v, 20, bymod);
   for i := 1 step 1 until 20 do begin outinteger(1, v[i]); outstring(1, "\n") end
end
```

Velm ([reference.velm](reference.velm)):

```velm
soru
   lyn T4 reference: own state, comparison passed as a procedure, mod via integer division;
   tek dov random(restart);
      cay restart;
   soru
      bix tek state;
      kiv restart dau state := 1
      mez
      soru
         tek t;
         t := (25173 * state) + 13849;
         state := t - (t % 65536) * 65536
      nelo;
      random := state
   nelo random;

   dov sort(a, n, before);
      tek hup a; tek n; cay dov before;
   soru
      tek i, j, x;
      rax i := 2 jeb 1 gom n + 1 pul
      soru
         x := a[i]; j := i - 1;
      shift:
         kiv j >= 1 dau
         soru
            kiv before(x, a[j]) dau
            soru
               a[j + 1] := a[j]; j := j - 1; zaq shift
            nelo
         nelo;
         a[j + 1] := x
      nelo
   nelo sort;

   cay dov less(x, y);
      tek x, y;
      less := x < y;

   cay dov bymod(x, y);
      tek x, y;
   soru
      tek mx, my;
      mx := x - (x % 100) * 100;
      my := y - (y % 100) * 100;
      bymod := mx < my | (mx = my & x > y)
   nelo bymod;

   tek hup v[1:21];
   tek i, r;

   r := random(lej);
   rax i := 1 jeb 1 gom 21 pul v[i] := random(pyx);
   sort(v, 20, less);
   rax i := 1 jeb 1 gom 21 pul soru skn(1, v[i]); sks(1, "\n") nelo;
   sort(v, 20, bymod);
   rax i := 1 jeb 1 gom 21 pul soru skn(1, v[i]); sks(1, "\n") nelo
nelo
```
