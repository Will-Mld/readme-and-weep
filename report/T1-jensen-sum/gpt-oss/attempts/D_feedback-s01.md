# T1 Jensen sum · gpt-oss:latest · D_feedback · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/D_feedback.txt) · [Model's reasoning](D_feedback-s01.reasoning.md) · [Program files](D_feedback-s01/)

**Result:** rejected by MARST · time 25.5 min · 33,662 output tokens · 4 rounds · done_reason stop

Condition D: as C, plus up to 3 repair rounds that show the compiler/runtime messages. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 76 lines, 6 procedures; no generic summation by name detected. *Main pitfalls:* 85 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:4: error: invalid character '_'`); identifiers used without a declaration in scope (`prog.alg:75: error: identifier 'realproceduresumproc' not declared (see line 7)`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:64: error: invalid start of program or precompiled procedure`); borrowed from other languages: C comments `//` `/* */`, underscores in identifiers.

File: [answer.alg](D_feedback-s01/answer.alg)

```algol
begin
    array a[1:3,1:4];
    array b[1:4,1:3];
    integer i, j, cur_i;
    real sum1, sum2, sum3, sum4;

    realprocedure sumproc;
    procedure sumproc(lower, upper, summand);
    integer lower, upper;
    realprocedure summand;
    begin
        integer i;
        real sum;
        sum := 0.0;
        for i := lower step 1 until upper do
            sum := sum + summand(i);
        sumproc := sum;
    end;

    realprocedure sum_i2;
    procedure sum_i2(i);
    integer i;
    begin
        sum_i2 := i*i;
    end;

    realprocedure sum_1_over_k;
    procedure sum_1_over_k(k);
    integer k;
    begin
        sum_1_over_k := 1/k;
    end;

    realprocedure inner_summand;
    procedure inner_summand(j);
    integer j;
    begin
        inner_summand := a[cur_i,j] * b[j,cur_i];
    end;

    realprocedure outer_summand;
    procedure outer_summand(i);
    integer i;
    begin
        cur_i := i;
        outer_summand := sumproc(1,4,inner_summand);
    end;

    realprocedure sum_1_over_nplus1;
    procedure sum_1_over_nplus1(n);
    integer n;
    begin
        sum_1_over_nplus1 := 1/(n*(n+1));
    end;

    /* fill arrays */
    for i := 1 step 1 until 3 do
        begin
            for j := 1 step 1 until 4 do
                begin
                    a[i,j] := i+j;
                    b[j,i] := j-i;
                end;
        end;

    sum1 := sumproc(1,10,sum_i2);
    sum2 := sumproc(1,100,sum_1_over_k);
    sum3 := sumproc(1,3,outer_summand);
    sum4 := sumproc(1,50,sum_1_over_nplus1);

    outreal(1, sum1); outstring(1, "\n");
    outreal(1, sum2); outstring(1, "\n");
    outreal(1, sum3); outstring(1, "\n");
    outreal(1, sum4); outstring(1, "\n");
end
```

MARST messages:

```
prog.alg:4: error: invalid character '_'
prog.alg:8: error: declarator 'procedure' in invalid position
prog.alg:9: error: declarator 'integer' in invalid position
prog.alg:18: warning: unlabelled dummy statement
prog.alg:20: error: invalid character '_'
prog.alg:21: error: declarator 'procedure' in invalid position
prog.alg:21: error: invalid character '_'
prog.alg:22: error: declarator 'integer' in invalid position
prog.alg:24: error: invalid character '_'
prog.alg:25: warning: unlabelled dummy statement
prog.alg:27: error: invalid character '_'
prog.alg:27: error: invalid character '_'
prog.alg:27: error: invalid character '_'
prog.alg:28: error: declarator 'procedure' in invalid position
prog.alg:28: error: invalid character '_'
prog.alg:28: error: invalid character '_'
prog.alg:28: error: invalid character '_'
prog.alg:29: error: declarator 'integer' in invalid position
prog.alg:31: error: invalid character '_'
prog.alg:31: error: invalid character '_'
prog.alg:31: error: invalid character '_'
prog.alg:32: warning: unlabelled dummy statement
prog.alg:34: error: invalid character '_'
prog.alg:35: error: declarator 'procedure' in invalid position
prog.alg:35: error: invalid character '_'
[... 94 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
    array a[1:3,1:4];
    array b[1:4,1:3];
    integer i, j, cur_i;
    real sum1, sum2, sum3, sum4;

    realprocedure sumproc;
    procedure sumproc(lower, upper, summand);
    integer lower, upper;
    realprocedure summand;
    begin
        integer i;
        real sum;
        sum := 0.0;
        for i := lower step 1 until upper do
            sum := sum + summand(i);
        sumproc := sum;
    end;

    realprocedure sum_i2;
    procedure sum_i2(i);
    integer i;
    begin
        sum_i2 := i*i;
    end;

    realprocedure sum_1_over_k;
    procedure sum_1_over_k(k);
    integer k;
    begin
        sum_1_over_k := 1/k;
    end;

    realprocedure inner_summand;
    procedure inner_summand(j);
    integer j;
    begin
        inner_summand := a[cur_i,j] * b[j,cur_i];
    end;

    realprocedure outer_summand;
    procedure outer_summand(i);
    integer i;
    begin
        cur_i := i;
        outer_summand := sumproc(1,4,inner_summand);
    end;

    realprocedure sum_1_over_nplus1;
    procedure sum_1_over_nplus1(n);
    integer n;
    begin
        sum_1_over_nplus1 := 1/(n*(n+1));
    end;

    /* fill arrays */
    for i := 1 step 1 until 3 do
        begin
            for j := 1 step 1 until 4 do
                begin
                    a[i,j] := i+j;
                    b[j,i] := j-i;
                end;
        end;

    sum1 := sumproc(1,10,sum_i2);
    sum2 := sumproc(1,100,sum_1_over_k);
    sum3 := sumproc(1,3,outer_summand);
    sum4 := sumproc(1,50,sum_1_over_nplus1);

    outreal(1, sum1); outstring(1, "\n");
    outreal(1, sum2); outstring(1, "\n");
    outreal(1, sum3); outstring(1, "\n");
    outreal(1, sum4); outstring(1, "\n");
end
```
````

</details>

### Repair message sent to the model before round 1

(Rebuilt with the harness's own `feedback_message` from the stored logs.)

````
The program did not compile. Compiler messages:
```
: error: invalid character '_'
prog.alg:53: error: invalid character '_'
prog.alg:54: warning: unlabelled dummy statement
prog.alg:56: error: invalid use of delimiter '/'
prog.alg:63: warning: unlabelled dummy statement
prog.alg:64: warning: semicolon found after program
prog.alg:64: error: invalid start of program or precompiled procedure
prog.alg:66: error: invalid start of program or precompiled procedure
prog.alg:66: error: invalid character '_'
prog.alg:67: error: invalid start of program or precompiled procedure
prog.alg:67: error: invalid character '_'
prog.alg:67: error: invalid character '_'
prog.alg:67: error: invalid character '_'
prog.alg:68: error: invalid start of program or precompiled procedure
prog.alg:68: error: invalid character '_'
prog.alg:69: error: invalid start of program or precompiled procedure
prog.alg:69: error: invalid character '_'
prog.alg:69: error: invalid character '_'
prog.alg:69: error: invalid character '_'
prog.alg:71: error: invalid start of program or precompiled procedure
prog.alg:71: error: invalid start of program or precompiled procedure
prog.alg:72: error: invalid start of program or precompiled procedure
prog.alg:72: error: invalid start of program or precompiled procedure
prog.alg:73: error: invalid start of program or precompiled procedure
prog.alg:73: error: invalid start of program or precompiled procedure
prog.alg:74: error: invalid start of program or precompiled procedure
prog.alg:74: error: invalid start of program or precompiled procedure
prog.alg:75: error: invalid start of program or precompiled procedure
prog.alg:75: error: identifier 'realproceduresumproc' not declared (see line 7)
prog.alg:75: error: identifier 'realproceduresummand' not declared (see line 10)
prog.alg:75: error: identifier 'lower' not declared (see line 15)
prog.alg:75: error: identifier 'upper' not declared (see line 15)
prog.alg:75: error: identifier 'summand' not declared (see line 16)
prog.alg:75: error: identifier 'sumproc' not declared (see line 17)
prog.alg:75: error: identifier 'realproceduresumi2' not declared (see line 20)
prog.alg:75: error: identifier 'sumi2' not declared (see line 24)
prog.alg:75: error: identifier 'realproceduresum1overk' not declared (see line 27)
prog.alg:75: error: identifier 'sum1overk' not declared (see line 31)
prog.alg:75: error: identifier 'k' not declared (see line 31)
prog.alg:75: error: identifier 'realprocedureinnersummand' not declared (see line 34)
prog.alg:75: error: identifier 'innersummand' not declared (see line 38)
prog.alg:75: error: identifier 'realprocedureoutersummand' not declared (see line 41)
prog.alg:75: error: identifier 'outersummand' not declared (see line 46)
prog.alg:75: error: identifier 'realproceduresum1overnplus1' not declared (see line 49)
prog.alg:75: error: identifier 'sum1overnplus1' not declared (see line 53)
prog.alg:75: error: identifier 'n' not declared (see line 53)
prog.alg:75: error: 85 errors detected on the first pass; translation terminated
```
Fix the program. Write a complete ALGOL 60 program that solves the task and can be compiled by the implementation described above. Reply with the whole program in a single fenced code block that starts with ```algol and ends with ```.
````


## Repair round 1: rejected by MARST

**Quick review.** *What it is:* 70 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device). *Main pitfalls:* 59 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:4: error: invalid character '_'`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:58: error: invalid start of program or precompiled procedure`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:11: error: formal parameter 'lower' not specified`); borrowed from other languages: C comments `//` `/* */`, underscores in identifiers.

File: [repair01.alg](D_feedback-s01/repair01.alg)

```algol
begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer i, j, cur_i;
    real sum1, sum2, sum3, sum4;

    real procedure sumproc(lower, upper, summand);
    value lower, upper;
    real procedure summand;
    begin
        integer i;
        real sum;
        sum := 0.0;
        for i := lower step 1 until upper do
            sum := sum + summand(i);
        sumproc := sum;
    end;

    real procedure sum_i2(i);
    value i;
    begin
        sum_i2 := i * i;
    end;

    real procedure sum_1_over_k(k);
    value k;
    begin
        sum_1_over_k := 1.0 / k;
    end;

    real procedure inner_summand(j);
    value j;
    begin
        inner_summand := a[cur_i, j] * b[j, cur_i];
    end;

    real procedure outer_summand(i);
    value i;
    begin
        cur_i := i;
        outer_summand := sumproc(1, 4, inner_summand);
    end;

    real procedure sum_1_over_nplus1(n);
    value n;
    begin
        sum_1_over_nplus1 := 1.0 / (n * (n + 1));
    end;

    /* fill arrays */
    for i := 1 step 1 until 3 do
        begin
            for j := 1 step 1 until 4 do
                begin
                    a[i, j] := i + j;
                    b[j, i] := j - i;
                end;
        end;

    sum1 := sumproc(1, 10, sum_i2);
    sum2 := sumproc(1, 100, sum_1_over_k);
    sum3 := sumproc(1, 3, outer_summand);
    sum4 := sumproc(1, 50, sum_1_over_nplus1);

    outreal(1, sum1); outstring(1, "\n");
    outreal(1, sum2); outstring(1, "\n");
    outreal(1, sum3); outstring(1, "\n");
    outreal(1, sum4); outstring(1, "\n");
end
```

MARST messages:

```
prog.alg:4: error: invalid character '_'
prog.alg:11: error: formal parameter 'lower' not specified
prog.alg:11: error: formal parameter 'upper' not specified
prog.alg:11: error: specification part of procedure 'sumproc' incomplete
prog.alg:17: warning: unlabelled dummy statement
prog.alg:19: error: invalid character '_'
prog.alg:22: error: formal parameter 'i' not specified
prog.alg:22: error: specification part of procedure 'sumi2' incomplete
prog.alg:22: error: invalid character '_'
prog.alg:23: warning: unlabelled dummy statement
prog.alg:25: error: invalid character '_'
prog.alg:25: error: invalid character '_'
prog.alg:25: error: invalid character '_'
prog.alg:28: error: formal parameter 'k' not specified
prog.alg:28: error: specification part of procedure 'sum1overk' incomplete
prog.alg:28: error: invalid character '_'
prog.alg:28: error: invalid character '_'
prog.alg:28: error: invalid character '_'
prog.alg:29: warning: unlabelled dummy statement
prog.alg:31: error: invalid character '_'
prog.alg:34: error: formal parameter 'j' not specified
prog.alg:34: error: specification part of procedure 'innersummand' incomplete
prog.alg:34: error: invalid character '_'
prog.alg:34: error: invalid character '_'
prog.alg:34: error: invalid character '_'
[... 68 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer i, j, cur_i;
    real sum1, sum2, sum3, sum4;

    real procedure sumproc(lower, upper, summand);
    value lower, upper;
    real procedure summand;
    begin
        integer i;
        real sum;
        sum := 0.0;
        for i := lower step 1 until upper do
            sum := sum + summand(i);
        sumproc := sum;
    end;

    real procedure sum_i2(i);
    value i;
    begin
        sum_i2 := i * i;
    end;

    real procedure sum_1_over_k(k);
    value k;
    begin
        sum_1_over_k := 1.0 / k;
    end;

    real procedure inner_summand(j);
    value j;
    begin
        inner_summand := a[cur_i, j] * b[j, cur_i];
    end;

    real procedure outer_summand(i);
    value i;
    begin
        cur_i := i;
        outer_summand := sumproc(1, 4, inner_summand);
    end;

    real procedure sum_1_over_nplus1(n);
    value n;
    begin
        sum_1_over_nplus1 := 1.0 / (n * (n + 1));
    end;

    /* fill arrays */
    for i := 1 step 1 until 3 do
        begin
            for j := 1 step 1 until 4 do
                begin
                    a[i, j] := i + j;
                    b[j, i] := j - i;
                end;
        end;

    sum1 := sumproc(1, 10, sum_i2);
    sum2 := sumproc(1, 100, sum_1_over_k);
    sum3 := sumproc(1, 3, outer_summand);
    sum4 := sumproc(1, 50, sum_1_over_nplus1);

    outreal(1, sum1); outstring(1, "\n");
    outreal(1, sum2); outstring(1, "\n");
    outreal(1, sum3); outstring(1, "\n");
    outreal(1, sum4); outstring(1, "\n");
end
```
````

</details>

### Repair message sent to the model before round 2

(Rebuilt with the harness's own `feedback_message` from the stored logs.)

````
The program did not compile. Compiler messages:
```
haracter '_'
prog.alg:28: error: formal parameter 'k' not specified
prog.alg:28: error: specification part of procedure 'sum1overk' incomplete
prog.alg:28: error: invalid character '_'
prog.alg:28: error: invalid character '_'
prog.alg:28: error: invalid character '_'
prog.alg:29: warning: unlabelled dummy statement
prog.alg:31: error: invalid character '_'
prog.alg:34: error: formal parameter 'j' not specified
prog.alg:34: error: specification part of procedure 'innersummand' incomplete
prog.alg:34: error: invalid character '_'
prog.alg:34: error: invalid character '_'
prog.alg:34: error: invalid character '_'
prog.alg:35: warning: unlabelled dummy statement
prog.alg:37: error: invalid character '_'
prog.alg:40: error: formal parameter 'i' not specified
prog.alg:40: error: specification part of procedure 'outersummand' incomplete
prog.alg:40: error: invalid character '_'
prog.alg:41: error: invalid character '_'
prog.alg:41: error: invalid character '_'
prog.alg:42: warning: unlabelled dummy statement
prog.alg:44: error: invalid character '_'
prog.alg:44: error: invalid character '_'
prog.alg:44: error: invalid character '_'
prog.alg:47: error: formal parameter 'n' not specified
prog.alg:47: error: specification part of procedure 'sum1overnplus1' incomplete
prog.alg:47: error: invalid character '_'
prog.alg:47: error: invalid character '_'
prog.alg:47: error: invalid character '_'
prog.alg:48: warning: unlabelled dummy statement
prog.alg:50: error: invalid use of delimiter '/'
prog.alg:57: warning: unlabelled dummy statement
prog.alg:58: warning: semicolon found after program
prog.alg:58: error: invalid start of program or precompiled procedure
prog.alg:60: error: invalid start of program or precompiled procedure
prog.alg:60: error: invalid character '_'
prog.alg:61: error: invalid start of program or precompiled procedure
prog.alg:61: error: invalid character '_'
prog.alg:61: error: invalid character '_'
prog.alg:61: error: invalid character '_'
prog.alg:62: error: invalid start of program or precompiled procedure
prog.alg:62: error: invalid character '_'
prog.alg:63: error: invalid start of program or precompiled procedure
prog.alg:63: error: invalid character '_'
prog.alg:63: error: invalid character '_'
prog.alg:63: error: invalid character '_'
prog.alg:65: error: invalid start of program or precompiled procedure
prog.alg:65: error: invalid start of program or precompiled procedure
prog.alg:66: error: invalid start of program or precompiled procedure
prog.alg:66: error: invalid start of program or precompiled procedure
prog.alg:67: error: invalid start of program or precompiled procedure
prog.alg:67: error: invalid start of program or precompiled procedure
prog.alg:68: error: invalid start of program or precompiled procedure
prog.alg:68: error: invalid start of program or precompiled procedure
prog.alg:69: error: invalid start of program or precompiled procedure
prog.alg:69: error: 59 errors detected on the first pass; translation terminated
```
Fix the program. Write a complete ALGOL 60 program that solves the task and can be compiled by the implementation described above. Reply with the whole program in a single fenced code block that starts with ```algol and ends with ```.
````


## Repair round 2: rejected by MARST

**Quick review.** *What it is:* 70 lines, 0 procedures; no generic summation by name detected. *Main pitfalls:* 72 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:4: error: invalid character '_'`); identifiers used without a declaration in scope (`prog.alg:69: error: identifier 'realproceduresumproc' not declared (see line 7)`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:58: error: invalid start of program or precompiled procedure`); borrowed from other languages: C comments `//` `/* */`, underscores in identifiers.

File: [repair02.alg](D_feedback-s01/repair02.alg)

```algol
begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer cur_i;
    real sum1, sum2, sum3, sum4;

    realprocedure sumproc(lower, upper, summand);
    value lower, upper;
    realprocedure summand;
    begin
        integer i;
        real sum;
        sum := 0.0;
        for i := lower step 1 until upper do
            sum := sum + summand(i);
        sumproc := sum;
    end;

    realprocedure sum_i2(i);
    value i;
    begin
        sum_i2 := i * i;
    end;

    realprocedure sum_1_over_k(k);
    value k;
    begin
        sum_1_over_k := 1.0 / k;
    end;

    realprocedure inner_summand(j);
    value j;
    begin
        inner_summand := a[cur_i, j] * b[j, cur_i];
    end;

    realprocedure outer_summand(i);
    value i;
    begin
        cur_i := i;
        outer_summand := sumproc(1, 4, inner_summand);
    end;

    realprocedure sum_1_over_nplus1(n);
    value n;
    begin
        sum_1_over_nplus1 := 1.0 / (n * (n + 1));
    end;

    /* fill arrays */
    for i := 1 step 1 until 3 do
        begin
            for j := 1 step 1 until 4 do
                begin
                    a[i, j] := i + j;
                    b[j, i] := j - i;
                end;
        end;

    sum1 := sumproc(1, 10, sum_i2);
    sum2 := sumproc(1, 100, sum_1_over_k);
    sum3 := sumproc(1, 3, outer_summand);
    sum4 := sumproc(1, 50, sum_1_over_nplus1);

    outreal(1, sum1); outstring(1, "\n");
    outreal(1, sum2); outstring(1, "\n");
    outreal(1, sum3); outstring(1, "\n");
    outreal(1, sum4); outstring(1, "\n");
end
```

MARST messages:

```
prog.alg:4: error: invalid character '_'
prog.alg:8: error: invalid use of delimiter 'value'
prog.alg:17: warning: unlabelled dummy statement
prog.alg:19: error: invalid character '_'
prog.alg:20: error: invalid use of delimiter 'value'
prog.alg:22: error: invalid character '_'
prog.alg:23: warning: unlabelled dummy statement
prog.alg:25: error: invalid character '_'
prog.alg:25: error: invalid character '_'
prog.alg:25: error: invalid character '_'
prog.alg:26: error: invalid use of delimiter 'value'
prog.alg:28: error: invalid character '_'
prog.alg:28: error: invalid character '_'
prog.alg:28: error: invalid character '_'
prog.alg:29: warning: unlabelled dummy statement
prog.alg:31: error: invalid character '_'
prog.alg:32: error: invalid use of delimiter 'value'
prog.alg:34: error: invalid character '_'
prog.alg:34: error: invalid character '_'
prog.alg:34: error: invalid character '_'
prog.alg:35: warning: unlabelled dummy statement
prog.alg:37: error: invalid character '_'
prog.alg:38: error: invalid use of delimiter 'value'
prog.alg:40: error: invalid character '_'
prog.alg:41: error: invalid character '_'
[... 81 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer cur_i;
    real sum1, sum2, sum3, sum4;

    realprocedure sumproc(lower, upper, summand);
    value lower, upper;
    realprocedure summand;
    begin
        integer i;
        real sum;
        sum := 0.0;
        for i := lower step 1 until upper do
            sum := sum + summand(i);
        sumproc := sum;
    end;

    realprocedure sum_i2(i);
    value i;
    begin
        sum_i2 := i * i;
    end;

    realprocedure sum_1_over_k(k);
    value k;
    begin
        sum_1_over_k := 1.0 / k;
    end;

    realprocedure inner_summand(j);
    value j;
    begin
        inner_summand := a[cur_i, j] * b[j, cur_i];
    end;

    realprocedure outer_summand(i);
    value i;
    begin
        cur_i := i;
        outer_summand := sumproc(1, 4, inner_summand);
    end;

    realprocedure sum_1_over_nplus1(n);
    value n;
    begin
        sum_1_over_nplus1 := 1.0 / (n * (n + 1));
    end;

    /* fill arrays */
    for i := 1 step 1 until 3 do
        begin
            for j := 1 step 1 until 4 do
                begin
                    a[i, j] := i + j;
                    b[j, i] := j - i;
                end;
        end;

    sum1 := sumproc(1, 10, sum_i2);
    sum2 := sumproc(1, 100, sum_1_over_k);
    sum3 := sumproc(1, 3, outer_summand);
    sum4 := sumproc(1, 50, sum_1_over_nplus1);

    outreal(1, sum1); outstring(1, "\n");
    outreal(1, sum2); outstring(1, "\n");
    outreal(1, sum3); outstring(1, "\n");
    outreal(1, sum4); outstring(1, "\n");
end
```
````

</details>

### Repair message sent to the model before round 3

(Rebuilt with the harness's own `feedback_message` from the stored logs.)

````
The program did not compile. Compiler messages:
```
t
prog.alg:50: error: invalid use of delimiter '/'
prog.alg:57: warning: unlabelled dummy statement
prog.alg:58: warning: semicolon found after program
prog.alg:58: error: invalid start of program or precompiled procedure
prog.alg:60: error: invalid start of program or precompiled procedure
prog.alg:60: error: invalid character '_'
prog.alg:61: error: invalid start of program or precompiled procedure
prog.alg:61: error: invalid character '_'
prog.alg:61: error: invalid character '_'
prog.alg:61: error: invalid character '_'
prog.alg:62: error: invalid start of program or precompiled procedure
prog.alg:62: error: invalid character '_'
prog.alg:63: error: invalid start of program or precompiled procedure
prog.alg:63: error: invalid character '_'
prog.alg:63: error: invalid character '_'
prog.alg:63: error: invalid character '_'
prog.alg:65: error: invalid start of program or precompiled procedure
prog.alg:65: error: invalid start of program or precompiled procedure
prog.alg:66: error: invalid start of program or precompiled procedure
prog.alg:66: error: invalid start of program or precompiled procedure
prog.alg:67: error: invalid start of program or precompiled procedure
prog.alg:67: error: invalid start of program or precompiled procedure
prog.alg:68: error: invalid start of program or precompiled procedure
prog.alg:68: error: invalid start of program or precompiled procedure
prog.alg:69: error: invalid start of program or precompiled procedure
prog.alg:69: error: identifier 'realproceduresumproc' not declared (see line 7)
prog.alg:69: error: identifier 'lower' not declared (see line 7)
prog.alg:69: error: identifier 'upper' not declared (see line 7)
prog.alg:69: error: identifier 'summand' not declared (see line 7)
prog.alg:69: error: identifier 'realproceduresummand' not declared (see line 9)
prog.alg:69: error: identifier 'sumproc' not declared (see line 16)
prog.alg:69: error: identifier 'realproceduresumi2' not declared (see line 19)
prog.alg:69: error: identifier 'i' not declared (see line 19)
prog.alg:69: error: identifier 'sumi2' not declared (see line 22)
prog.alg:69: error: identifier 'realproceduresum1overk' not declared (see line 25)
prog.alg:69: error: identifier 'k' not declared (see line 25)
prog.alg:69: error: identifier 'sum1overk' not declared (see line 28)
prog.alg:69: error: identifier 'realprocedureinnersummand' not declared (see line 31)
prog.alg:69: error: identifier 'j' not declared (see line 31)
prog.alg:69: error: identifier 'innersummand' not declared (see line 34)
prog.alg:69: error: identifier 'realprocedureoutersummand' not declared (see line 37)
prog.alg:69: error: identifier 'outersummand' not declared (see line 41)
prog.alg:69: error: identifier 'realproceduresum1overnplus1' not declared (see line 44)
prog.alg:69: error: identifier 'n' not declared (see line 44)
prog.alg:69: error: identifier 'sum1overnplus1' not declared (see line 47)
prog.alg:69: error: 72 errors detected on the first pass; translation terminated
```
Fix the program. Write a complete ALGOL 60 program that solves the task and can be compiled by the implementation described above. Reply with the whole program in a single fenced code block that starts with ```algol and ends with ```.
````


## Repair round 3: rejected by MARST

**Quick review.** *What it is:* 70 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device). *Main pitfalls:* 67 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:4: error: invalid character '_'`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:8: error: specification part precedes value part`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:58: error: invalid start of program or precompiled procedure`); borrowed from other languages: C comments `//` `/* */`, underscores in identifiers.

File: [repair03.alg](D_feedback-s01/repair03.alg)

```algol
begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer cur_i;
    real sum1, sum2, sum3, sum4;

    real procedure sumproc(lower, upper, summand);
    integer lower, upper; value lower, upper;
    real procedure summand;
    begin
        integer i;
        real sum;
        sum := 0.0;
        for i := lower step 1 until upper do
            sum := sum + summand(i);
        sumproc := sum;
    end;

    real procedure sum_i2(i);
    integer i; value i;
    begin
        sum_i2 := i * i;
    end;

    real procedure sum_1_over_k(k);
    integer k; value k;
    begin
        sum_1_over_k := 1.0 / k;
    end;

    real procedure inner_summand(j);
    integer j; value j;
    begin
        inner_summand := a[cur_i, j] * b[j, cur_i];
    end;

    real procedure outer_summand(i);
    integer i; value i;
    begin
        cur_i := i;
        outer_summand := sumproc(1, 4, inner_summand);
    end;

    real procedure sum_1_over_nplus1(n);
    integer n; value n;
    begin
        sum_1_over_nplus1 := 1.0 / (n * (n + 1));
    end;

    /* fill arrays */
    for i := 1 step 1 until 3 do
        begin
            for j := 1 step 1 until 4 do
                begin
                    a[i, j] := i + j;
                    b[j, i] := j - i;
                end;
        end;

    sum1 := sumproc(1, 10, sum_i2);
    sum2 := sumproc(1, 100, sum_1_over_k);
    sum3 := sumproc(1, 3, outer_summand);
    sum4 := sumproc(1, 50, sum_1_over_nplus1);

    outreal(1, sum1); outstring(1, "\n");
    outreal(1, sum2); outstring(1, "\n");
    outreal(1, sum3); outstring(1, "\n");
    outreal(1, sum4); outstring(1, "\n");
end
```

MARST messages:

```
prog.alg:4: error: invalid character '_'
prog.alg:8: error: specification part precedes value part
prog.alg:11: error: formal parameter 'lower' not specified
prog.alg:11: error: formal parameter 'upper' not specified
prog.alg:11: error: specification part of procedure 'sumproc' incomplete
prog.alg:17: warning: unlabelled dummy statement
prog.alg:19: error: invalid character '_'
prog.alg:20: error: specification part precedes value part
prog.alg:22: error: formal parameter 'i' not specified
prog.alg:22: error: specification part of procedure 'sumi2' incomplete
prog.alg:22: error: invalid character '_'
prog.alg:23: warning: unlabelled dummy statement
prog.alg:25: error: invalid character '_'
prog.alg:25: error: invalid character '_'
prog.alg:25: error: invalid character '_'
prog.alg:26: error: specification part precedes value part
prog.alg:28: error: formal parameter 'k' not specified
prog.alg:28: error: specification part of procedure 'sum1overk' incomplete
prog.alg:28: error: invalid character '_'
prog.alg:28: error: invalid character '_'
prog.alg:28: error: invalid character '_'
prog.alg:29: warning: unlabelled dummy statement
prog.alg:31: error: invalid character '_'
prog.alg:32: error: specification part precedes value part
prog.alg:34: error: formal parameter 'j' not specified
[... 76 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer cur_i;
    real sum1, sum2, sum3, sum4;

    real procedure sumproc(lower, upper, summand);
    integer lower, upper; value lower, upper;
    real procedure summand;
    begin
        integer i;
        real sum;
        sum := 0.0;
        for i := lower step 1 until upper do
            sum := sum + summand(i);
        sumproc := sum;
    end;

    real procedure sum_i2(i);
    integer i; value i;
    begin
        sum_i2 := i * i;
    end;

    real procedure sum_1_over_k(k);
    integer k; value k;
    begin
        sum_1_over_k := 1.0 / k;
    end;

    real procedure inner_summand(j);
    integer j; value j;
    begin
        inner_summand := a[cur_i, j] * b[j, cur_i];
    end;

    real procedure outer_summand(i);
    integer i; value i;
    begin
        cur_i := i;
        outer_summand := sumproc(1, 4, inner_summand);
    end;

    real procedure sum_1_over_nplus1(n);
    integer n; value n;
    begin
        sum_1_over_nplus1 := 1.0 / (n * (n + 1));
    end;

    /* fill arrays */
    for i := 1 step 1 until 3 do
        begin
            for j := 1 step 1 until 4 do
                begin
                    a[i, j] := i + j;
                    b[j, i] := j - i;
                end;
        end;

    sum1 := sumproc(1, 10, sum_i2);
    sum2 := sumproc(1, 100, sum_1_over_k);
    sum3 := sumproc(1, 3, outer_summand);
    sum4 := sumproc(1, 50, sum_1_over_nplus1);

    outreal(1, sum1); outstring(1, "\n");
    outreal(1, sum2); outstring(1, "\n");
    outreal(1, sum3); outstring(1, "\n");
    outreal(1, sum4); outstring(1, "\n");
end
```
````

</details>
