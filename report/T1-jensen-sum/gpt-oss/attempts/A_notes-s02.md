# T1 Jensen sum · gpt-oss:latest · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** rejected by MARST · time 3.0 min · 5,430 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 2017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 88 lines, 9 procedures; no generic summation by name detected. *Main pitfalls:* 48 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:64: error: invalid start of program or precompiled procedure`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:4: error: missing semicolon after type declaration`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:8: error: missing semicolon after specification`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `for … to …` loops, Pascal `end.`, `end if` / `end for` closers.

File: [answer.alg](A_notes-s02/answer.alg)

```algol
begin
    integer i, j;
    real res, totalRes;
    own integer a[1:3,1:4];
    own integer b[1:4,1:3];

    procedure sum(fun, lower, upper, result);
        procedure fun(integer); real;
        integer lower, upper;
        real result;
        integer i;
    begin
        result := 0.0;
        for i := lower to upper do
            result := result + fun(i)
        end for
    end sum;

    procedure sq(integer i); real;
    begin
        sq := i*i
    end sq;

    procedure inv(integer k); real;
    begin
        inv := 1.0 / k
    end inv;

    procedure innerSum(j, res);
        integer j;
        real res;
        procedure temp(integer i); real;
        begin
            temp := a[i,j] * b[j,i]
        end temp;
    begin
        sum(temp, 1, 3, res)
    end innerSum;

    procedure jProc(integer j); real;
        real innerVal;
    begin
        innerSum(j, innerVal);
        jProc := innerVal
    end jProc;

    procedure outerSum(res);
        real res;
    begin
        sum(jProc, 1, 4, res)
    end outerSum;

    procedure f(integer n); real;
    begin
        f := 1.0 / (n * (n+1))
    end f;

    for i := 1 to 3 do
        for j := 1 to 4 do
            a[i,j] := i + j
        end for
    end for;

    for j := 1 to 4 do
        for i := 1 to 3 do
            b[j,i] := j - i
        end for
    end for;

    sum(sq, 1, 10, res);
    outinteger(1, entier(res));
    outstring(1, "\n");

    sum(inv, 1, 100, res);
    outreal(1, res);
    outstring(1, "\n");

    outerSum(totalRes);
    outinteger(1, entier(totalRes));
    outstring(1, "\n");

    sum(f, 1, 50, res);
    outreal(1, res);
    outstring(1, "\n");

    stop
end.
```

MARST messages:

```
prog.alg:4: error: missing semicolon after type declaration
prog.alg:5: error: missing semicolon after type declaration
prog.alg:8: error: missing semicolon after specification
prog.alg:9: error: missing formal parameter identifier
prog.alg:11: error: identifier 'i' missing from formal parameter list
prog.alg:16: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:17: error: missing semicolon after procedure declaration
prog.alg:19: error: missing formal parameter identifier
prog.alg:19: error: missing right parenthesis after formal parameter list
prog.alg:19: error: missing semicolon after formal parameter part
prog.alg:20: error: missing formal parameter identifier
prog.alg:24: error: missing formal parameter identifier
prog.alg:24: error: missing right parenthesis after formal parameter list
prog.alg:24: error: missing semicolon after formal parameter part
prog.alg:25: error: missing formal parameter identifier
prog.alg:32: error: identifier 'temp' missing from formal parameter list
prog.alg:32: error: missing semicolon after specification
prog.alg:33: error: missing formal parameter identifier
prog.alg:40: error: declarator 'procedure' in invalid position
prog.alg:40: error: declarator 'real' in invalid position
prog.alg:41: error: declarator 'real' in invalid position
prog.alg:47: error: declarator 'procedure' in invalid position
prog.alg:48: error: declarator 'real' in invalid position
prog.alg:53: error: declarator 'procedure' in invalid position
prog.alg:53: error: declarator 'real' in invalid position
[... 56 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
    integer i, j;
    real res, totalRes;
    own integer a[1:3,1:4];
    own integer b[1:4,1:3];

    procedure sum(fun, lower, upper, result);
        procedure fun(integer); real;
        integer lower, upper;
        real result;
        integer i;
    begin
        result := 0.0;
        for i := lower to upper do
            result := result + fun(i)
        end for
    end sum;

    procedure sq(integer i); real;
    begin
        sq := i*i
    end sq;

    procedure inv(integer k); real;
    begin
        inv := 1.0 / k
    end inv;

    procedure innerSum(j, res);
        integer j;
        real res;
        procedure temp(integer i); real;
        begin
            temp := a[i,j] * b[j,i]
        end temp;
    begin
        sum(temp, 1, 3, res)
    end innerSum;

    procedure jProc(integer j); real;
        real innerVal;
    begin
        innerSum(j, innerVal);
        jProc := innerVal
    end jProc;

    procedure outerSum(res);
        real res;
    begin
        sum(jProc, 1, 4, res)
    end outerSum;

    procedure f(integer n); real;
    begin
        f := 1.0 / (n * (n+1))
    end f;

    for i := 1 to 3 do
        for j := 1 to 4 do
            a[i,j] := i + j
        end for
    end for;

    for j := 1 to 4 do
        for i := 1 to 3 do
            b[j,i] := j - i
        end for
    end for;

    sum(sq, 1, 10, res);
    outinteger(1, entier(res));
    outstring(1, "\n");

    sum(inv, 1, 100, res);
    outreal(1, res);
    outstring(1, "\n");

    outerSum(totalRes);
    outinteger(1, entier(totalRes));
    outstring(1, "\n");

    sum(f, 1, 50, res);
    outreal(1, res);
    outstring(1, "\n");

    stop
end.
```
````

</details>
