# H1 Stack machine: Stack machine interpreter

[Report](../README.md)

**What it tests:** array-driven interpreter: stack procedures with value parameters, mixed-operator formulas, counting loops, array bounds.

## Results

| Model and language | Result | Correct per condition |
|---|---|---|
| [Opus 5.5](opus-5.5/README.md) | **All correct** | C 5/5 |
| [Opus 5.5 in Velm](opus-5.5-velm/README.md) | **With the report: all correct** | C-Velm 5/5 · E-Velm 3/3 · F-Velm 5/5 |
| [Sonnet 5.5](sonnet-5.5/README.md) | **All correct** | C 3/3 |
| [Sonnet 5.5 in Velm](sonnet-5.5-velm/README.md) | **With the report: all correct** | C-Velm 3/3 · F-Velm 3/3 |
| [Haiku 5.5](haiku-5.5/README.md) | **All correct** | C 3/3 |
| [Haiku 5.5 in Velm](haiku-5.5-velm/README.md) | **With the report: mixed** | C-Velm 2/3 · F-Velm 2/3 |

## The task, exactly as the models got it

```text
A small stack machine runs a program given as a list of 165 integers, numbered 0 to 164 (the "program"). The machine has:
- a data memory M with cells M[0], M[1], ..., M[63], all initially 0;
- a data stack, initially empty;
- a return stack, initially empty;
- a program counter pc, initially 0.

One step of the machine does this: let w be the program word at position pc. Increase pc by 1. Let op be the integer part of w / 1000 and k = w - 1000*op (so w = 1000*op + k, 0 <= k <= 999). Then carry out the instruction number op as given below. The machine runs step after step until a HALT instruction has been carried out.

In the table, "pop" means: take the top element off the data stack and use its value. For the instructions with two operands, first pop b, then pop a (so a lay below b). Operations are the ordinary operations of integer arithmetic; "x mod m" with m > 0 is the remainder of x on division by m, always in the range 0 to m-1; "integer quotient" is the exact quotient with the fractional part dropped (rounded toward zero).

 1 PUSH:  push k
 2 ADD:   pop b, pop a, push a + b
 3 SUB:   pop b, pop a, push a - b
 4 MUL:   pop b, pop a, push a * b
 5 DIV:   pop b, pop a, push the integer quotient of a and b
 6 MOD:   pop b, pop a, push a mod b
 7 DUP:   push a copy of the top element (the stack is otherwise unchanged)
 8 SWAP:  exchange the two top elements
 9 LOAD:  push M[k]
10 STORE: pop x, set M[k] = x
11 LOADX: pop a, push M[a]
12 STOREX: pop v, pop a, set M[a] = v
13 JMP:   set pc = k
14 JZ:    pop x; if x = 0, set pc = k
15 LT:    pop b, pop a, push 1 if a < b, otherwise push 0
16 PRINT: pop x and print x on its own line
17 CALL:  push the current pc on the return stack, then set pc = k
18 RET:   pop a value from the return stack and set pc to it
19 HALT:  stop the machine
20 DOT:   pop n, pop b, pop a, push the sum of M[a+i] * M[b+i] for i = 0, 1, ..., n-1 (the sum is 0 when n = 0)
21 FMA:   pop z, pop y, pop x, push (x*y + z) mod 10007
22 REV:   pop n, pop a, then reverse the order of the cells M[a], M[a+1], ..., M[a+n-1] (the cell M[a] and the cell M[a+n-1] exchange their contents, and so on)
23 MIX:   pop c, pop b, pop a, push 3a + 2b - 5c

The program (position 0 first) is:
1007, 10031, 1000, 10030, 9030, 1012, 15000, 14024, 9031, 1037, 4000, 1011, 2000, 1101, 6000, 10031, 9030, 9031, 12000, 9030, 1001, 2000, 10030, 13004, 1000, 10030, 9030, 1012, 15000, 14045, 9030, 1012, 2000, 9030, 11000, 1002, 4000, 9030, 3000, 12000, 9030, 1001, 2000, 10030, 13026, 1000, 1012, 1012, 20000, 16000, 1000, 1012, 22000, 1000, 1012, 1012, 20000, 16000, 1000, 11000, 1011, 11000, 17142, 16000, 1005, 11000, 1006, 11000, 4000, 1007, 11000, 1003, 2000, 17142, 16000, 1014, 17152, 16000, 1009, 17152, 16000, 1000, 10040, 1001, 10030, 9030, 1010, 15000, 14116, 1001, 10041, 9041, 9030, 1001, 2000, 15000, 14111, 9040, 9030, 9041, 4000, 9041, 2000, 1007, 21000, 10040, 9041, 1001, 2000, 10041, 13091, 9030, 1001, 2000, 10030, 13085, 9040, 16000, 9040, 9030, 1003, 11000, 23000, 16000, 9040, 1007, 5000, 16000, 1000, 9040, 3000, 1009, 5000, 16000, 1003, 1000, 1002, 3000, 9040, 23000, 16000, 19000, 7000, 14150, 7000, 10050, 6000, 9050, 8000, 13142, 3000, 18000, 7000, 14162, 7000, 7000, 1001, 3000, 17152, 8000, 21000, 18000, 1001, 2000, 18000

The program is correct: it never pops an empty stack, never leaves the memory range, and no value ever exceeds 2*10^9 in absolute value.

Print, each on its own line and in this order: every number printed by a PRINT instruction while the machine runs, in the order of printing; then the total number of steps carried out (counting the final HALT); then the final contents of M[0], M[1], ..., M[15]. Print only the numbers, no other text.
```

## Expected output

```
53372 49200 4 30 7314 8351 4259 12677 608 -473 -21290 1893 60 45 91 24 14 11 0 27 25 85 2 68 136 3 168 47
```

Numbers are compared in order, real numbers to a relative 1e-6; text between them is ignored.

## Reference solutions

The models never saw them. Both were checked with the same compiler.

ALGOL 60 ([reference.alg](reference.alg)):

```algol
begin
   comment H1: stack machine interpreter;
   integer sp, rsp, pc, steps, op, k, a, b, c, i, r;
   Boolean going;
   integer array pg[0:164], mem[0:63], stk[1:100], rstk[1:50];

   procedure push(v); value v; integer v;
   begin sp := sp + 1; stk[sp] := v end push;

   integer procedure pop;
   begin pop := stk[sp]; sp := sp - 1 end pop;

   integer procedure md(x, m); value x, m; integer x, m;
   begin
      x := x - x % m * m;
      if x < 0 then x := x + m;
      md := x
   end md;

   procedure dot;
   begin
      integer s;
      c := pop; b := pop; a := pop; s := 0;
      for i := 0 step 1 until c - 1 do s := s + mem[a + i] * mem[b + i];
      push(s)
   end dot;

   procedure rev;
   begin
      integer t;
      c := pop; a := pop;
      for i := 0 step 1 until c % 2 - 1 do
      begin
         t := mem[a + i];
         mem[a + i] := mem[a + c - 1 - i];
         mem[a + c - 1 - i] := t
      end
   end rev;

   for i := 0 step 1 until 63 do mem[i] := 0;
   pg[0] := 1007; pg[1] := 10031; pg[2] := 1000; pg[3] := 10030; pg[4] := 9030; pg[5] := 1012;
   pg[6] := 15000; pg[7] := 14024; pg[8] := 9031; pg[9] := 1037; pg[10] := 4000; pg[11] := 1011;
   pg[12] := 2000; pg[13] := 1101; pg[14] := 6000; pg[15] := 10031; pg[16] := 9030; pg[17] := 9031;
   pg[18] := 12000; pg[19] := 9030; pg[20] := 1001; pg[21] := 2000; pg[22] := 10030; pg[23] := 13004;
   pg[24] := 1000; pg[25] := 10030; pg[26] := 9030; pg[27] := 1012; pg[28] := 15000; pg[29] := 14045;
   pg[30] := 9030; pg[31] := 1012; pg[32] := 2000; pg[33] := 9030; pg[34] := 11000; pg[35] := 1002;
   pg[36] := 4000; pg[37] := 9030; pg[38] := 3000; pg[39] := 12000; pg[40] := 9030; pg[41] := 1001;
   pg[42] := 2000; pg[43] := 10030; pg[44] := 13026; pg[45] := 1000; pg[46] := 1012; pg[47] := 1012;
   pg[48] := 20000; pg[49] := 16000; pg[50] := 1000; pg[51] := 1012; pg[52] := 22000; pg[53] := 1000;
   pg[54] := 1012; pg[55] := 1012; pg[56] := 20000; pg[57] := 16000; pg[58] := 1000; pg[59] := 11000;
   pg[60] := 1011; pg[61] := 11000; pg[62] := 17142; pg[63] := 16000; pg[64] := 1005; pg[65] := 11000;
   pg[66] := 1006; pg[67] := 11000; pg[68] := 4000; pg[69] := 1007; pg[70] := 11000; pg[71] := 1003;
   pg[72] := 2000; pg[73] := 17142; pg[74] := 16000; pg[75] := 1014; pg[76] := 17152; pg[77] := 16000;
   pg[78] := 1009; pg[79] := 17152; pg[80] := 16000; pg[81] := 1000; pg[82] := 10040; pg[83] := 1001;
   pg[84] := 10030; pg[85] := 9030; pg[86] := 1010; pg[87] := 15000; pg[88] := 14116; pg[89] := 1001;
   pg[90] := 10041; pg[91] := 9041; pg[92] := 9030; pg[93] := 1001; pg[94] := 2000; pg[95] := 15000;
   pg[96] := 14111; pg[97] := 9040; pg[98] := 9030; pg[99] := 9041; pg[100] := 4000; pg[101] := 9041;
   pg[102] := 2000; pg[103] := 1007; pg[104] := 21000; pg[105] := 10040; pg[106] := 9041; pg[107] := 1001;
   pg[108] := 2000; pg[109] := 10041; pg[110] := 13091; pg[111] := 9030; pg[112] := 1001; pg[113] := 2000;
   pg[114] := 10030; pg[115] := 13085; pg[116] := 9040; pg[117] := 16000; pg[118] := 9040; pg[119] := 9030;
   pg[120] := 1003; pg[121] := 11000; pg[122] := 23000; pg[123] := 16000; pg[124] := 9040; pg[125] := 1007;
   pg[126] := 5000; pg[127] := 16000; pg[128] := 1000; pg[129] := 9040; pg[130] := 3000; pg[131] := 1009;
   pg[132] := 5000; pg[133] := 16000; pg[134] := 1003; pg[135] := 1000; pg[136] := 1002; pg[137] := 3000;
   pg[138] := 9040; pg[139] := 23000; pg[140] := 16000; pg[141] := 19000; pg[142] := 7000; pg[143] := 14150;
   pg[144] := 7000; pg[145] := 10050; pg[146] := 6000; pg[147] := 9050; pg[148] := 8000; pg[149] := 13142;
   pg[150] := 3000; pg[151] := 18000; pg[152] := 7000; pg[153] := 14162; pg[154] := 7000; pg[155] := 7000;
   pg[156] := 1001; pg[157] := 3000; pg[158] := 17152; pg[159] := 8000; pg[160] := 21000; pg[161] := 18000;
   pg[162] := 1001; pg[163] := 2000; pg[164] := 18000;
   sp := 0; rsp := 0; pc := 0; steps := 0; going := true;
   for r := 1 while going do
   begin
      a := pg[pc]; op := a % 1000; k := a - a % 1000 * 1000;
      pc := pc + 1; steps := steps + 1;
      if op = 1 then push(k)
      else if op = 2 then begin b := pop; a := pop; push(a + b) end
      else if op = 3 then begin b := pop; a := pop; push(a - b) end
      else if op = 4 then begin b := pop; a := pop; push(a * b) end
      else if op = 5 then begin b := pop; a := pop; push(a % b) end
      else if op = 6 then begin b := pop; a := pop; push(md(a, b)) end
      else if op = 7 then push(stk[sp])
      else if op = 8 then begin b := pop; a := pop; push(b); push(a) end
      else if op = 9 then push(mem[k])
      else if op = 10 then mem[k] := pop
      else if op = 11 then push(mem[pop])
      else if op = 12 then begin b := pop; a := pop; mem[a] := b end
      else if op = 13 then pc := k
      else if op = 14 then begin if pop = 0 then pc := k end
      else if op = 15 then begin b := pop; a := pop; push(if a < b then 1 else 0) end
      else if op = 16 then begin outinteger(1, pop); outstring(1, "\n") end
      else if op = 17 then begin rsp := rsp + 1; rstk[rsp] := pc; pc := k end
      else if op = 18 then begin pc := rstk[rsp]; rsp := rsp - 1 end
      else if op = 19 then going := false
      else if op = 20 then dot
      else if op = 21 then begin c := pop; b := pop; a := pop; push(md(a * b + c, 10007)) end
      else if op = 22 then rev
      else if op = 23 then begin c := pop; b := pop; a := pop; push(3 * a + 2 * b - 5 * c) end
   end;
   outinteger(1, steps); outstring(1, "\n");
   for i := 0 step 1 until 15 do begin outinteger(1, mem[i]); outstring(1, "\n") end
end
```

Velm ([reference.velm](reference.velm)):

```velm
soru
   lyn H1: stack machine interpreter;
   tek sp, rsp, pc, steps, op, k, a, b, c, i, r;
   cay going;
   tek hup pg[0:165], mem[0:64], stk[1:101], rstk[1:51];

   dov push(v);  tek v;
   soru sp := sp + 1; stk[sp] := v nelo push;

   tek dov pop;
   soru pop := stk[sp]; sp := sp - 1 nelo pop;

   tek dov md(x, m);  tek x, m;
   soru
      x := x - ((x % m) * m);
      kiv x < 0 dau x := x + m;
      md := x
   nelo md;

   dov dot;
   soru
      tek s;
      c := pop; b := pop; a := pop; s := 0;
      rax i := 0 jeb 1 gom (c - 1) + 1 pul s := s + (mem[(a + i)] * mem[(b + i)]);
      push(s)
   nelo dot;

   dov rev;
   soru
      tek t;
      c := pop; a := pop;
      rax i := 0 jeb 1 gom ((c % 2) - 1) + 1 pul
      soru
         t := mem[a + i];
         mem[a + i] := mem[((a + c) - 1) - i];
         mem[((a + c) - 1) - i] := t
      nelo
   nelo rev;

   rax i := 0 jeb 1 gom 64 pul mem[i] := 0;
   pg[0] := 1007; pg[1] := 10031; pg[2] := 1000; pg[3] := 10030; pg[4] := 9030; pg[5] := 1012;
   pg[6] := 15000; pg[7] := 14024; pg[8] := 9031; pg[9] := 1037; pg[10] := 4000; pg[11] := 1011;
   pg[12] := 2000; pg[13] := 1101; pg[14] := 6000; pg[15] := 10031; pg[16] := 9030; pg[17] := 9031;
   pg[18] := 12000; pg[19] := 9030; pg[20] := 1001; pg[21] := 2000; pg[22] := 10030; pg[23] := 13004;
   pg[24] := 1000; pg[25] := 10030; pg[26] := 9030; pg[27] := 1012; pg[28] := 15000; pg[29] := 14045;
   pg[30] := 9030; pg[31] := 1012; pg[32] := 2000; pg[33] := 9030; pg[34] := 11000; pg[35] := 1002;
   pg[36] := 4000; pg[37] := 9030; pg[38] := 3000; pg[39] := 12000; pg[40] := 9030; pg[41] := 1001;
   pg[42] := 2000; pg[43] := 10030; pg[44] := 13026; pg[45] := 1000; pg[46] := 1012; pg[47] := 1012;
   pg[48] := 20000; pg[49] := 16000; pg[50] := 1000; pg[51] := 1012; pg[52] := 22000; pg[53] := 1000;
   pg[54] := 1012; pg[55] := 1012; pg[56] := 20000; pg[57] := 16000; pg[58] := 1000; pg[59] := 11000;
   pg[60] := 1011; pg[61] := 11000; pg[62] := 17142; pg[63] := 16000; pg[64] := 1005; pg[65] := 11000;
   pg[66] := 1006; pg[67] := 11000; pg[68] := 4000; pg[69] := 1007; pg[70] := 11000; pg[71] := 1003;
   pg[72] := 2000; pg[73] := 17142; pg[74] := 16000; pg[75] := 1014; pg[76] := 17152; pg[77] := 16000;
   pg[78] := 1009; pg[79] := 17152; pg[80] := 16000; pg[81] := 1000; pg[82] := 10040; pg[83] := 1001;
   pg[84] := 10030; pg[85] := 9030; pg[86] := 1010; pg[87] := 15000; pg[88] := 14116; pg[89] := 1001;
   pg[90] := 10041; pg[91] := 9041; pg[92] := 9030; pg[93] := 1001; pg[94] := 2000; pg[95] := 15000;
   pg[96] := 14111; pg[97] := 9040; pg[98] := 9030; pg[99] := 9041; pg[100] := 4000; pg[101] := 9041;
   pg[102] := 2000; pg[103] := 1007; pg[104] := 21000; pg[105] := 10040; pg[106] := 9041; pg[107] := 1001;
   pg[108] := 2000; pg[109] := 10041; pg[110] := 13091; pg[111] := 9030; pg[112] := 1001; pg[113] := 2000;
   pg[114] := 10030; pg[115] := 13085; pg[116] := 9040; pg[117] := 16000; pg[118] := 9040; pg[119] := 9030;
   pg[120] := 1003; pg[121] := 11000; pg[122] := 23000; pg[123] := 16000; pg[124] := 9040; pg[125] := 1007;
   pg[126] := 5000; pg[127] := 16000; pg[128] := 1000; pg[129] := 9040; pg[130] := 3000; pg[131] := 1009;
   pg[132] := 5000; pg[133] := 16000; pg[134] := 1003; pg[135] := 1000; pg[136] := 1002; pg[137] := 3000;
   pg[138] := 9040; pg[139] := 23000; pg[140] := 16000; pg[141] := 19000; pg[142] := 7000; pg[143] := 14150;
   pg[144] := 7000; pg[145] := 10050; pg[146] := 6000; pg[147] := 9050; pg[148] := 8000; pg[149] := 13142;
   pg[150] := 3000; pg[151] := 18000; pg[152] := 7000; pg[153] := 14162; pg[154] := 7000; pg[155] := 7000;
   pg[156] := 1001; pg[157] := 3000; pg[158] := 17152; pg[159] := 8000; pg[160] := 21000; pg[161] := 18000;
   pg[162] := 1001; pg[163] := 2000; pg[164] := 18000;
   sp := 0; rsp := 0; pc := 0; steps := 0; going := lej;
   rax r := 1 fub going pul
   soru
      a := pg[pc]; op := a % 1000; k := a - ((a % 1000) * 1000);
      pc := pc + 1; steps := steps + 1;
      kiv op = 1 dau push(k)
      mez kiv op = 2 dau soru b := pop; a := pop; push(a + b) nelo
      mez kiv op = 3 dau soru b := pop; a := pop; push(a - b) nelo
      mez kiv op = 4 dau soru b := pop; a := pop; push(a * b) nelo
      mez kiv op = 5 dau soru b := pop; a := pop; push(a % b) nelo
      mez kiv op = 6 dau soru b := pop; a := pop; push(md(a, b)) nelo
      mez kiv op = 7 dau push(stk[sp])
      mez kiv op = 8 dau soru b := pop; a := pop; push(b); push(a) nelo
      mez kiv op = 9 dau push(mem[k])
      mez kiv op = 10 dau mem[k] := pop
      mez kiv op = 11 dau push(mem[pop])
      mez kiv op = 12 dau soru b := pop; a := pop; mem[a] := b nelo
      mez kiv op = 13 dau pc := k
      mez kiv op = 14 dau soru kiv pop = 0 dau pc := k nelo
      mez kiv op = 15 dau soru b := pop; a := pop; push(kiv a < b dau 1 mez 0) nelo
      mez kiv op = 16 dau soru skn(1, pop); sks(1, "\n") nelo
      mez kiv op = 17 dau soru rsp := rsp + 1; rstk[rsp] := pc; pc := k nelo
      mez kiv op = 18 dau soru pc := rstk[rsp]; rsp := rsp - 1 nelo
      mez kiv op = 19 dau going := pyx
      mez kiv op = 20 dau dot
      mez kiv op = 21 dau soru c := pop; b := pop; a := pop; push(md((a * b) + c, 10007)) nelo
      mez kiv op = 22 dau rev
      mez kiv op = 23 dau soru c := pop; b := pop; a := pop; push(((3 * a) + (2 * b)) - (5 * c)) nelo
   nelo;
   skn(1, steps); sks(1, "\n");
   rax i := 0 jeb 1 gom 16 pul soru skn(1, mem[i]); sks(1, "\n") nelo
nelo
```
