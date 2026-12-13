# T1 Jensen sum · gpt-oss:latest · D_feedback · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/D_feedback.txt) · [Model's reasoning](D_feedback-s02.reasoning.md) · [Program files](D_feedback-s02/)

**Result:** rejected by MARST · time 21.7 min · 32,481 output tokens · 4 rounds · done_reason stop

Condition D: as C, plus up to 3 repair rounds that show the compiler/runtime messages. Run `pilot1`, seed 2017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 75 lines, 5 procedures; summand passed as a procedure parameter (works, but not Jensen's device). *Main pitfalls:* 4 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:17: error: identifier 'sq' missing from formal parameter list`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

File: [answer.alg](D_feedback-s02/answer.alg)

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

### Repair message sent to the model before round 1

(Rebuilt with the harness's own `feedback_message` from the stored logs.)

````
The program did not compile. Compiler messages:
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
Fix the program. Write a complete ALGOL 60 program that solves the task and can be compiled by the implementation described above. Reply with the whole program in a single fenced code block that starts with ```algol and ends with ```.
````


## Repair round 1: rejected by MARST

**Quick review.** *What it is:* 84 lines, 12 procedures; summand passed as a procedure parameter (works, but not Jensen's device). *Main pitfalls:* 12 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:8: error: identifier 'sumInt' missing from formal parameter list`); type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:11: error: invalid call by value of switch, procedure, or string 'sumInt'`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

File: [repair01.alg](D_feedback-s02/repair01.alg)

```algol
begin
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];
   integer i, j;
   integer s1, total;
   real s2, s4;

   procedure sumInt(low, high, f); value sumInt;
      integer low, high;
      integer procedure f;
      integer procedure sumInt;
   begin
      sumInt := 0;
      for i := low step 1 until high do
         sumInt := sumInt + f(i);
   end;

   procedure sumReal(low, high, f); value sumReal;
      integer low, high;
      real procedure f;
      real procedure sumReal;
   begin
      sumReal := 0.0;
      for i := low step 1 until high do
         sumReal := sumReal + f(i);
   end;

   procedure sq(i); value sq;
      integer i;
      integer procedure sq;
   begin
      sq := i * i;
   end;

   procedure recip(k); value recip;
      integer k;
      real procedure recip;
   begin
      recip := 1.0 / k;
   end;

   procedure innerSum(j); value innerSum;
      integer j;
      integer procedure innerSum;
   begin
      innerSum := a[i,j] * b[j,i];
   end;

   procedure term(n); value term;
      integer n;
      real procedure term;
   begin
      term := 1.0 / (n * (n + 1));
   end;

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
         a[i,j] := i + j;

   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
         b[j,i] := j - i;

   s1 := sumInt(1,10,sq);
   s2 := sumReal(1,100,recip);

   total := 0;
   for i := 1 step 1 until 3 do
   begin
      total := total + sumInt(1,4,innerSum);
   end;

   s4 := sumReal(1,50,term);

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
prog.alg:8: error: identifier 'sumInt' missing from formal parameter list
prog.alg:11: error: invalid call by value of switch, procedure, or string 'sumInt'
prog.alg:16: warning: unlabelled dummy statement
prog.alg:18: error: identifier 'sumReal' missing from formal parameter list
prog.alg:21: error: invalid call by value of switch, procedure, or string 'sumReal'
prog.alg:26: warning: unlabelled dummy statement
prog.alg:28: error: identifier 'sq' missing from formal parameter list
prog.alg:30: error: invalid call by value of switch, procedure, or string 'sq'
prog.alg:33: warning: unlabelled dummy statement
prog.alg:35: error: identifier 'recip' missing from formal parameter list
prog.alg:37: error: invalid call by value of switch, procedure, or string 'recip'
prog.alg:40: warning: unlabelled dummy statement
prog.alg:42: error: identifier 'innerSum' missing from formal parameter list
prog.alg:44: error: invalid call by value of switch, procedure, or string 'innerSum'
prog.alg:47: warning: unlabelled dummy statement
prog.alg:49: error: identifier 'term' missing from formal parameter list
prog.alg:51: error: invalid call by value of switch, procedure, or string 'term'
prog.alg:54: warning: unlabelled dummy statement
prog.alg:71: warning: unlabelled dummy statement
prog.alg:83: warning: unlabelled dummy statement
prog.alg:83: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:83: warning: comment sequence following 'end' terminated by eof
prog.alg:83: error: 12 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];
   integer i, j;
   integer s1, total;
   real s2, s4;

   procedure sumInt(low, high, f); value sumInt;
      integer low, high;
      integer procedure f;
      integer procedure sumInt;
   begin
      sumInt := 0;
      for i := low step 1 until high do
         sumInt := sumInt + f(i);
   end;

   procedure sumReal(low, high, f); value sumReal;
      integer low, high;
      real procedure f;
      real procedure sumReal;
   begin
      sumReal := 0.0;
      for i := low step 1 until high do
         sumReal := sumReal + f(i);
   end;

   procedure sq(i); value sq;
      integer i;
      integer procedure sq;
   begin
      sq := i * i;
   end;

   procedure recip(k); value recip;
      integer k;
      real procedure recip;
   begin
      recip := 1.0 / k;
   end;

   procedure innerSum(j); value innerSum;
      integer j;
      integer procedure innerSum;
   begin
      innerSum := a[i,j] * b[j,i];
   end;

   procedure term(n); value term;
      integer n;
      real procedure term;
   begin
      term := 1.0 / (n * (n + 1));
   end;

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
         a[i,j] := i + j;

   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
         b[j,i] := j - i;

   s1 := sumInt(1,10,sq);
   s2 := sumReal(1,100,recip);

   total := 0;
   for i := 1 step 1 until 3 do
   begin
      total := total + sumInt(1,4,innerSum);
   end;

   s4 := sumReal(1,50,term);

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

### Repair message sent to the model before round 2

(Rebuilt with the harness's own `feedback_message` from the stored logs.)

````
The program did not compile. Compiler messages:
```
prog.alg:8: error: identifier 'sumInt' missing from formal parameter list
prog.alg:11: error: invalid call by value of switch, procedure, or string 'sumInt'
prog.alg:16: warning: unlabelled dummy statement
prog.alg:18: error: identifier 'sumReal' missing from formal parameter list
prog.alg:21: error: invalid call by value of switch, procedure, or string 'sumReal'
prog.alg:26: warning: unlabelled dummy statement
prog.alg:28: error: identifier 'sq' missing from formal parameter list
prog.alg:30: error: invalid call by value of switch, procedure, or string 'sq'
prog.alg:33: warning: unlabelled dummy statement
prog.alg:35: error: identifier 'recip' missing from formal parameter list
prog.alg:37: error: invalid call by value of switch, procedure, or string 'recip'
prog.alg:40: warning: unlabelled dummy statement
prog.alg:42: error: identifier 'innerSum' missing from formal parameter list
prog.alg:44: error: invalid call by value of switch, procedure, or string 'innerSum'
prog.alg:47: warning: unlabelled dummy statement
prog.alg:49: error: identifier 'term' missing from formal parameter list
prog.alg:51: error: invalid call by value of switch, procedure, or string 'term'
prog.alg:54: warning: unlabelled dummy statement
prog.alg:71: warning: unlabelled dummy statement
prog.alg:83: warning: unlabelled dummy statement
prog.alg:83: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:83: warning: comment sequence following 'end' terminated by eof
prog.alg:83: error: 12 errors detected on the first pass; translation terminated
```
Fix the program. Write a complete ALGOL 60 program that solves the task and can be compiled by the implementation described above. Reply with the whole program in a single fenced code block that starts with ```algol and ends with ```.
````


## Repair round 2: rejected by MARST

**Quick review.** *What it is:* 63 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device). *Main pitfalls:* 6 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:8: error: identifier 'result' missing from formal parameter list`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

File: [repair02.alg](D_feedback-s02/repair02.alg)

```algol
begin
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];
   integer i, j;
   integer s1, total;
   real s2, s4;

   procedure sumInt(low, high, f); integer low, high; integer procedure f; integer result;
   begin
      result := 0;
      for i := low step 1 until high do
          result := result + f(i);
   end;
   procedure sumReal(low, high, f); integer low, high; real procedure f; real result;
   begin
      result := 0.0;
      for i := low step 1 until high do
          result := result + f(i);
   end;
   procedure sq(i); integer i; integer result;
   begin
      result := i * i;
   end;
   procedure recip(k); integer k; real result;
   begin
      result := 1.0 / k;
   end;
   procedure innerSum(j); integer j; integer result;
   begin
      result := a[i,j] * b[j,i];
   end;
   procedure term(n); integer n; real result;
   begin
      result := 1.0 / (n * (n + 1));
   end;

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
          a[i,j] := i + j;
   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
          b[j,i] := j - i;

   s1 := sumInt(1,10,sq);
   s2 := sumReal(1,100,recip);

   total := 0;
   for i := 1 step 1 until 3 do
   begin
      total := total + sumInt(1,4,innerSum);
   end;
   s4 := sumReal(1,50,term);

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
prog.alg:8: error: identifier 'result' missing from formal parameter list
prog.alg:13: warning: unlabelled dummy statement
prog.alg:14: error: identifier 'result' missing from formal parameter list
prog.alg:19: warning: unlabelled dummy statement
prog.alg:20: error: identifier 'result' missing from formal parameter list
prog.alg:23: warning: unlabelled dummy statement
prog.alg:24: error: identifier 'result' missing from formal parameter list
prog.alg:27: warning: unlabelled dummy statement
prog.alg:28: error: identifier 'result' missing from formal parameter list
prog.alg:31: warning: unlabelled dummy statement
prog.alg:32: error: identifier 'result' missing from formal parameter list
prog.alg:35: warning: unlabelled dummy statement
prog.alg:51: warning: unlabelled dummy statement
prog.alg:62: warning: unlabelled dummy statement
prog.alg:62: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:62: warning: comment sequence following 'end' terminated by eof
prog.alg:62: error: 6 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];
   integer i, j;
   integer s1, total;
   real s2, s4;

   procedure sumInt(low, high, f); integer low, high; integer procedure f; integer result;
   begin
      result := 0;
      for i := low step 1 until high do
          result := result + f(i);
   end;
   procedure sumReal(low, high, f); integer low, high; real procedure f; real result;
   begin
      result := 0.0;
      for i := low step 1 until high do
          result := result + f(i);
   end;
   procedure sq(i); integer i; integer result;
   begin
      result := i * i;
   end;
   procedure recip(k); integer k; real result;
   begin
      result := 1.0 / k;
   end;
   procedure innerSum(j); integer j; integer result;
   begin
      result := a[i,j] * b[j,i];
   end;
   procedure term(n); integer n; real result;
   begin
      result := 1.0 / (n * (n + 1));
   end;

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
          a[i,j] := i + j;
   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
          b[j,i] := j - i;

   s1 := sumInt(1,10,sq);
   s2 := sumReal(1,100,recip);

   total := 0;
   for i := 1 step 1 until 3 do
   begin
      total := total + sumInt(1,4,innerSum);
   end;
   s4 := sumReal(1,50,term);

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

### Repair message sent to the model before round 3

(Rebuilt with the harness's own `feedback_message` from the stored logs.)

````
The program did not compile. Compiler messages:
```
prog.alg:8: error: identifier 'result' missing from formal parameter list
prog.alg:13: warning: unlabelled dummy statement
prog.alg:14: error: identifier 'result' missing from formal parameter list
prog.alg:19: warning: unlabelled dummy statement
prog.alg:20: error: identifier 'result' missing from formal parameter list
prog.alg:23: warning: unlabelled dummy statement
prog.alg:24: error: identifier 'result' missing from formal parameter list
prog.alg:27: warning: unlabelled dummy statement
prog.alg:28: error: identifier 'result' missing from formal parameter list
prog.alg:31: warning: unlabelled dummy statement
prog.alg:32: error: identifier 'result' missing from formal parameter list
prog.alg:35: warning: unlabelled dummy statement
prog.alg:51: warning: unlabelled dummy statement
prog.alg:62: warning: unlabelled dummy statement
prog.alg:62: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:62: warning: comment sequence following 'end' terminated by eof
prog.alg:62: error: 6 errors detected on the first pass; translation terminated
```
Fix the program. Write a complete ALGOL 60 program that solves the task and can be compiled by the implementation described above. Reply with the whole program in a single fenced code block that starts with ```algol and ends with ```.
````


## Repair round 3: rejected by MARST

**Quick review.** *What it is:* 73 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device). *Main pitfalls:* 14 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:25: error: identifier 'sq' missing from formal parameter list`); type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:7: error: invalid call by value of switch, procedure, or string 'f'`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

File: [repair03.alg](D_feedback-s02/repair03.alg)

```algol
begin
   integer i, j, s1, total, inner;
   real s2, s4;
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];

   procedure sumInt(low, high, f); value low, high, f; integer low, high; integer procedure f;
   begin
      integer i, res;
      res := 0;
      for i := low step 1 until high do
         res := res + f(i);
      sumInt := res;
   end;

   procedure sumReal(low, high, f); value low, high, f; integer low, high; real procedure f;
   begin
      integer i; real res;
      res := 0.0;
      for i := low step 1 until high do
         res := res + f(i);
      sumReal := res;
   end;

   procedure sq(i); value i; integer sq;
   begin
      sq := i * i;
   end;

   procedure recip(k); value k; real recip;
   begin
      recip := 1.0 / k;
   end;

   procedure innerSum(j); value j; integer innerSum;
   begin
      innerSum := a[i,j] * b[j,i];
   end;

   procedure term(n); value n; real term;
   begin
      term := 1.0 / (n * (n + 1));
   end;

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
         a[i,j] := i + j;
   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
         b[j,i] := j - i;

   s1 := sumInt(1,10,sq);
   s2 := sumReal(1,100,recip);

   total := 0;
   for i := 1 step 1 until 3 do
   begin
      inner := sumInt(1,4,innerSum);
      total := total + inner;
   end;

   s4 := sumReal(1,50,term);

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
prog.alg:7: error: invalid call by value of switch, procedure, or string 'f'
prog.alg:14: warning: unlabelled dummy statement
prog.alg:16: error: invalid call by value of switch, procedure, or string 'f'
prog.alg:23: warning: unlabelled dummy statement
prog.alg:25: error: identifier 'sq' missing from formal parameter list
prog.alg:27: error: formal parameter 'i' not specified
prog.alg:27: error: specification part of procedure 'sq' incomplete
prog.alg:28: warning: unlabelled dummy statement
prog.alg:30: error: identifier 'recip' missing from formal parameter list
prog.alg:32: error: formal parameter 'k' not specified
prog.alg:32: error: specification part of procedure 'recip' incomplete
prog.alg:33: warning: unlabelled dummy statement
prog.alg:35: error: identifier 'innerSum' missing from formal parameter list
prog.alg:37: error: formal parameter 'j' not specified
prog.alg:37: error: specification part of procedure 'innerSum' incomplete
prog.alg:38: warning: unlabelled dummy statement
prog.alg:40: error: identifier 'term' missing from formal parameter list
prog.alg:42: error: formal parameter 'n' not specified
prog.alg:42: error: specification part of procedure 'term' incomplete
prog.alg:43: warning: unlabelled dummy statement
prog.alg:60: warning: unlabelled dummy statement
prog.alg:72: warning: unlabelled dummy statement
prog.alg:72: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:72: warning: comment sequence following 'end' terminated by eof
prog.alg:72: error: 14 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
   integer i, j, s1, total, inner;
   real s2, s4;
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];

   procedure sumInt(low, high, f); value low, high, f; integer low, high; integer procedure f;
   begin
      integer i, res;
      res := 0;
      for i := low step 1 until high do
         res := res + f(i);
      sumInt := res;
   end;

   procedure sumReal(low, high, f); value low, high, f; integer low, high; real procedure f;
   begin
      integer i; real res;
      res := 0.0;
      for i := low step 1 until high do
         res := res + f(i);
      sumReal := res;
   end;

   procedure sq(i); value i; integer sq;
   begin
      sq := i * i;
   end;

   procedure recip(k); value k; real recip;
   begin
      recip := 1.0 / k;
   end;

   procedure innerSum(j); value j; integer innerSum;
   begin
      innerSum := a[i,j] * b[j,i];
   end;

   procedure term(n); value n; real term;
   begin
      term := 1.0 / (n * (n + 1));
   end;

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
         a[i,j] := i + j;
   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
         b[j,i] := j - i;

   s1 := sumInt(1,10,sq);
   s2 := sumReal(1,100,recip);

   total := 0;
   for i := 1 step 1 until 3 do
   begin
      inner := sumInt(1,4,innerSum);
      total := total + inner;
   end;

   s4 := sumReal(1,50,term);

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
