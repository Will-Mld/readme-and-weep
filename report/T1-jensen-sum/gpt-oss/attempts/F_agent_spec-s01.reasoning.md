# Reasoning of gpt-oss:latest · F_agent_spec · T1 · sample 1

The model's thinking, as returned by Ollama, unedited.

## Turn 1

We need to write an Algol 60 program that implements a general-purpose summation procedure. Then compute results.

Implementation notes: Basic syntax uses lower-case words, identifiers are case-sensitive, etc.

Need to write program in Algol 60 language with MARST translation. Must use proper syntax.

We need to write a procedure 'summation' that takes as arguments: lower bound, upper bound, and summand expression? The expression will involve index variable. The procedure must evaluate expression for each index value and sum. Since Algol 60 does not have higher-order functions, we can implement as a procedure that takes the index variable name? We could implement a procedure that takes lower, upper, and a summand procedure that takes the index as input and returns value. But we can't pass a procedure as argument? Actually we can: procedures can be arguments.

Simpler: We can write a procedure sum_i(lower, upper, expression) where expression is given as a procedure that takes the index variable? In Algol 60, procedures can be passed as parameters. Example: we can define procedure sum_i(a,b,func) where func is a procedure of one integer argument returning integer or real. But the spec may require procedure parameter type declarations. We'll need to declare type of the procedure parameter: either integer procedure or real procedure? The summation result type must match the type of summand: either integer or real. We could use a generic by using a type in procedure declaration? But Algol 60 is not generic; we need two separate summation procedures for integer and real or use a real procedure and cast? For integer summation we can use integer procedure that returns integer. But sum of 1/k and 1/(n(n+1)) are real sums. We can use real procedure.

Simplify: Write two procedures: sum_int(lower, upper, func) returns integer; sum_real(lower, upper, func) returns real. But requirement: "Write ONE general-purpose summation procedure" suggests a single procedure that works for arbitrary summand, presumably via procedure parameter. But could use overloading? Not possible. But maybe we can design a procedure that takes the summand expression directly as part of procedure call? For example, we can write a procedure 'sum' that takes lower, upper, expression. In Algol 60, we cannot pass an expression as a parameter, only identifiers or procedure names. So we need a procedure parameter.

Thus we can create a procedure sum(lower, upper, summand) where summand is a procedure of one integer returning real. For integer sum, we can pass summand as a real returning procedure but sum procedure expects real? That would return real sum. But integer sum can be computed as real then cast to integer? Not great.

Alternatively, we can write a procedure 'sum' that takes lower, upper, and a boolean that indicates integer or real? Not necessary.

Let's design sum_real(lower, upper, summand_procedure) returning real. We'll also define sum_int that returns integer but internally convert to real and cast? Or we can treat integer sums as real sums but convert final to integer using floor? But the first sum of i*i for i from 1 to 10 results in integer 385, but if we compute as real sum and print using outreal? It will print as real (e.g., 385.0). Requirement says "Print the four results in this order, one per line. Print only the numbers, no other text." They don't specify integer vs real formatting; we can output integer as real or as integer. Let's aim to print integers as integer using outinteger. For real sums, use outreal.

Thus we can create two procedures: sum_int and sum_real.

But the requirement "Write ONE general-purpose summation procedure" might be interpreted that we write a procedure that can be used for both integer and real summations; we can call it for each case. Since Algol 60 is static typed, we cannot have one procedure that returns either integer or real. But we can overload using type-specific procedure names? Not necessary. The requirement might allow two separate procedures if they share common code or are the same? But it says "ONE general-purpose summation procedure" - maybe they expect a single procedure that works for arbitrary summand, but using generic type. However Algol 60 doesn't support generics. We might circumvent by using 'real' summand for all sums and cast integer results as real. Then we just output real numbers with no decimal for integer sums? But outreal prints with 12 significant digits maybe. For integer 385, outreal would print "385". That's okay. But outreal will produce something like "385.0"? Implementation: outreal writes number to 12 significant digits, maybe prints "385.0". But still acceptable? They didn't specify formatting, but they said "Print only the numbers". So 385.0 vs 385 may be accepted? Might be okay.

Better to use outreal for all sums. That means we only need sum_real procedure.

For sum of 1/k from 1 to 100, 1/(n(n+1)) from 1 to 50: all real. For i*i sum, we can still compute as real and output. That is acceptable.

Thus implement sum_real(lower, upper, summand_proc) where summand_proc is a procedure that takes integer index i and returns real. We'll need to declare summand_proc type as real procedure of one integer argument: "real procedure". We'll need to pass the procedure name as argument. The call syntax: sum_real(1,10, function1) maybe. In Algol 60, to pass a procedure as argument, you pass the identifier of the procedure. The formal parameter list: "(<integer> lower, <integer> upper, <real procedure> f)"? Actually formal parameter list syntax: <formal parameter list> ::= <formal parameter> | <formal parameter list> <parameter delimiter> <formal parameter> . Each formal parameter: <identifier>. The type of procedure parameter is declared in <specifier> list in procedure heading? Wait: In procedure declaration syntax, specification part includes <specifier> <identifier list> ; for parameters? Example from spec: procedure declaration: procedure <heading> <body>. The heading: <procedure identifier> <formal parameter part> ; <value part> <specification part>. In the specification part we can specify the types of formal parameters. Example: In example, they had: procedure Spur (a) Order: (n); value n; array a; integer n; etc. So to specify that a formal parameter is a procedure, we use specifier "procedure" or "real procedure" etc. The specifier is <specifier> ::= string | type | array | type array | label | switch | procedure | type procedure. So for real procedure, we use "real procedure" specifier. So to declare summand as real procedure, we can include in specification part: "real procedure f;".

Thus sum_real procedure heading would be:

```
procedure sum_real (lower, upper, f) ;
    value lower, upper ;
    real procedure f ;
```

But we also need to declare local variables: sum variable.

Actually we might declare sum as real local variable. We'll use "real sum" local variable.

But the specification part is optional for value part? In this case we are not passing values; we are passing procedure by reference? Wait: we need to specify the formal parameter 'f' as a procedure; but we also need to pass lower and upper as integer arguments? They can be value parameters. So we need to include value lower, upper in specification part. So heading:

```
procedure sum_real (lower, upper, f) ;
    value lower, upper ;
    real procedure f ;
```

Then in body we need to compute sum.

Now, we need to be able to define functions to pass as argument. For summand expression, we can define procedures:

- sum_i2: procedure (i) real: returns i * i (as real). But i * i would be integer, but we can convert to real. We can compute as real: i * i (integer multiplication). In Algol 60, integer * integer returns integer. But we can convert to real by calling "real(i)"? Not built-in. But we can cast by using real conversion: "i" is integer; if we treat sum variable as real and add integer expression, the result might be integer? But sum is real, so the assignment "sum := sum + i * i" will convert i*i to real? In Algol 60, arithmetic operations between real and integer produce real? Actually the spec: addition of real and integer: result is real. So it's fine.

Thus we can write summand procedures returning real, but they can compute integer expressions.

For real sum of 1/k, we need procedure that returns 1.0/k. That's fine.

For double sum over i and j: we need nested calls to summation procedure. But we also need arrays a and b defined. We'll need to compute sum_i_j = sum_i(1,3, function over i that sums over j). That is, for each i, compute sum over j of a[i,j] * b[j,i] and add to overall sum.

But the requirement: "with the summation procedure called twice, one call nested inside the other". That suggests: sum_{i=1}^3 sum_{j=1}^4 a[i,j] * b[j,i] = call sum_real for j within the call for i.

We need to implement array a[1:3,1:4], b[1:4,1:3], fill them as given. Then compute nested sums.

Thus we need to define two summand procedures:

- sum_i2: takes i integer, returns real i * i
- sum_1_over_k: takes k, returns 1.0/k
- sum_over_j: takes j, returns a[i,j] * b[j,i] but needs to know i. We can't pass i as argument because the procedure is called with j as index; we need to refer to outer i variable. In Algol 60, we can have a nested procedure that accesses outer variables? Are nested procedure definitions allowed? We can define a procedure inside another procedure; they may access the outer's variables. According to Algol 60, yes nested procedures are allowed. But the spec says procedures may be defined inside a block. In our main program, we can define a procedure sum_j (j) real: returns a[i,j] * b[j,i], where i is an outer variable defined as parameter to the outer summation. But we can't pass i as formal parameter to sum_j; we can use the fact that sum_j is defined within the context of i? But to call sum_j inside the summand for i, we would need to define a local procedure inside the outer procedure? Might be complicated.

Simpler: Write a procedure sum_real_i_j that takes i and returns sum over j. That would require an inner loop or inner summation procedure call. But requirement is to use the summation procedure called twice, one nested inside the other. That is, outer summation over i, and inner summation over j using summation procedure. So we can define:

- sum_j (j, i) procedure that returns a[i,j] * b[j,i] ??? Wait we need a summation procedure that takes lower, upper, summand. For inner sum, we need a summand procedure that uses j. But we also need to provide the current i. We can use an outer variable i that is accessible to the inner procedure if defined inside an outer procedure that encloses both summation calls. Eg:

```
procedure sum_i_j();
begin
    integer i;
    real total_sum;
    ...
    total_sum := sum_real(1,3,
        procedure (j) real
            begin
                return a[i,j] * b[j,i];
            end
    );
end
```

But Algol 60 syntax may not allow inline procedure definitions as arguments. It might allow procedure argument by passing procedure identifier. So we would need to define a procedure with name, maybe sum_j_of_i, that uses i variable from outer scope. That is, we can define sum_j_of_i(j) returning a[i,j] * b[j,i] where i is a variable defined in outer scope and captured. But Algol 60 doesn't have closures; procedure parameters are static. If i is a variable defined in the outer procedure, the inner procedure can refer to it if declared in the same block. But we need to pass inner procedure as argument to sum_real. Since sum_j_of_i uses i from outer block, it will have static scope, which is fine. But the procedure sum_j_of_i must be defined before it's passed.

Thus we can define:

```
procedure sum_j_of_i(j);
    real
begin
    sum_j_of_i := a[i,j] * b[j,i];
end
```

But we need to define i variable as global or in a block. We'll need a block where we declare i as integer local variable, and arrays a and b as global? We can declare arrays as global at program level. Then define a procedure sum_j_of_i that uses i. But to compute total sum, we will need a loop over i that updates i and calls sum_real(1,4,sum_j_of_i). However, we also need to pass i to sum_j_of_i; since sum_j_of_i uses i variable, which will change in loop. This is fine because sum_j_of_i will read current value of i when called.

But there is complication: Algol 60 procedures cannot be passed as parameters if they are defined in outer block? I think yes, they can be passed as parameters by name. The formal parameter type in the calling procedure must be "real procedure". The procedure passed must have correct signature. It can be defined in same block or outer block; as long as accessible.

So approach:

- Program block with arrays a[1:3,1:4], b[1:4,1:3] defined globally.

- At program start, fill arrays: we need loops to fill.

- We'll define a procedure sum_real(lower, upper, f). Implementation: real sum; integer i; sum := 0; for i := lower step 1 until upper do sum := sum + f(i); return sum.

But note: The summation procedure must itself call the summand procedure for each i. That means the procedure must accept f as a formal parameter. But inside sum_real we need to call f(i). The syntax for calling a procedure that returns a real: f(i). And assign to sum. That is correct.

Now we need to define the summand procedures: sum_i2_proc(i) returns i * i; sum_1_over_k_proc(k) returns 1.0 / k; sum_1_over_n_plus1_proc(n) returns 1.0 / (n * (n + 1)). For the nested double sum, we need a procedure that given j returns a[i,j] * b[j,i], using i from outer block.

Thus define:

```
real procedure sum_i2(i);
begin
    sum_i2 := i * i;
end
```

However, i * i yields integer, but assignment to real variable will convert.

Similarly for 1/k, we need to ensure division yields real. Use 1.0/k? In Algol 60, integer division by integer with "/" gives real? The spec says "/" operator returns real result. If both operands are integer, the result is real. So 1 / k where k integer yields real. So 1/k is fine. But if we use integer literal 1, it's integer. So 1 / k returns real. Good.

So define:

```
real procedure sum_1_over_k(k);
begin
    sum_1_over_k := 1 / k;
end
```

Similarly for 1/(n*(n+1)):

```
real procedure sum_1_over_n_plus1(n);
begin
    sum_1_over_n_plus1 := 1 / (n * (n + 1));
end
```

Now for nested double sum:

- We'll define a procedure sum_j_of_i(j) that uses i variable from outer block.

Define a block with i variable and arrays a, b globally.

But we need to call sum_real(1,4, sum_j_of_i) for each i. So inside a loop over i from 1 to 3, we call sum_real(1,4,sum_j_of_i) and add to total_sum.

Implementation:

```
real total_sum;
integer i;
total_sum := 0;
for i := 1 step 1 until 3 do
    total_sum := total_sum + sum_real(1,4, sum_j_of_i);
```

This uses sum_real procedure.

Define sum_j_of_i:

```
real procedure sum_j_of_i(j);
begin
    sum_j_of_i := a[i,j] * b[j,i];
end
```

Because a and b are global arrays.

We need to declare sum_j_of_i procedure earlier before we use it in loop? We can declare it before the loop. It uses i which will be defined later. But the procedure can be defined before i is declared? We can declare it after i? But sum_j_of_i refers to i, which must be declared in an enclosing block that contains the procedure definition. In Algol 60, procedure definitions can be in a block, and they can refer to variables declared earlier in the same block or in outer blocks. So we can define sum_j_of_i inside a block that contains i variable.

Simpler: We'll create a block that contains:

```
begin
    integer i;
    real total_sum;
    ...
    procedure sum_j_of_i(j);
        real
    begin
        sum_j_of_i := a[i,j] * b[j,i];
    end
    ...
    for i := 1 step 1 until 3 do
        total_sum := total_sum + sum_real(1,4, sum_j_of_i);
    outreal(1, total_sum);
end
```

But we also need to define arrays a and b globally before main block. Use "array a[1:3,1:4]; array b[1:4,1:3];" Actually syntax: "array a[1:3,1:4];" from report: array declaration: "array a[1:3,1:4];" but in spec, array declaration is: "array" followed by <array list>. Eg "array a[1:3,1:4];" but need to include type? If no type, defaults to real? Wait array declaration syntax: <array declaration> ::= "array" <array list> | <local or own type> "array" <array list>. So if we just write "array a[1:3,1:4];" that declares real array? Actually default type is real. So a and b would be real arrays. But we need integer arrays. We can specify "integer array a[1:3,1:4];" but the syntax requires "integer array a[1:3,1:4];". However spec says local or own type can be preceding "array". So we can write "integer array a[1:3,1:4];". But need to check that syntax: "<local or own type> <type> array"? Wait: In syntax: <local or own type> ::= <type> | "own" <type>. So for integer array we can write "integer array a[1:3,1:4];". Yes.

Thus global declarations:

```
integer array a[1:3,1:4];
integer array b[1:4,1:3];
```

But we also need to fill arrays with values. We'll need loops:

```
for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
        a[i,j] := i + j;
```

Similarly for b:

```
for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
        b[j,i] := j - i;
```

Note: variable names can't be reused across loops? We can use same i and j variable names but separate loops, but we need to avoid conflicting. Since loops reuse same identifiers, but scopes are block-level, so it's okay.

We'll need to define loops inside program. Let's structure program:

```
begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    
    integer i, j;
    
    ! Fill arrays
    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
            a[i,j] := i + j;
    for j := 1 step 1 until 4 do
        for i := 1 step 1 until 3 do
            b[j,i] := j - i;
    
    ! Define summation procedure
    real procedure sum_real(lower, upper, f);
        integer lower, upper, k;
        real f;  (Wait: formal parameter f is a procedure, not a real)
    end
```

Wait, need to declare f as real procedure in specification part. So we should write:

```
procedure sum_real (lower, upper, f);
    value lower, upper;
    real procedure f;
```

But the procedure sum_real must return a real. So we need to include a return value: in Algol 60, procedures return a value by assigning to the procedure name. So inside body, we compute sum and set sum_real := sum.

Thus:

```
procedure sum_real (lower, upper, f);
    value lower, upper;
    real procedure f;
    real sum;
    integer k;
begin
    sum := 0.0;
    for k := lower step 1 until upper do
        sum := sum + f(k);
    sum_real := sum;
end
```

Now define summand procedures:

```
procedure sum_i2(i);
    real sum_i2;
begin
    sum_i2 := i * i;
end

procedure sum_1_over_k(k);
    real sum_1_over_k;
begin
    sum_1_over_k := 1 / k;
end

procedure sum_1_over_n_plus1(n);
    real sum_1_over_n_plus1;
begin
    sum_1_over_n_plus1 := 1 / (n * (n + 1));
end
```

But we need to name them differently: e.g., sum_i2_proc, sum_1_over_k_proc, sum_1_over_n_plus1_proc.

Now we need to compute sums:

1. Sum i*i from 1 to 10: call sum_real(1,10,sum_i2_proc); output with outreal? Use outreal(1, result). This prints a space after number. Should we print newline? Use outchar maybe? But we can print using outreal then outchar with newline? outreal prints space; outterminator prints space; outstring can print newline. We can use outstring(1,"\n") after each output.

Simpler: Use outreal and then outchar with "\n"? But outreal prints number and space. We can then use outchar to print newline. But outchar expects a string and an index? Wait: outchar(channel, s, i) writes the i-th character of string s. That's not convenient for newline. Use outstring(channel, s) writes string s. So we can use outstring(1,"\n") to output newline. But we need to ensure string syntax: string in ALGOL 60 is `"..."`. So we write `outstring(1,"\n")`. But the string must be a proper string: It cannot include `\n` because that is a two-character sequence: backslash and n. But the spec says C-style escape sequences are used inside strings. So we can write `"\n"` to represent newline. Yes.

Thus after each output, we output a newline.

But we might also combine printing and newline by using outstring(1,"\n") after each outreal.

Let's test quickly by writing a small program to compute simple sum and print.

But we cannot compile now; let's reason.

We also need to compute nested sum.

Define sum_j_of_i procedure as described:

```
procedure sum_j_of_i(j);
    real sum_j_of_i;
begin
    sum_j_of_i := a[i,j] * b[j,i];
end
```

But sum_j_of_i refers to i variable; i must be declared in the block containing this procedure and used in loop. We'll place the procedure inside a block with i variable and then loop over i.

So inside program we can write:

```
integer i, j;
real total_sum;
! fill arrays ...

! compute nested sum
begin
    integer i;
    real total_sum;
    ! define procedure sum_j_of_i
    procedure sum_j_of_i(j);
        real sum_j_of_i;
    begin
        sum_j_of_i := a[i,j] * b[j,i];
    end
    total_sum := 0.0;
    for i := 1 step 1 until 3 do
        total_sum := total_sum + sum_real(1,4, sum_j_of_i);
    outreal(1, total_sum); outstring(1,"\n");
end
```

However, we also need to define sum_j_of_i inside block that contains i. Since i is declared inside that block, sum_j_of_i can access it. Good.

But we need to declare i again? We already declared i earlier for filling arrays; we can reuse same variable but inside new block it's okay. The variable names are reused.

We also need to declare sum_j_of_i before it's called; inside block, we define it before loop.

Now we need to compute sum of 1/(n*(n+1)) from 1 to 50. Use sum_real(1,50,sum_1_over_n_plus1_proc). Output.

So overall program:

```
begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];

    integer i, j;
    ! fill arrays
    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
            a[i,j] := i + j;
    for j := 1 step 1 until 4 do
        for i := 1 step 1 until 3 do
            b[j,i] := j - i;

    ! define summation procedure
    procedure sum_real(lower, upper, f);
        value lower, upper;
        real procedure f;
        real sum;
        integer k;
    begin
        sum := 0.0;
        for k := lower step 1 until upper do
            sum := sum + f(k);
        sum_real := sum;
    end

    ! define summand procedures
    procedure sum_i2_proc(i);
        real sum_i2_proc;
    begin
        sum_i2_proc := i * i;
    end

    procedure sum_1_over_k_proc(k);
        real sum_1_over_k_proc;
    begin
        sum_1_over_k_proc := 1 / k;
    end

    procedure sum_1_over_n_plus1_proc(n);
        real sum_1_over_n_plus1_proc;
    begin
        sum_1_over_n_plus1_proc := 1 / (n * (n + 1));
    end

    ! Compute sum i*i 1..10
    outreal(1, sum_real(1,10,sum_i2_proc)); outstring(1,"\n");

    ! Compute sum 1/k 1..100
    outreal(1, sum_real(1,100,sum_1_over_k_proc)); outstring(1,"\n");

    ! Compute double sum nested
    begin
        integer i;
        real total_sum;
        ! define sum_j_of_i procedure
        procedure sum_j_of_i(j);
            real sum_j_of_i;
        begin
            sum_j_of_i := a[i,j] * b[j,i];
        end
        total_sum := 0.0;
        for i := 1 step 1 until 3 do
            total_sum := total_sum + sum_real(1,4,sum_j_of_i);
        outreal(1, total_sum); outstring(1,"\n");
    end

    ! Compute sum 1/(n*(n+1)) 1..50
    outreal(1, sum_real(1,50,sum_1_over_n_plus1_proc)); outstring(1,"\n");
end
```

Check syntax: For arrays, we need to declare as "integer array a[1:3,1:4];" but spec: "integer array a[1:3,1:4];" Yes. But we might need to include semicolon after declaration. In Algol 60, semicolons are used between declarations and statements. The program ends with 'end'. So we should put semicolons accordingly.

We need to ensure that the program is syntactically correct for MARST. Let's test by compiling via tool.

But we should note that MARST expects a program as a single file with newline at end. We'll produce final code.

Potential pitfalls: the syntax for specifying real procedure as formal parameter may need to be "real procedure f;" inside specification part. But we used 'value lower, upper;' then 'real procedure f;' inside procedure heading. That might be correct. In MARST syntax, the procedure heading is:

```
procedure sum_real (lower, upper, f) ;
    value lower, upper ;
    real procedure f ;
```

But we used no semicolon after the heading? Actually spec: procedure heading syntax: <procedure identifier> <formal parameter part> ; <value part> <specification part>. The semicolon after formal parameter part is required. So we need to write:

```
procedure sum_real(lower, upper, f) ;
    value lower, upper ;
    real procedure f ;
```

Similarly for other procedures: sum_i2_proc(i) ; no value part? For a procedure with no value part, we may not need semicolon after the parameter part? Wait, for procedure with no value part, we still need a semicolon after formal parameter part? In the grammar, after formal parameter part, there is a semicolon. Then value part (optional) then specification part (optional). So we should include a semicolon after formal parameter part. For sum_i2_proc, we can write:

```
procedure sum_i2_proc(i) ;
    real sum_i2_proc ;
```

But we may need to specify that the parameter i is value by default? In Algol 60, all parameters are by value unless specified? The spec: "value" part lists parameters passed by value. So if we don't include a value part, all parameters are by reference? Actually I think default is by value. Let's double-check: In Algol 60, all parameters are passed by value by default? The spec says "value part" indicates parameters passed by value. But I think it's the default. But let's check: Example earlier: procedure declarations like "procedure euler (fct,sum,eps,tim);" with no value part; then in heading they wrote "value eps,tim;" So parameters eps,tim are passed by value, others by name? Wait example: procedure euler (fct,sum,eps,tim); value eps,tim; That indicates that eps,tim are passed by value, others by name. So default is by name? But that seems contradictory to my earlier assumption. Actually reading earlier spec: In 5.4.2, they have: procedure euler (fct,sum,eps,tim); value eps,tim; So eps,tim passed by value; others by name (i.e., reference). So default is by name. So if we don't include a value part, all parameters are by name. For our summation procedures, we want lower and upper to be by value (they are used as bounds). We want f to be a procedure, passed by value? Well, passing a procedure by name doesn't make sense; but spec may treat procedure parameters as passed by name? But to pass procedure we need to specify it as 'real procedure f' in specification part. But we also need to specify 'value lower, upper' so that these are passed by value.

Thus for sum_real procedure, we need to include "value lower, upper;" before "real procedure f;". That indicates lower and upper are value, f is by name? But we want f as a procedure passed by reference or by name? In Algol 60, procedure parameters are passed by name by default, which is effectively a reference to the procedure. So that's fine.

Now for sum_i2_proc, its parameter i should be passed by value? It's an integer index. Since default is by name, but for a single integer it's fine if by name because we only read i and not modify? But to be safe, we can specify value i. Let's include: "value i;" in specification part.

Thus:

```
procedure sum_i2_proc(i) ;
    value i ;
    real sum_i2_proc ;
```

But we also need to declare sum_i2_proc as a procedure name, with return type? In Algol 60, the return type is defined by the specifier part: we wrote "real sum_i2_proc;" But we also need to declare the return type as real? In procedure heading, we can specify return type by having the procedure name in the specifier part? Wait: In procedure heading, the procedure name is part of the identifier list, not specifier. For a function returning real, we just declare procedure sum_i2_proc(i); then in body, we assign sum_i2_proc := ... ; The return type is inferred? In Algol 60, function result type is the type of the procedure name as defined by a type declaration? I think we need to specify the type of the return value via a type declaration of the procedure name. The specifier part may include "real" before the identifier. Actually spec: In procedure declaration, you have:

```
<procedure declaration> ::= procedure <procedure heading> <procedure body> | <type> procedure <procedure heading> <procedure body>
```

Where <type> is a type specifier preceding the procedure declaration if the procedure returns that type? Wait: In the example, they had "procedure euler (...)" no type preceding. But to return a real, they might use "real procedure euler(...)"? Actually in spec, for procedure that returns a value, you specify the type before the procedure keyword. For example:

```
real procedure sum_real(lower, upper, f);
```

But we didn't include type before procedure. In earlier specification for procedure declarations, they used "procedure euler (...)" no type. But in the example for "procedure euler (fct,sum,eps,tim); value eps,tim;" I think the procedure returns a value? In that example, they had "procedure euler (fct,sum,eps,tim);" without specifying a type before. But in the semantics, euler returns the sum? Actually euler is a function that returns sum? In the example, euler's body ends with "end euler". It seems they used procedure returning real? They didn't specify type. Wait but there is a concept of "procedure declaration" that can be either a "procedure" that doesn't return a value or a "real procedure" that returns a real. Let's examine the syntax:

From earlier: `<procedure declaration> ::= procedure <procedure heading> <procedure body> | <type> procedure <procedure heading> <procedure body>`

So if we want a procedure that returns a value of type X, we need to prefix the procedure declaration with `<type>`: e.g., `real procedure euler(...); ...`. In the examples, they wrote `procedure euler ...` but they did not specify a type. That might be a procedure that returns a value? Wait example earlier: `procedure euler (fct,sum,eps,tim); value eps,tim;` They might be using `procedure euler` as a procedure that returns a value, but they didn't need to specify type because the type is implied by the body? Actually not. Let's look at earlier spec for procedure declarations: they had two alternatives: `procedure <procedure heading> <procedure body>` and `<type> procedure <procedure heading> <procedure body>`. So the first variant (without type) is a procedure that does not return a value. The second variant (with type) is a function that returns a value of that type. So if we want a function returning real, we need to write `real procedure sum_real(...)` and then return value by assignment to sum_real. But we wrote `procedure sum_real...` without type; this would be a procedure that returns no value. That would not work for returning sum. So we need to write `real procedure sum_real(...)` to make it return real.

Similarly for sum_i2_proc etc. They need to return real. So we need to write `real procedure sum_i2_proc(i)`. Similarly for sum_1_over_k_proc, sum_1_over_n_plus1_proc.

Thus adjust:

```
real procedure sum_i2_proc(i) ;
    value i ;
    real sum_i2_proc ;
```

But the return type is real; the procedure name is sum_i2_proc; we assign sum_i2_proc := i * i; That's okay.

Now for sum_real, we need to write `real procedure sum_real(lower, upper, f); value lower, upper; real procedure f;`. Then body as before.

Now for sum_j_of_i procedure nested inside block: we need to define as `real procedure sum_j_of_i(j); real sum_j_of_i;` but we also need to specify value j? Not necessary but safe. We'll do "value j;". But j will be passed by value.

Also, note: In nested block we need to declare i variable as integer. Since i will be used as index for outer sum, we must declare i before we define sum_j_of_i or after? The procedure uses i, so i must be declared before the procedure definition. So we can do:

```
begin
    integer i;
    real total_sum;
    procedure sum_j_of_i(j) ;
        value j ;
        real sum_j_of_i ;
    begin
        sum_j_of_i := a[i,j] * b[j,i];
    end
    total_sum := 0.0;
    for i := 1 step 1 until 3 do
        total_sum := total_sum + sum_real(1,4,sum_j_of_i);
    outreal(1, total_sum); outstring(1,"\n");
end
```

Note: In the block we declare i first. Good.

Now we must ensure that the array declarations are valid: `integer array a[1:3,1:4];` I think syntax is `integer array a[1:3,1:4];`. Similarly `integer array b[1:4,1:3];`. Might need `array` after type? Wait spec: `<local or own type> ::= <type> | "own" <type>`. So we can write `integer array a[1:3,1:4];` Good.

Now we need to declare arrays before loops. Provide semicolons after each declaration.

Now we need to fill arrays:

```
for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
        a[i,j] := i + j;
```

But we need to use 'i' variable declared. We already declared integer i, j. So we can re-use.

Now, for b array fill:

```
for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
        b[j,i] := j - i;
```

But the loops use same i and j; that's fine.

Now, after array fill, we compute sums.

Let's test the program in MARST via compile_and_run. Let's produce the code and call compile_and_run.

## Turn 2

The compiler complains about many invalid tokens. Looks like we used comments with `!` but MARST does not support comments with `!`. Comments are defined by ; comment etc. We need to use semicolon comment.

We also used underscore in identifier names like sum_i2_proc; MARST may not allow underscore? Actually underscore may not be allowed as part of identifier; only letters, digits. Underscore is not a letter or digit, but it's not specified as allowed character. The spec says basic symbols: letter, digit, logical value, delimiter. Underscore is not a letter or digit; so underscore is not allowed in identifiers. So we must avoid underscores. Use names like sumi2proc.

Also we used `real procedure` but need to place type before procedure: `real procedure sum_real`. But we used `real procedure sum_real(lower, upper, f);`. That should be fine. However the errors mention "invalid use of delimiter 'value'" etc. Perhaps the syntax for procedure heading is wrong. We used:

```
real procedure sum_real(lower, upper, f);
    value lower, upper;
    real procedure f;
```

But maybe the syntax expects:

```
real procedure sum_real(lower, upper, f);
    value lower, upper;
    real procedure f;
```

But we might need to specify "value lower, upper;" before specifying the parameter types? Actually the grammar: <procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>. The <value part> lists parameters that are passed by value. The <specification part> lists type declarations for parameters, procedure parameters, etc.

Thus after the semicolon, we can have optional <value part> and optional <specification part>. In our code, we wrote:

```
real procedure sum_real(lower, upper, f);
    value lower, upper;
    real procedure f;
```

This seems correct: we have a semicolon after formal parameter part; then we start value part: "value lower, upper;" then specification part: "real procedure f;". But the compiler error says "invalid use of delimiter 'value'" and "declarator 'real' in invalid position". Maybe the syntax requires that the value part and specification part are written immediately after semicolon, without indentation? That should be fine.

But maybe we forgot a semicolon after "value lower, upper" line? We did: "value lower, upper;" yes.

But the compiler complaining indicates maybe we used "value lower, upper;" inside the body instead of heading? Wait: In the code we used:

```
real procedure sum_real(lower, upper, f);
    value lower, upper;
    real procedure f;
```

But in Algol 60, the procedure heading's specification part should be after the value part but before the body, but inside the same heading section. After that, we start body with 'begin'. Did we write 'begin'? We didn't include 'begin' after the heading; we directly wrote the body. In Algol 60, after the heading we write 'begin' (or not? The grammar for procedure declaration: 'procedure' heading <procedure body>. In the body, it could start with 'begin' or directly a statement. Many examples start with 'begin'. But it's optional? Let's see: The grammar: `<procedure body> ::= <statement> | <code>`. So body can be a statement or code. So we could omit 'begin' if we only have a simple statement. But we wrote multiple statements inside: sum := 0.0; for ...; sum_real := sum; So we need a block; we can use `begin` ... `end`. So we should write:

```
real procedure sum_real(lower, upper, f);
    value lower, upper;
    real procedure f;
begin
    sum := 0.0;
    for k := lower step 1 until upper do
        sum := sum + f(k);
    sum_real := sum;
end
```

We omitted 'begin', causing parse errors. So we need to add begin. Also maybe we need 'end' at the end. We had 'end' in our code but we omitted begin; that may cause error.

Also we used variable declarations inside body but not before begin? We need to declare local variables sum and k before the body? We used 'real sum;' and 'integer k;' inside body but outside any begin? That's wrong. Variables must be declared in a block head before the body. The correct structure:

```
real procedure sum_real(lower, upper, f);
    value lower, upper;
    real procedure f;
    real sum;
    integer k;
begin
    sum := 0.0;
    for k := lower step 1 until upper do
        sum := sum + f(k);
    sum_real := sum;
end
```

Yes, the local variable declarations go after specification part but before begin. So we need to put them before 'begin'.

Similarly for other procedures, we need to declare local variable for return value? For a function, we don't need to declare local variable sum_i2_proc? Wait we need to declare the return variable? The return variable is the procedure name itself. In the body we assign to sum_i2_proc. But we also need to declare any local variables used? Not needed. The procedure name acts as a variable; we don't need to declare it. However, we need to ensure that the procedure has return type real. We used 'real procedure sum_i2_proc(i);' This indicates that sum_i2_proc is a procedure returning real. The parameter i is by default by name, but we added 'value i;' but we need to place 'value i;' before the body. So:

```
real procedure sum_i2_proc(i);
    value i;
begin
    sum_i2_proc := i * i;
end
```

No local variable needed.

Similarly for others.

Also we must avoid underscore names; use names like sumi2proc, sum1overkproc, sum1overnplus1proc.

Also array declarations: syntax may require 'integer array a[1:3,1:4];' but I'm not sure if it's "integer array a[1:3,1:4];" or "integer array a[1:3,1:4] ;"? But we can include semicolon after each declaration. In our code we used semicolons. Good.

But we also used 'integer array a[1:3,1:4];' but spec says array declaration is "integer array a[1:3,1:4];" but we might need "integer array a[1:3,1:4];" is correct.

Now we need to use correct syntax for array indexing: a[i,j] etc.

Now, we need to use 'real procedure sum_real...' but we also need to use 'real' before procedure. Let's rewrite the code carefully.

Also we need to declare global variables? We used integer i, j at top; fine.

Now let's rewrite program accordingly.

Also we need to use correct syntax for loops: "for i := 1 step 1 until 3 do" is correct. And "for i := lower step 1 until upper do" inside sum_real. That's fine.

Now, the outer program uses "outreal(1, sum_real(1,10,sum_i2_proc)); outstring(1,\"\\n\");". That's fine.

But we also need to ensure that function call to sum_real passes a procedure identifier sum_i2_proc. That procedure must be defined earlier. Yes.

Now, we need to ensure that the nested block's sum_j_of_i procedure uses a[i,j] * b[j,i]. But a and b are arrays. Should be fine.

But we need to declare the variable total_sum and i inside nested block. We have that.

Now we need to check if the variable 'total_sum' conflicts with outer variable? Not needed.

Now, we also need to ensure we use proper type for arrays: integer array. Good.

Now, we need to avoid underscore names: sum_i2_proc -> sumi2proc. sum_1_over_k_proc -> sum1overkproc. sum_1_over_n_plus1_proc -> sum1overnplus1proc. sum_j_of_i stays sumjofi.

Now we need to make sure procedure names are distinct.

Now we also need to ensure we use 'real procedure sum_real(...)' etc.

Let's rewrite the program accordingly.

## Turn 3

The compiler is complaining about many syntax issues, maybe due to our use of '!' comment markers and also perhaps due to missing semicolons in procedure declarations. The compiler's error messages refer to "invalid use of delimiter '!'" which indicates that comments starting with '!' are not allowed; we need to use '; comment ... ;' sequence. We used '!' to annotate comments, but we should remove them entirely or use proper comments.

Also, underscore characters are disallowed. We have removed underscores from procedure names, but we still have underscores in some variable names? We removed them. But we still have 'sum_real' etc, but underscore is allowed? Actually underscore is not a letter or digit, so underscore not allowed. So we need to replace underscores with something else, maybe remove underscores entirely. For example, sum_real -> sumreal. sum1overkproc -> sum1overkproc? But that has 'sum1overkproc' with digits and letters only, no underscore. That is fine. 'sum1overnplus1proc' has digits, letters. That's fine. 'sumjofi' is fine. 'total_sum' has underscore; we need to rename to totalsum. Also variable 'sum' inside procedure sum_real: we used 'sum', but 'sum' is a keyword? 'sum' is not a keyword but maybe a built-in function? Not defined. But we used 'sum' as variable, but 'sum' is not a reserved word. However, 'sum' may be a logical operator? No. We used 'sum := 0.0;' That's fine. But the compiler error says 'identifier sum not declared' because it expects 'sum' to be a variable but we haven't declared it; we declared 'real sum;' inside procedure? Wait we declared 'real sum;' inside procedure sum_real. That is correct. But the compiler error shows 'identifier sum not declared (see line 21)'. That indicates the compiler didn't parse the declaration 'real sum;' correctly. Why? Because we wrote 'real sum;' but maybe we need 'real sum;' with semicolon? We did: 'real sum;' yes. But maybe we need to declare variable names without using reserved word 'sum'? But 'sum' is not reserved. But maybe we need to specify variable declarations after the specification part but before begin. We did: 'real sum;' after value part and specification part. That should be fine.

But the error indicates it didn't parse the procedure heading correctly. Maybe the syntax for procedure heading is wrong: We used 'real procedure sum_real(lower, upper, f);' but the specification part might require the list of formal parameters separated by commas, but we used parentheses. In Algol 60, formal parameters are listed within parentheses after the procedure identifier. That is correct. But we need to include 'procedure' after type. Our syntax: 'real procedure sum_real(lower, upper, f);' matches examples? The report shows examples: 'procedure R' etc. In examples, they wrote:

```
procedure R
```

But that is procedure with no parameters. Another example:

```
procedure Spur (a) Order: (n);
```

They show 'procedure Spur (a) Order: (n);'. So the syntax is: <type> procedure <procedure identifier> <formal parameter part> ;. Yes. So 'real procedure sum_real(lower, upper, f);' is correct.

But maybe we need to include 'value lower, upper;' before the semicolon? In our code, we wrote after the line with semicolon? Wait: we wrote:

```
real procedure sum_real(lower, upper, f);
    value lower, upper;
    real procedure f;
    real sum;
    integer k;
begin
```

But in Algol 60, after the semicolon, we start the value part and specification part. We have 'value lower, upper;' then 'real procedure f;' then local variable declarations. That seems correct. But maybe we need to put a semicolon after the specification part as well? Actually the value part ends with a semicolon. The specification part lines each end with a semicolon. We wrote 'value lower, upper;' which ends with semicolon. Then 'real procedure f;' ends with semicolon. Then we have 'real sum;' etc. But we didn't put a semicolon after 'real sum;'? We wrote 'real sum;' but we didn't put semicolon after it? Yes we wrote 'real sum;' (ends with semicolon). We wrote 'integer k;' with semicolon. Good.

So syntax seems okay.

But the compiler errors indicate many issues: 'invalid character '_' on line 15'? That line had 'sum_real(lower, upper, f);' maybe the underscore in sum_real? Yes underscore not allowed. We need to rename to sumreal. Let's rename all procedure names and variable names to avoid underscore.

Let's rewrite entire program avoiding underscores. Also remove comments. Let's rewrite fully.

Also we need to ensure no trailing periods? None.

Let's produce program:

```
begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer i, j;
    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
            a[i,j] := i + j;
    for j := 1 step 1 until 4 do
        for i := 1 step 1 until 3 do
            b[j,i] := j - i;
    real procedure sumreal(lower, upper, f);
        value lower, upper;
        real procedure f;
        real sum;
        integer k;
    begin
        sum := 0.0;
        for k := lower step 1 until upper do
            sum := sum + f(k);
        sumreal := sum;
    end
    real procedure sumi2proc(i);
        value i;
    begin
        sumi2proc := i * i;
    end
    real procedure sum1overkproc(k);
        value k;
    begin
        sum1overkproc := 1 / k;
    end
    real procedure sum1overnplus1proc(n);
        value n;
    begin
        sum1overnplus1proc := 1 / (n * (n + 1));
    end
    outreal(1, sumreal(1,10,sumi2proc)); outstring(1,"\n");
    outreal(1, sumreal(1,100,sum1overkproc)); outstring(1,"\n");
    begin
        integer i;
        real totalsum;
        real procedure sumjofi(j);
            value j;
        begin
            sumjofi := a[i,j] * b[j,i];
        end
        totalsum := 0.0;
        for i := 1 step 1 until 3 do
            totalsum := totalsum + sumreal(1,4,sumjofi);
        outreal(1, totalsum); outstring(1,"\n");
    end
    outreal(1, sumreal(1,50,sum1overnplus1proc)); outstring(1,"\n");
end
```

Let's compile.

## Turn 4

The errors suggest that the compiler cannot parse our procedure declarations at all. Maybe the syntax of procedure heading requires something else: In the report, example: 'procedure R', or 'procedure Spur (a) Order: (n);'. The syntax described earlier: <procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>. And preceding that, there is the type declarator optional. So maybe the syntax is 'procedure' before type? Wait earlier: In 5.4.1, the syntax shows:

```
<procedure heading> ::= <procedure identifier> <formal parameter part> ;
        <value part> <specification part>
```

And procedure declaration syntax:

```
<procedure declaration> ::= procedure <procedure heading> <procedure body> | <type> procedure <procedure heading> <procedure body>
```

So we need to put 'procedure' keyword before the heading. We used 'real procedure sumreal(lower, upper, f);' which matches 'real procedure' as type + procedure? Wait our heading is 'real procedure sumreal(lower, upper, f);', but according to syntax, we should write 'procedure sumreal(lower, upper, f); value lower, upper; ...' and preceding that we might specify type 'real' before procedure? Actually the type of the procedure is declared in the specification part? The report says: "If the procedure identifier has a type declaration before it, that type is the type of the procedure." For a function that returns a value, you declare its type at the beginning of the heading: e.g., 'procedure R' but 'R' has type? For example, in examples: 'procedure Spur (a) Order: (n);' The procedure 'Spur' returns a value? Actually they don't specify type; maybe it's a procedure that returns a value? The examples show 'procedure R' no type specified, but later they might have 'procedure R' as a procedure with no value? I'm a bit confused.

But we can test simpler: Let's write a very simple procedure that returns a real, e.g.:

```
real procedure testproc(x);
    value x;
begin
    testproc := x * 2;
end
```

Will this compile? Let's test a small program that just calls testproc.

## Turn 5

It says formal parameter 'x' not specified and specification part incomplete. So we need to include specification part specifying the type of the parameter? Perhaps we need to include ': value' or 'value x' after the ';' in heading. The grammar: <procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>.

We wrote 'real procedure testproc(x); value x;' but the value part should appear after the ';'. Wait we wrote 'real procedure testproc(x); value x;' but the 'value' part is after the ';' so that's correct. But still compiler complains that formal parameter not specified? Maybe we need to specify the type of x? In specification part, we might need to specify type of formal parameter? Actually the spec part lists 'specifier identifier list ;' etc. Maybe we need to specify type of the parameter as 'integer x' or 'real x'? Let's try: 'real procedure testproc(x); value x; real x;' but we already have 'value x;' that means by value. The spec part would need to declare the type of the parameter: 'real x;'? Wait the spec part uses 'specifier' which can be 'real', 'integer', 'Boolean', etc. So we can write 'real x;' in spec part. So full heading: 'testproc(x); value x; real x;'? Let's try.

## Turn 6

The warning indicates that the procedure testproc ended without a proper statement? Wait the procedure definition is: real procedure testproc(x); value x; real x; begin testproc := x * 2; end. This should be fine. But after the end, the program continues with real r; r := testproc(3.5); outreal... But maybe the program structure: after the procedure definition, we need a compound statement or block. But we had just 'real r;' etc. That should be allowed. But the compiler complains r not declared. Maybe variable declarations must be at beginning of a block before statements. But we are at top-level, after a procedure definition, we are still in block of program. We can declare 'real r;' before calling. But we need to separate with a semicolon? The grammar: <block> ::= <unlabelled block> or <label>: <block>. <unlabelled block> ::= <block head> ; <compound tail>. The block head includes declarations. But our program started with a procedure definition. Maybe procedure definitions are part of declaration. The syntax for program: <program> ::= <block> | <compound statement>. A procedure declaration is a declaration, not a statement. So after procedure, we still need to have a block head? Actually the block head is sequence of declarations, separated by semicolons, terminated by a semicolon. Then compound tail statements. But we didn't separate procedure declaration from subsequent declarations with a semicolon? We wrote 'real procedure testproc... end' directly. The block head should be: 'real procedure testproc... end;' then declarations. We need semicolons after declarations? Let's try: 'real procedure testproc(x); value x; real x; begin testproc := x * 2; end;' then 'real r;' etc. Also, after declarations we need a semicolon before statements: maybe we need a compound tail starting with a statement. We can write 'real r;' then 'begin ... end;'? Actually the program block can have declarations then statements. But after declarations we need a semicolon before the first statement? The syntax: <block head> ::= **begin** <declaration> | <block head> ; <declaration>. So block head ends with a declaration? After that we need <compound tail> which is <statement> **end** | <statement> ; <compound tail>. But we didn't have a 'begin' at the start of program. The program can be a block without 'begin'? The grammar: <program> ::= <block> | <compound statement>. But block syntax begins with 'begin' maybe? Wait earlier they had <block head> ::= **begin** <declaration> | <block head> ; <declaration>. So block head always starts with 'begin'. So a program that is a block must start with 'begin', then declarations, etc. So we need 'begin', then declarations and statements, then 'end'.

We used 'begin' at top, but inside we had a procedure definition which is a declaration. So we need to write:

begin
   real procedure testproc(x); value x; real x; begin testproc := x * 2; end;
   real r;
   r := testproc(3.5);
   outreal(1,r); outstring(1,"\n");
end

Also, each declaration ends with a semicolon. We did that. After last declaration 'real r;' we have statements. That should be fine.

Let's test this program.

## Turn 7

Great. So the syntax for procedures and variable declarations is fine.

Now we need to create our actual program following this syntax.

We need to produce a program that compiles under MARST. Let's carefully design.

We will have:

begin
   real procedure sumreal(lower, upper, f);
      value lower, upper;
      integer lower, upper;   (Wait, lower and upper are integers? The specification says value lower, upper; real procedure f; Should be integer parameters, not real. But the procedure declaration syntax: <procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>. In our earlier test we had real procedure testproc(x); value x; real x; ... This shows that to declare a procedure with one formal parameter x, we write 'real procedure testproc(x); value x; real x; begin ... end;'. The 'value' clause declares that x is a call-by-value parameter. Then we specify the type of x after that. So for sumreal, we need to specify formal parameter part: (lower, upper, f). Then value part: value lower, upper; (f is not value? It is a function procedure passed as parameter. In MARST, we need to specify type of f. The specification part: <specification part> ::= <empty> | <specifier> <identifier list> ; | ... So we need to declare the type of f, which is a procedure. So we need to write something like 'procedure f;' maybe? Actually in spec part we write 'procedure f;'? The spec part syntax: <specifier> ::= **string** | <type> | **array** | <type> **array** | **label** | **switch** | **procedure** | <type> **procedure**. So to declare f as procedure, we write 'procedure f;'. That sets its type to procedure.

But we also need to specify the type of the return value of f? Not necessary? Since f is a procedure that returns a real? In the example we had real procedure testproc(x); value x; real x; begin ... end; The 'real' before procedure indicates return type real. So for sumreal, we want sumreal to return real. And f must be a procedure that returns real as well? The spec part for f: 'procedure f;' probably means f returns real? But maybe we need to specify the return type of f as real? The spec part 'procedure' is for unspecified type? The spec part 'type procedure' e.g., 'real procedure' would specify f returning real. The syntax <specifier> includes <type> **procedure**. So we could write 'real procedure f;'.

Let's construct: real procedure sumreal(lower, upper, f);
   value lower, upper;
   integer lower, upper;   (Wait: lower, upper types: integer)
   integer lower, upper; // but they are parameters, must have types.
   procedure f;  // indicates f is a procedure returning real? Not specified type.

But we need to use the value part 'value lower, upper;' as in testproc.

Thus we can write:

real procedure sumreal(lower, upper, f);
   value lower, upper;
   integer lower, upper;
   procedure f;
begin
   real sum;
   integer k;
   sum := 0.0;
   for k := lower step 1 until upper do
      sum := sum + f(k);
   sumreal := sum;
end;

However, is the syntax correct to declare the types after value? In testproc we wrote:

real procedure testproc(x);
   value x;
   real x;
begin
   ...
end;

So the type of x declared after value. Similarly, we can do:

real procedure sumreal(lower, upper, f);
   value lower, upper;
   integer lower, upper;
   procedure f;
begin
   real sum;
   integer k;
   sum := 0.0;
   for k := lower step 1 until upper do
      sum := sum + f(k);
   sumreal := sum;
end;

Yes.

Now, we need to define summand procedures.

First, sumi2proc(i). Parameter i integer. Returns real? The summand is i*i which is integer but we can return real or integer? For sumreal we use f(k) expecting real. But f(k) can be integer? In sumreal we do sum + f(k); sum is real. If f(k) is integer, it's okay because sum will convert. But maybe to be safe, we define f as returning real. So define:

real procedure sumi2proc(i);
   value i;
   integer i;
begin
   sumi2proc := i * i;
end;

Similarly, sum1overkproc(k):

real procedure sum1overkproc(k);
   value k;
   integer k;
begin
   sum1overkproc := 1 / k;
end;

Since 1 / k is real.

sum1overnplus1proc(n):

real procedure sum1overnplus1proc(n);
   value n;
   integer n;
begin
   sum1overnplus1proc := 1 / (n * (n + 1));
end;

Now we need to fill arrays a and b.

We need array a[1:3,1:4]; array b[1:4,1:3]; In MARST we declare arrays with syntax 'integer array a[1:3,1:4];' That's correct as we did earlier. Also need integer variables i,j.

We also need to compute nested sum: sum over i 1..3 and j 1..4 of a[i,j]*b[j,i].

We will define a procedure sumjofi(j) inside a block where i is known. In Algol, procedures can be nested. The declaration part of the block should contain the nested procedure. But we need to specify type of j. Let's write:

real procedure sumjofi(j);
   value j;
   integer j;
begin
   sumjofi := a[i,j] * b[j,i];
end;

But we need to ensure i is known at that time. Since this procedure is nested within the block that has i in scope. That should work.

Now the outer sum: we compute totalsum = sumreal(1,4,sumjofi) for each i. So in the block we can have:

integer i;
real totalsum;
begin
   totalsum := 0.0;
   for i := 1 step 1 until 3 do
      totalsum := totalsum + sumreal(1,4,sumjofi);
   outreal(1, totalsum); outstring(1,"\n");
end;

But we need to ensure that sumjofi is defined before it's used. It should be in the same block before totalsum is computed.

Now we need to ensure the block has the procedure sumjofi defined. Also we need to declare totalsum. But total sum is a real. We can declare 'real totalsum;' as a declaration at block head.

So the block can be:

begin
   integer i;
   real totalsum;
   real procedure sumjofi(j);
      value j;
      integer j;
   begin
      sumjofi := a[i,j] * b[j,i];
   end;
   totalsum := 0.0;
   for i := 1 step 1 until 3 do
      totalsum := totalsum + sumreal(1,4,sumjofi);
   outreal(1, totalsum); outstring(1,"\n");
end

But we need to include the array declarations earlier in the program. The arrays a and b are declared outside this block. So the program structure:

begin
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];
   integer i, j;
   ! fill arrays
   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
         a[i,j] := i + j;
   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
         b[j,i] := j - i;

   ! declare sumreal and summand procedures
   real procedure sumreal(lower, upper, f);
      value lower, upper;
      integer lower, upper;
      procedure f;
   begin
      real sum;
      integer k;
      sum := 0.0;
      for k := lower step 1 until upper do
         sum := sum + f(k);
      sumreal := sum;
   end;

   real procedure sumi2proc(i);
      value i;
      integer i;
   begin
      sumi2proc := i * i;
   end;

   real procedure sum1overkproc(k);
      value k;
      integer k;
   begin
      sum1overkproc := 1 / k;
   end;

   real procedure sum1overnplus1proc(n);
      value n;
      integer n;
   begin
      sum1overnplus1proc := 1 / (n * (n + 1));
   end;

   ! Compute sums
   outreal(1, sumreal(1,10,sumi2proc)); outstring(1,"\n");
   outreal(1, sumreal(1,100,sum1overkproc)); outstring(1,"\n");

   ! nested double sum
   begin
      integer i;
      real totalsum;
      real procedure sumjofi(j);
         value j;
         integer j;
      begin
         sumjofi := a[i,j] * b[j,i];
      end;
      totalsum := 0.0;
      for i := 1 step 1 until 3 do
         totalsum := totalsum + sumreal(1,4,sumjofi);
      outreal(1, totalsum); outstring(1,"\n");
   end;

   outreal(1, sumreal(1,50,sum1overnplus1proc)); outstring(1,"\n");
end

We need to ensure no semicolons missing: Each declaration ends with semicolon. In the program we used semicolons after array declarations. The array declaration syntax: integer array a[1:3,1:4]; That is fine. The variable declaration 'integer i, j;' with semicolon. After the fill loops, we have 'integer i, j;' earlier, but we reused i and j. After loops we have sumreal procedure etc. Then after each procedure we have 'end;' semicolon.

Now for the nested block, we wrote 'begin ... end;' which is a compound statement. That should be okay.

Need to check that the array b has indices [1:4,1:3], but we fill with loops j from 1 to 4, i from 1 to 3, which matches bounds. Good.

Now test the program.

## Turn 8

The syntax for procedure declaration seems different: we must include a semicolon after the heading line. The earlier example testproc had:

real procedure testproc(x);
    value x;
    real x;
begin
    testproc := x * 2;
end;

We used that. Our sumreal heading should be:

real procedure sumreal(lower, upper, f);
    value lower, upper;
    integer lower, upper;
    procedure f;
begin
    ...

Yes. That should be fine. But the compiler still complains at line 12 about 'declarator 'real' in invalid position', etc. That indicates that our placement of 'real procedure sumreal...' is not correct. Maybe we need a line 'real procedure sumreal(lower, upper, f);' but after that we need to specify the 'value' and 'integer' types and 'procedure' type. In the test, after 'real procedure testproc(x);' we had 'value x;' then 'real x;' on separate lines. That seems right. So why is our sumreal causing error? Let's inspect lines: the first error is at line 12, which is 'real procedure sumreal(lower, upper, f);'. The compiler complains 'declarator 'real' in invalid position'. That might be because we need to declare sumreal as a procedure in the declaration part of a block? But we are inside the main block, so we need a declaration before any statement. In Algol, declarations come before statements. In our program, we had arrays and variable i,j declarations, loops, then we start declaring procedures. But after loops, we are still inside the main block. According to the syntax, declarations must be at the beginning of the block, before any statements. But we had loops before declaring procedures. That might be invalid. We need to move all procedure declarations to the beginning of the block before any statements, after the array and variable declarations. The loops are statements. So we must reorder: declare arrays, integers, then all procedure declarations, then statements. The loops for filling arrays should be after procedures. So we need to move loops below. Let's restructure.

Program:

begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer i, j;

    ! Procedure declarations
    real procedure sumreal(lower, upper, f);
        value lower, upper;
        integer lower, upper;
        procedure f;
    begin
        real sum;
        integer k;
        sum := 0.0;
        for k := lower step 1 until upper do
            sum := sum + f(k);
        sumreal := sum;
    end;

    real procedure sumi2proc(i);
        value i;
        integer i;
    begin
        sumi2proc := i * i;
    end;

    real procedure sum1overkproc(k);
        value k;
        integer k;
    begin
        sum1overkproc := 1 / k;
    end;

    real procedure sum1overnplus1proc(n);
        value n;
        integer n;
    begin
        sum1overnplus1proc := 1 / (n * (n + 1));
    end;

    ! Now statements
    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
            a[i,j] := i + j;
    for j := 1 step 1 until 4 do
        for i := 1 step 1 until 3 do
            b[j,i] := j - i;

    outreal(1, sumreal(1,10,sumi2proc)); outstring(1,"\n");
    outreal(1, sumreal(1,100,sum1overkproc)); outstring(1,"\n");

    begin
        integer i;
        real totalsum;
        real procedure sumjofi(j);
            value j;
            integer j;
        begin
            sumjofi := a[i,j] * b[j,i];
        end;
        totalsum := 0.0;
        for i := 1 step 1 until 3 do
            totalsum := totalsum + sumreal(1,4,sumjofi);
        outreal(1, totalsum); outstring(1,"\n");
    end;

    outreal(1, sumreal(1,50,sum1overnplus1proc)); outstring(1,"\n");
end

Now test compile.

## Turn 9

Now error at line 15-16 about procedure f. In sumreal, we treat f as a procedure that takes an integer argument and returns a real. In ALGOL, to pass a procedure as a parameter we need to declare it as "procedure f" meaning a procedure with an empty parameter list? But we want a function taking an integer. The report defines procedures as potentially returning values via assignment to procedure identifier. In sumreal, we need to call f(k) and expect a real. But f is declared as procedure f; that is a procedure with no arguments returning a value? But our function procedures like sumi2proc, sum1overkproc, sum1overnplus1proc are defined with an argument. In the heading of these procedures we used 'real procedure sumi2proc(i); value i; integer i;' So they are functions expecting an integer. To pass them to sumreal, we need the formal parameter to be a procedure that takes an integer and returns a real. But our sumreal declares 'procedure f;' which means a procedure with no parameters? According to syntax, a formal procedure parameter must be declared as "procedure f;" but if we want a procedure with parameters, we need "procedure f" but that may mean any procedure? Actually the procedure heading syntax for formal parameters: <formal parameter list> ::= <formal parameter> | <formal parameter list> , <formal parameter>. And <formal parameter> ::= <identifier>. The value part lists identifiers. But for a procedure parameter, we specify it as procedure f. But to define the parameter's specification, we can use a specification part after the heading: e.g., "procedure f ;" but if we want to specify that f takes an integer and returns a real, we need to include a specification part: e.g., "procedure f ;" followed by a specification part like "integer f;"? Wait, in procedure declarations heading we have:

<procedure heading> ::= <procedure identifier> <formal parameter part> ;
        <value part> <specification part>

So for procedure declarations, we can include specification part: e.g., "procedure f (x) ; value x; integer f;" This defines f as a procedure with one parameter x, returning integer? Actually the specification part lists specifiers and identifier lists. If specifier is "integer" and identifier list is "f", then f is integer-valued procedure? But I think the specification part declares the type of the procedure identifier (i.e., the return type). So to specify that a formal procedure parameter f returns a real and takes integer, we need to include the specification part: e.g., "procedure f ;" then after semicolon we can have "real f;"? But the syntax of a formal parameter is just identifier; the specification part is optional. For formal procedure parameters, we can specify its return type using "procedure f ;" and then "real f;"? But the specifiers apply to identifiers. If we put "real f;", then f is a real-valued procedure. Additionally, we might need to specify the parameter type of f? The specifier can also include "procedure" or "array"? I'm not fully sure. In earlier test of testproc, we had:

real procedure testproc(x);
    value x;
    real x;

So we used 'real procedure testproc(x);' to declare return type real and one formal parameter x. So the return type is given by the declarator before procedure. For sumreal, we need f to be a procedure that takes an integer and returns a real. But the syntax 'procedure f;' with no parameters? We might need to specify its signature: 'procedure f;' then a specifier part? I think we need to write "procedure f ;" then "real f;"? That would declare f as a procedure returning real and with unspecified parameters? But we need it to accept integer argument. I think the correct syntax is:

procedure f;
    integer f;

But the formal parameter list must include the name of the parameter of f? Wait, formal parameter part is after procedure identifier, like (x). But for a formal procedure parameter we can't give it a parameter list. Instead we declare the parameter as a procedure and then later in the procedure declaration of sumreal we must specify the signature? I'm not clear.

Let's examine how standard procedure declarations are written: e.g., procedure Transpose (a) Order: (n); ... The heading includes (a) as formal parameter list.

But for a function designator to be passed as parameter, the heading of the receiving procedure uses 'procedure f;' maybe. In the specification part, we can declare the return type of f: 'real f;'?

Also need to specify the type of the formal parameters of f: we can declare 'integer f;' but that indicates f returns integer? Actually specifiers refer to identifiers. So 'real f;' says f is real-valued. To declare that f takes integer argument, we might need to specify 'integer f;'? That would say f is integer-valued? Not.

Actually the value part of a procedure declaration specifies formal parameters called by value. But for the procedure parameter f, we want it to be called by value or by name? It's a function designator, so the actual parameters of f will be called by value? But we don't need to declare that here.

I think we can declare in sumreal:

procedure f; 
    real f;

But to call f(k), the procedure f will be called with argument k. But we haven't defined the parameter list of f. In Algol, if you call a procedure f(k), the procedure must have a formal parameter list that matches. The formal parameter list of f is part of the specification of f. So if we declare 'procedure f;' no formal parameters, then calling f(k) would be invalid. So we need to declare f with a formal parameter list: e.g., procedure f(x); but we cannot write that in the formal parameter part of sumreal's heading, because it's a formal parameter itself. Actually the syntax for procedure heading includes <formal parameter part> ; <value part> <specification part>. The formal parameter part is a list of identifiers for the procedure's own parameters. So to declare f as a procedure parameter with an argument, we need to put it in the specification part? Wait, maybe the syntax for formal procedure parameters is that you declare them as "procedure f" and then you declare a specification part that says "integer f;" to indicate its return type, and then you also declare a parameter list? I'm not sure.

Alternatively, we might circumvent this by using a different approach: Instead of passing a procedure as parameter to sumreal, we can implement sumreal as a procedure that takes a string expression of the summand, or we can implement sumreal as a procedure that expects a procedure that takes no parameters but uses a global variable k. But that's messy.

Alternatively, we can define sumreal to take a procedure that takes no parameters and returns a real, and inside the loop we set a global variable 'currentk' and call f(). But that's not ideal.

Given the complexity, maybe we should avoid passing a procedure as parameter, and instead implement sumreal as a generic procedure that takes lower, upper, and an expression to evaluate with an index variable i? But the language doesn't support that.

Another idea: Use nested procedures: In the outermost program, define sumreal as a procedure that takes lower, upper, and a function 'f' defined as a nested procedure inside the call? But still need to pass f as parameter.

Maybe we should simplify: Instead of writing a generic summation procedure that takes a function argument, we can define a procedure that takes lower, upper, and a procedure name as a string? No.

Wait, maybe we can exploit that procedure parameters can be passed by name or by value. If we declare f as a procedure with no parameters but return value of real, we could define f such that it uses the global variable 'index' as the current index. We could set index in the loop and then call f(). But that would need f to refer to global variable index. That's possible.

Define a global integer variable 'index'. Then sumreal would be:

procedure sumreal(lower, upper, f);
    value lower, upper;
    integer lower, upper;
    procedure f;
begin
    integer k;
    real sum;
    sum := 0.0;
    for k := lower step 1 until upper do
        begin
            index := k;
            sum := sum + f();
        end;
    sumreal := sum;
end;

Here f is a procedure with no parameters returning a real. Then we define f procedures like:

procedure sumi2proc;
    integer i;  ! but we need i as a global variable? Instead we can use the global 'index' variable.

But we need f to return real, and use the global 'index'. So we can define:

procedure sumi2proc;
    integer i;  ! not needed
begin
    sumi2proc := index * index;
end;

Similarly for sum1overkproc:

procedure sum1overkproc;
begin
    sum1overkproc := 1 / index;
end;

Similarly for sum1overnplus1proc:

procedure sum1overnplus1proc;
begin
    sum1overnplus1proc := 1 / (index * (index + 1));
end;

Then sumreal can call these functions passing index variable.

Thus we need a global variable 'index' declared as integer. Let's declare integer index; in the program head.

This approach avoids passing procedure as parameter, and uses global variable to pass the current index. That seems simpler.

Now we need to adjust the procedure declarations to be zero-parameter.

Also for nested sum (double sum), we can similarly use global variable 'i' for outer loop and 'j' for inner loop, but we already have local i,j. We can reuse the global variable 'index' for outer i, and inside we need a variable 'j'. We can use a global variable 'jindex' for inner j. Then define sumjofi procedure that uses index and jindex. But we can also write sumjofi as a procedure that takes jindex as global? Actually we can have sumjofi that reads index and jindex variables.

We can modify the nested sum section: Instead of defining sumjofi procedure, we can write:

for i := 1 step 1 until 3 do
    begin
        index := i;
        totalsum := totalsum + sumreal(1,4,sumjofi);
    end;

But sumjofi needs to refer to jindex. So we define sumjofi as:

procedure sumjofi;
    integer jindex;
begin
    sumjofi := a[index,jindex] * b[jindex,index];
end;

But we also need jindex variable as global integer. We'll declare integer index, jindex; at program start.

Then in nested loop:

for i := 1 step 1 until 3 do
    begin
        index := i;
        for j := 1 step 1 until 4 do
            begin
                jindex := j;
                totalsum := totalsum + sumjofi;
            end;
    end;

But our sumreal expects to call a procedure with no parameters, returning a real. In this case sumjofi returns a real.

But the sumreal call uses f() inside loop; but in this nested loop, we want to sum over j, so we call sumreal(1,4,sumjofi). That will iterate j via internal loop variable k. But we already have j in the outer loop. That might conflict: sumreal will use its own loop variable k; but we need the inner loop to sum over j, not to use a separate k variable. Maybe we can define a procedure sumjofi that uses a global variable 'k' that sumreal will set. But that would interfere.

Alternatively, we could avoid sumreal for the inner loop, and simply compute sum of a[i,j]*b[j,i] by direct loop. But requirement: must use same general-purpose summation procedure for all sums. So for the double sum we must use sumreal twice: first outer sum, then inner sum. We can define sumreal that takes lower, upper, f, where f is a procedure with no parameters returning a real. For inner sum we can set index to i and use sumreal(1,4,sumjofi). Inside sumjofi, we need to use the current index (which is i) and also need a variable j. But sumreal's loop variable will be k; but we can let sumjofi read a global variable 'index' as i and 'index2' as k? That could work: we can have sumjofi use global 'index' as i and 'index' as k? That would conflict.

Better: In the inner sum, we want to sum over j, but sumreal will provide k from 1 to 4. So we need sumjofi to use k as j. So we can declare a global variable 'index' that sumreal sets to the loop index k. So for outer sum, we will set outer index variable 'outerIndex' before calling sumreal. Then sumreal's loop will set 'index' to k. But we also need to know outerIndex inside sumjofi. So sumjofi should use global 'outerIndex' and local 'index' as j. So we declare global integer outerIndex, index.

Procedure sumjofi will compute a[outerIndex, index] * b[index, outerIndex].

So the procedure sumreal will set 'index' to current k. We need to ensure that sumjofi accesses 'outerIndex', which we set before calling sumreal.

Thus algorithm:

- Declare global integers: outerIndex, index.
- In outer loop: for outerIndex := 1 step 1 until 3 do
    totalsum := totalsum + sumreal(1,4,sumjofi);

Here sumreal will set 'index' to 1..4, and call sumjofi which uses outerIndex and index.

So no inner loop needed; sumreal handles inner summation.

Great.

Now we need to modify sumreal to use 'index' global variable, not 'k' local. So sumreal's loop variable 'k' can set index. Implementation:

procedure sumreal(lower, upper, f);
    value lower, upper;
    integer lower, upper;
    procedure f;
begin
    real sum;
    integer k;
    sum := 0.0;
    for k := lower step 1 until upper do
        begin
            index := k;
            sum := sum + f();
        end;
    sumreal := sum;
end;

We need to declare global integer index; at program start.

Now we need to adjust function procedures: sumi2proc, sum1overkproc, sum1overnplus1proc to have no parameters, use global variable index.

Define:

procedure sumi2proc;
    integer index; ! maybe not needed
begin
    sumi2proc := index * index;
end;

Similarly.

Now we need to modify sumreal calls: sumreal(1,10,sumi2proc) etc.

Now the nested sum: We need global integer outerIndex, index; defined at program start.

Procedure sumjofi uses outerIndex and index.

Define:

procedure sumjofi;
begin
    sumjofi := a[outerIndex, index] * b[index, outerIndex];
end;

Now modify program accordingly.

Let's write the program fully.

Also we need to remember that variable declarations must come before any statements in a block. So program structure:

begin
    integer array a[1:3,1:4];
    integer array b[1:4,1:3];
    integer i, j, index, outerIndex;

    ! procedure declarations
    real procedure sumreal(lower, upper, f);
        value lower, upper;
        integer lower, upper;
        procedure f;
    begin
        real sum;
        integer k;
        sum := 0.0;
        for k := lower step 1 until upper do
            begin
                index := k;
                sum := sum + f();
            end;
        sumreal := sum;
    end;

    real procedure sumi2proc;
    begin
        sumi2proc := index * index;
    end;

    real procedure sum1overkproc;
    begin
        sum1overkproc := 1 / index;
    end;

    real procedure sum1overnplus1proc;
    begin
        sum1overnplus1proc := 1 / (index * (index + 1));
    end;

    real procedure sumjofi;
    begin
        sumjofi := a[outerIndex, index] * b[index, outerIndex];
    end;

    ! statements to fill arrays
    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
            a[i,j] := i + j;
    for j := 1 step 1 until 4 do
        for i := 1 step 1 until 3 do
            b[j,i] := j - i;

    outreal(1, sumreal(1,10,sumi2proc)); outstring(1,"\n");
    outreal(1, sumreal(1,100,sum1overkproc)); outstring(1,"\n");

    begin
        real totalsum;
        totalsum := 0.0;
        for outerIndex := 1 step 1 until 3 do
            totalsum := totalsum + sumreal(1,4,sumjofi);
        outreal(1, totalsum); outstring(1,"\n");
    end;

    outreal(1, sumreal(1,50,sum1overnplus1proc)); outstring(1,"\n");
end

We also need to declare 'real totalsum;' inside the nested block. Also note that we need 'integer i, j, index, outerIndex;' at top.

Also we need to declare 'real' type for totalsum. That's fine.

We also need to ensure that global variable 'index' is used inside sumjofi. That's fine.

Now test compile.

## Turn 10

Error at line 18: in sumreal heading: "real procedure sumreal(lower, upper, f);" The syntax for procedure heading: "real procedure sumreal" with formal parameter part. Formal parameter part is list of identifiers. We used "lower, upper, f" which are identifiers. That's okay. But then we had semicolon after that? We wrote "real procedure sumreal(lower, upper, f);" with a semicolon after parentheses. That's okay. But we used parentheses incorrectly? The syntax is: <procedure identifier> <formal parameter part> ;. So we need to write: real procedure sumreal(lower, upper, f); That is correct.

But the error says invalid use of delimiter ')' as expression operand, missing right parenthesis after actual parameter list. Perhaps the compiler expects no comma in formal parameter part? But formal parameter list can be comma-separated identifiers. So it should be fine.

Wait maybe the problem is that we used parentheses around the formal parameter list, but the syntax expects parentheses? In the syntax: <procedure identifier> <formal parameter part>; and <formal parameter part> ::= <formal parameter> | <formal parameter part> , <formal parameter>. The formal parameter is an identifier. The example in testproc used "real procedure testproc(x);" So parentheses are used. So our syntax is correct.

But error suggests something else: maybe the compiler is interpreting "sumreal(lower, upper, f);" as an actual parameter call due to missing space? Actually we have "real procedure sumreal(lower, upper, f);" That might be parsed as real procedure sumreal(lower, upper, f) ; but the compiler expects the heading syntax with semicolon after closing parenthesis. We have that. So why error?

The error indicates that at line 18, after sumreal(lower, upper, f); there is an error. Let's re-check the line numbers: line 18 is after "procedure f;" line. Wait the code:

real procedure sumreal(lower, upper, f);
        value lower, upper;
        integer lower, upper;
        procedure f;
    begin
...

Maybe the problem is that we can't use 'procedure f;' inside the heading part because 'f' is a formal parameter and we need to specify its type? Actually the heading includes the formal parameter list: "lower, upper, f". Then we have a value part "value lower, upper;" meaning lower and upper are passed by value. Then we have "integer lower, upper;" which declares the types of those parameters. Then we have "procedure f;" which declares f as a procedure parameter. That seems right.

But maybe the grammar requires that for a formal procedure parameter, we must specify its type after the semicolon as part of the specification part. E.g., we might need to write "procedure f;" after the semicolon, but we didn't provide a semicolon before the 'procedure f;'. Actually we had "procedure f;" but no preceding semicolon; but we need to separate clauses by semicolons. The syntax for procedure heading is:

<procedure identifier> <formal parameter part> ;
        <value part> <specification part>

So after the semicolon, we start value part and spec part. In our code, after semicolon we have "value lower, upper;" that's value part. Then "integer lower, upper;" is part of spec part? But spec part includes a list of specifiers separated by semicolons. But we wrote "integer lower, upper;" as a separate declaration, but that is not valid. We should declare the type of lower and upper within spec part. For example, we can write "integer lower, upper;" as part of spec part but the syntax for spec part is:

<specification part> ::= <empty> | <specifier> <identifier list> ; | <specification part> <specifier> <identifier list> ;

Where <specifier> can be integer, real, Boolean, etc. So we need "integer lower, upper;" but with a semicolon after. But we already had a semicolon after value part. So we should write:

value lower, upper;
integer lower, upper;
procedure f;

But maybe we need a semicolon between value part and spec part: after "value lower, upper;" we have "integer lower, upper;" etc. That is correct.

However, the error might be due to not placing a semicolon before "procedure f;". We did "procedure f;" after "integer lower, upper;" which is a declaration. That's fine.

So why error? Maybe the problem is that the syntax for procedure heading doesn't allow specifying types of formal parameters after the semicolon like that. But the examples show usage: e.g., "procedure testproc(x);" but there was no value part. But for function declarations we use "real procedure testproc(x);" and that's allowed.

Maybe the issue is that we are declaring "procedure f;" but we also used "f" as a formal parameter. The compiler may not accept that because we need to specify type of f (i.e., real) as a specification part: "real f;". Actually we defined sumjofi similarly: "real procedure sumjofi;" with no parameters, no value part, no spec part. That worked earlier in testprog? In testprog, we defined "real procedure testproc(x);" and no spec part, no value part, but that's allowed. So "real procedure sumjofi;" with no parameters should be fine. But here we have "procedure f;" as a formal procedure parameter. Maybe we need to specify its type as real: "real f;". So we should replace "procedure f;" with "real f;". Let's try.

Also, for sumjofi, we defined "real procedure sumjofi;" with no parameters; that's fine.

Now modify sumreal heading: change "procedure f;" to "real f;". Also we need to declare types for lower and upper: integer lower, upper; that's fine.

Let's update the code accordingly.

## Turn 11

The error persists at line 18, meaning at the declaration of sumreal. The issue may be that our procedure heading syntax is wrong: after the formal parameter list we have a semicolon, but the compiler expects maybe a space before semicolon? No.

Maybe the problem is that "lower, upper, f" as formal parameter identifiers is not allowed because f is a procedure? The syntax for formal parameter is just an identifier, no type. So that's fine. But maybe we cannot mix value parameters and procedure parameters? But the spec says we can.

Wait maybe the error arises because we have "integer lower, upper;" after value part. But we also used "lower" and "upper" as parameters of the procedure, but we did not specify their types in the specification part? Actually we did: "integer lower, upper;". That is okay. But maybe we need to specify them as "integer lower, upper;" before the value part? Let's check the syntax: <procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>.

So order: after the semicolon, first value part, then spec part. In our code, we have:

real procedure sumreal(lower, upper, f);
    value lower, upper;
    integer lower, upper;
    real f;

So after semicolon, we have value part then spec part. That's correct.

But the error still persists.

Maybe the syntax of "real f;" as a specifier is wrong: the specifier part expects "real f;" meaning type real with identifier list f. That's correct.

But the error is about missing right parenthesis after actual parameter list, indicating that the compiler thinks we are calling a procedure. That could be because we used "f();" inside sumreal. But that occurs later. But the error line 18 is at the declaration of sumreal, not inside body. The error "invalid use of delimiter ')' as expression operand" suggests that the compiler misparsed the heading: maybe it sees "sumreal(lower, upper, f);" as a procedure call with missing right parenthesis after actual parameter list, which would happen if the compiler thought we are in a statement context, not a declaration.

Maybe the problem is that we are missing a semicolon after the declaration of procedure heading. Actually we have "real procedure sumreal(lower, upper, f);" This line ends with semicolon, which is correct. But maybe the compiler expects no semicolon before the heading? Wait the syntax for procedure heading includes the semicolon at the end of the heading. But in the program, the syntax for procedure declaration is "procedure heading <procedure body>" where heading ends with semicolon. So we need to put semicolon after the heading and before the body begins. We did that. So it's correct.

Maybe the problem is that we wrote "real procedure sumreal(lower, upper, f);" but the heading should be "real procedure sumreal(lower, upper, f);" then a space and then body. That is what we have. So maybe the compiler is not recognizing the identifier "sumreal" because of missing keyword? Wait "real procedure sumreal(...);" That's correct.

Hold on, maybe we need to use the keyword "procedure" alone and specify the return type after the procedure identifier? No, syntax says "<procedure identifier> ::= <identifier>" then "procedure declaration" can have "procedure identifier" and heading. The return type is before "procedure". Eg "real procedure testproc(x);" This is correct.

So why is the compiler complaining? Let's simplify: Test with a simpler procedure that just returns something. We'll test "real procedure test(x);" with value and integer type.

## Turn 12

Great, this simple procedure works.

So our problem is specific to sumreal procedure with third parameter being a procedure. Maybe the compiler doesn't allow mixing procedure parameters with value ones unless all are in spec part? But we declared "real f;" as type real, but that's a procedure? No, f is a procedure designator, but spec part indicates type of f, which is not correct: f is a procedure, not a value of type real. In procedure headings, the formal parameter part lists identifiers; the specification part declares types of parameters that are called by value. So if we want a procedure parameter, we don't declare its type; we just include it in the formal parameter list and not in the spec part.

Hence we should remove "real f;" from spec part. Instead, f is a procedure parameter. But we also need to specify that it takes an integer parameter and returns a real. How do we do that? In Algol 60, procedure parameters are passed by name; the called procedure can be invoked as f(index). But in our implementation, we might have to call f() with index parameter? Actually we need to pass index as parameter to f. But f is a procedure that expects an integer argument? Wait we designed f as a procedure that returns a real given an integer. In our earlier design, we defined f as a procedure that takes no parameters but uses index variable defined externally. That was a workaround. But we now want to have a procedure parameter that takes an integer and returns a real. However, the syntax for a procedure parameter expects the procedure to have a certain signature: the procedure's body expects a parameter list. But the spec part indicates the types of the formal parameters of the procedure? Actually the spec part only gives type info for parameters called by value. For a procedure parameter, you need to declare it as a procedure in the declaration of sumreal? Wait we are writing a procedure sumreal that takes three parameters: lower, upper, and f. f is a procedure parameter. How to declare a procedure parameter? In Algol 60, you declare a formal parameter of type procedure by putting it in the parameter list and then in the spec part you don't mention it. But the called procedure's parameter list must match the expected signature? The spec part does not specify procedure parameter signature.

Maybe we need to declare f as a procedure identifier in the heading: e.g. "procedure sumreal(lower, upper, f);" and then in the body we call f(index). But f is a procedure that takes one integer and returns a real. The spec part cannot express that. But maybe the spec part for procedure parameters requires specifying the kind and type of the procedure itself, e.g. "procedure f(integer)"? But I think not. According to Algol 60, a procedure parameter is passed by name; you can call it like f(index). In our test, we had procedure testproc(x); where x is a formal parameter (by value?) Actually we used "value x" in the spec part, so x is a value parameter. But for a procedure parameter we just declare it in the formal parameter list but not specify value. So sumreal(lower, upper, f); has f as a procedure parameter, no spec needed.

Then inside the body, we need to call f(k) or f() accordingly. But we attempted to call f() without parameter, but the procedure expects one parameter. In the earlier test, we had testproc(x) and we called testproc(3). For sumreal, we want f to be a procedure that expects an integer. So inside the loop we call f(k). But the problem is that the compiler expects f to be a procedure designator that can be invoked with a parameter list. Let's modify sumreal to call f(k) instead of f().

Also need to specify that f takes an integer. In Algol 60, the parameter types of procedure parameters are specified in the specification part of the procedure that expects them? Wait we are defining sumreal, so we need to specify that f is a procedure that takes an integer and returns real. But spec part can't express that. Maybe we don't need to: the called procedure's signature must match. We will pass a procedure that has the right signature. In our main program, we will define procedures like sumi2proc(i) etc. That matches.

So modify sumreal: use "real f;" spec part removed; call f(k). But we need to refer to f as a procedure: just f(k). That should compile.

Let's try again.

## Turn 13

The error: formal parameter 'f' not specified. We need to specify it in formal parameter part: "(f)". But we also have value lower, upper spec part. So we need heading "procedure sumreal(lower, upper, f);". Then in the spec part we put "value lower, upper;". That seems okay. But the compiler complains formal parameter 'f' not specified. That suggests that we need to list all formal parameters in the declaration: we have "sumreal(lower, upper, f);" that's fine. But the spec part is "value lower, upper;". But f is not specified as value; it's a procedure parameter, so that's fine. Why error? Maybe we also need to declare f as a procedure? In the spec part we can also specify type of procedure parameters? The spec part uses <specifier> identifier list. For a procedure parameter, you might specify "procedure" in the spec part? Actually spec part can include "procedure" as a specifier, but that declares a variable of procedure type? I'm not sure. The grammar for spec part: <specifier> ::= **string** | <type> | **array** | <type> **array** | **label** | **switch** | **procedure** | <type> **procedure**. So we can specify that f is a procedure? In the spec part, we list specifiers with identifiers. For example: "procedure f;". That would declare f as a procedure. But f is already a formal parameter, so perhaps we don't need to? But maybe we do: we need to declare its type. For a procedure parameter, we might need to include "procedure f;" in the spec part. Let's try adding "procedure f;" in spec part.

Also need to specify that f takes an integer argument? That may not be expressible. But perhaps the spec part "procedure f;" just declares a procedure parameter; its interface is inferred by the call. We'll try.

Also we need to include "procedure f;" as part of spec part after "value lower, upper;". But spec part syntax: <specification part> ::= <empty> | <specifier> <identifier list> ; | <specification part> <specifier> <identifier list> ;. So we can write "value lower, upper; procedure f;". That seems fine.

Let's modify sumreal heading:

procedure sumreal(lower, upper, f);
    value lower, upper;
    procedure f;

Let's try again.

## Turn 14

It seems the compiler expects that for each formal parameter we also specify its type in the specification part, maybe not just "value lower, upper". For integer parameters we should include "integer lower, upper;"? The grammar for spec part: <specifier> ::= **string** | <type> | **array** | <type> **array** | **label** | **switch** | **procedure** | <type> **procedure**. So to declare lower as integer we would write "integer lower;". So we need to specify "integer lower, upper;" rather than "value lower, upper;". But we also need value spec to indicate they are passed by value. Actually the spec part can contain specifier "value" and identifier list. But we also need to declare the type. Maybe we need to combine: "value lower, upper; integer lower, upper;"? Not sure. But the grammar shows that each specifier can be repeated. So we can write "value lower, upper; integer lower, upper;" This would declare them as value and integer type. Let's try that.

Similarly, for f we need to specify "procedure f;"? But we might also need to specify type? Since f is a procedure that takes integer and returns real. But the spec part might need "procedure f;" only.

Let's modify sumreal heading: "procedure sumreal(lower, upper, f); value lower, upper; integer lower, upper; procedure f;". Let's try.

## Turn 15

It complains that f is typeless. So we need to specify its type: maybe we need "procedure f;" and also "real f" or "real procedure f" to indicate it returns real? The specifier for procedure can be "real procedure" meaning procedure returning real. In grammar: <specifier> ::= ... | **procedure** | <type> **procedure**. So we can specify "real procedure f;" as a specifier to declare f returning real. But f is a procedure that takes integer argument and returns real. The heading of sumreal expects a procedure f that takes integer argument (index) and returns real. So we should specify "real procedure f;"? But we also need the parameters type. The procedure declaration f's type will be determined by its heading; but in the spec part we only specify return type? The syntax maybe "real procedure f;" declares a procedure f that returns real; the parameter types are part of the procedure declaration itself. So we should add "real procedure f;" in spec part.

Let's modify sumreal heading to include "real procedure f;". And we also need to declare lower and upper as integer. Also we need to specify value for them. Let's add "value lower, upper; integer lower, upper; real procedure f;". Let's try.

## Turn 16

(no reasoning)
