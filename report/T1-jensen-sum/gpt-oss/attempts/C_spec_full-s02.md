# T1 Jensen sum · gpt-oss:latest · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Model's reasoning](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** rejected by MARST · time 13.2 min · 20,245 output tokens · done_reason stop

Condition C: full Revised Report + notes. Run `pilot1`, seed 2017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 75 lines, 5 procedures; summand passed as a procedure parameter (works, but not Jensen's device). *Main pitfalls:* 4 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:17: error: identifier 'sq' missing from formal parameter list`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];
   real s1, s2, total, s4, inner;
   integer i, j;

   procedure sum(low, high, sumproc, res);
      integer low, high;
      real procedure sumproc;
      real res;
   begin
      res := 0;
      for i := low step 1 until high do
         res := res + sumproc(i);
   end;

   procedure sq(i); value sq;
      integer i;
      real sq;
   begin
      sq := i * i;
   end;

   procedure recip(k); value recip;
      integer k;
      real recip;
   begin
      recip := 1.0 / k;
   end;

   procedure innerSum(j); value innerSum;
      integer j;
      real innerSum;
   begin
      innerSum := a[i,j] * b[j,i];
   end;

   procedure term(n); value term;
      integer n;
      real term;
   begin
      term := 1.0 / (n * (n + 1));
   end;

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
         a[i,j] := i + j;

   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
         b[j,i] := j - i;

   sum(1,10,sq,s1);
   sum(1,100,recip,s2);

   total := 0;
   for i := 1 step 1 until 3 do
      begin
         inner := 0;
         sum(1,4,innerSum,inner);
         total := total + inner;
      end;

   sum(1,50,term,s4);

   outinteger(1,s1);
   outstring(1,"\n");
   outreal(1,s2);
   outstring(1,"\n");
   outinteger(1,total);
   outstring(1,"\n");
   outreal(1,s4);
   outstring(1,"\n");
end.
```

MARST messages:

```
prog.alg:15: warning: unlabelled dummy statement
prog.alg:17: error: identifier 'sq' missing from formal parameter list
prog.alg:22: warning: unlabelled dummy statement
prog.alg:24: error: identifier 'recip' missing from formal parameter list
prog.alg:29: warning: unlabelled dummy statement
prog.alg:31: error: identifier 'innerSum' missing from formal parameter list
prog.alg:36: warning: unlabelled dummy statement
prog.alg:38: error: identifier 'term' missing from formal parameter list
prog.alg:43: warning: unlabelled dummy statement
prog.alg:62: warning: unlabelled dummy statement
prog.alg:74: warning: unlabelled dummy statement
prog.alg:74: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:74: warning: comment sequence following 'end' terminated by eof
prog.alg:74: error: 4 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];
   real s1, s2, total, s4, inner;
   integer i, j;

   procedure sum(low, high, sumproc, res);
      integer low, high;
      real procedure sumproc;
      real res;
   begin
      res := 0;
      for i := low step 1 until high do
         res := res + sumproc(i);
   end;

   procedure sq(i); value sq;
      integer i;
      real sq;
   begin
      sq := i * i;
   end;

   procedure recip(k); value recip;
      integer k;
      real recip;
   begin
      recip := 1.0 / k;
   end;

   procedure innerSum(j); value innerSum;
      integer j;
      real innerSum;
   begin
      innerSum := a[i,j] * b[j,i];
   end;

   procedure term(n); value term;
      integer n;
      real term;
   begin
      term := 1.0 / (n * (n + 1));
   end;

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
         a[i,j] := i + j;

   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
         b[j,i] := j - i;

   sum(1,10,sq,s1);
   sum(1,100,recip,s2);

   total := 0;
   for i := 1 step 1 until 3 do
      begin
         inner := 0;
         sum(1,4,innerSum,inner);
         total := total + inner;
      end;

   sum(1,50,term,s4);

   outinteger(1,s1);
   outstring(1,"\n");
   outreal(1,s2);
   outstring(1,"\n");
   outinteger(1,total);
   outstring(1,"\n");
   outreal(1,s4);
   outstring(1,"\n");
end.
```
````

</details>
