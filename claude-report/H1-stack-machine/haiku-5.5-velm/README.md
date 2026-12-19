# H1 Stack machine × Haiku 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: mixed** (C-Velm 2/3 · F-Velm 2/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 2/3 |  | wrong output 1 | 113 s | [C_velm.txt](prompts/C_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 2/3 |  | wrong output 1 | 120 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s02](attempts/C_velm-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 83 lines, 0 procedures.

*Automatic checks:* none found by the automatic checks.

```velm
soru
tek pc, sp, rp, steps, w, op, k, a, b, c, x, y, z, n, i, j, t, q, r;
tek hup P[0:165], S[0:1000], R[0:1000], M[0:64];
pc:=0; sp:=0; rp:=0; steps:=0;
rax i:=0 jeb 1 gom 64 pul M[i]:=0;
P[0]:=1007; P[1]:=10031; P[2]:=1000; P[3]:=10030; P[4]:=9030; P[5]:=1012; P[6]:=15000; P[7]:=14024; P[8]:=9031; P[9]:=1037;
P[10]:=4000; P[11]:=1011; P[12]:=2000; P[13]:=1101; P[14]:=6000; P[15]:=10031; P[16]:=9030; P[17]:=9031; P[18]:=12000; P[19]:=9030;
P[20]:=1001; P[21]:=2000; P[22]:=10030; P[23]:=13004; P[24]:=1000; P[25]:=10030; P[26]:=9030; P[27]:=1012; P[28]:=15000; P[29]:=14045;
P[30]:=9030; P[31]:=1012; P[32]:=2000; P[33]:=9030; P[34]:=11000; P[35]:=1002; P[36]:=4000; P[37]:=9030; P[38]:=3000; P[39]:=12000;
P[40]:=9030; P[41]:=1001; P[42]:=2000; P[43]:=10030; P[44]:=13026; P[45]:=1000; P[46]:=1012; P[47]:=1012; P[48]:=20000; P[49]:=16000;
P[50]:=1000; P[51]:=1012; P[52]:=22000; P[53]:=1000; P[54]:=1012; P[55]:=1012; P[56]:=20000; P[57]:=16000; P[58]:=1000; P[59]:=11000;
P[60]:=1011; P[61]:=11000; P[62]:=17142; P[63]:=16000; P[64]:=1005; P[65]:=11000; P[66]:=1006; P[67]:=11000; P[68]:=4000; P[69]:=1007;
P[70]:=11000; P[71]:=1003; P[72]:=2000; P[73]:=17142; P[74]:=16000; P[75]:=1014; P[76]:=17152; P[77]:=16000; P[78]:=1009; P[79]:=17152;
P[80]:=16000; P[81]:=1000; P[82]:=10040; P[83]:=1001; P[84]:=10030; P[85]:=9030; P[86]:=1010; P[87]:=15000; P[88]:=14116; P[89]:=1001;
P[90]:=10041; P[91]:=9041; P[92]:=9030; P[93]:=1001; P[94]:=2000; P[95]:=15000; P[96]:=14111; P[97]:=9040; P[98]:=9030; P[99]:=9041;
P[100]:=4000; P[101]:=9041; P[102]:=2000; P[103]:=1007; P[104]:=21000; P[105]:=10040; P[106]:=9041; P[107]:=1001; P[108]:=2000; P[109]:=10041;
P[110]:=13091; P[111]:=9030; P[112]:=1001; P[113]:=2000; P[114]:=10030; P[115]:=13085; P[116]:=9040; P[117]:=16000; P[118]:=9040; P[119]:=9030;
P[120]:=1003; P[121]:=11000; P[122]:=23000; P[123]:=16000; P[124]:=9040; P[125]:=1007; P[126]:=5000; P[127]:=16000; P[128]:=1000; P[129]:=9040;
P[130]:=3000; P[131]:=1009; P[132]:=5000; P[133]:=16000; P[134]:=1003; P[135]:=1000; P[136]:=1002; P[137]:=3000; P[138]:=9040; P[139]:=23000;
P[140]:=16000; P[141]:=19000; P[142]:=7000; P[143]:=14150; P[144]:=7000; P[145]:=10050; P[146]:=6000; P[147]:=9050; P[148]:=8000; P[149]:=13142;
P[150]:=3000; P[151]:=18000; P[152]:=7000; P[153]:=14162; P[154]:=7000; P[155]:=7000; P[156]:=1001; P[157]:=3000; P[158]:=17152; P[159]:=8000;
P[160]:=21000; P[161]:=18000; P[162]:=1001; P[163]:=2000; P[164]:=18000;
TOP: w:=P[pc]; pc:=pc+1; steps:=steps+1; op:=w%1000; k:=w-(1000*op);
kiv op=1 dau zaq L1;
kiv op=2 dau zaq L2;
kiv op=3 dau zaq L3;
kiv op=4 dau zaq L4;
kiv op=5 dau zaq L5;
kiv op=6 dau zaq L6;
kiv op=7 dau zaq L7;
kiv op=8 dau zaq L8;
kiv op=9 dau zaq L9;
kiv op=10 dau zaq L10;
kiv op=11 dau zaq L11;
kiv op=12 dau zaq L12;
kiv op=13 dau zaq L13;
kiv op=14 dau zaq L14;
kiv op=15 dau zaq L15;
kiv op=16 dau zaq L16;
kiv op=17 dau zaq L17;
kiv op=18 dau zaq L18;
kiv op=19 dau zaq FIN;
kiv op=20 dau zaq L20;
kiv op=21 dau zaq L21;
kiv op=22 dau zaq L22;
kiv op=23 dau zaq L23;
zaq TOP;
L1: S[sp]:=k; sp:=sp+1; zaq TOP;
L2: sp:=sp-1; S[sp-1]:=S[sp-1]+S[sp]; zaq TOP;
L3: sp:=sp-1; S[sp-1]:=S[sp-1]-S[sp]; zaq TOP;
L4: sp:=sp-1; S[sp-1]:=S[sp-1]*S[sp]; zaq TOP;
L5: sp:=sp-1; S[sp-1]:=S[sp-1]%S[sp]; zaq TOP;
L6: sp:=sp-1; a:=S[sp-1]; b:=S[sp]; q:=a%b; r:=a-(q*b); kiv r<0 dau r:=r+b; S[sp-1]:=r; zaq TOP;
L7: S[sp]:=S[sp-1]; sp:=sp+1; zaq TOP;
L8: t:=S[sp-1]; S[sp-1]:=S[sp-2]; S[sp-2]:=t; zaq TOP;
L9: S[sp]:=M[k]; sp:=sp+1; zaq TOP;
L10: sp:=sp-1; M[k]:=S[sp]; zaq TOP;
L11: S[sp-1]:=M[S[sp-1]]; zaq TOP;
L12: M[S[sp-2]]:=S[sp-1]; sp:=sp-2; zaq TOP;
L13: pc:=k; zaq TOP;
L14: sp:=sp-1; kiv S[sp]=0 dau pc:=k; zaq TOP;
L15: sp:=sp-1; t:=0; kiv S[sp-1]<S[sp] dau t:=1; S[sp-1]:=t; zaq TOP;
L16: sp:=sp-1; skn(1,S[sp]); sks(1,"\n"); zaq TOP;
L17: R[rp]:=pc; rp:=rp+1; pc:=k; zaq TOP;
L18: rp:=rp-1; pc:=R[rp]; zaq TOP;
L20: n:=S[sp-1]; b:=S[sp-2]; a:=S[sp-3]; sp:=sp-3; x:=0; i:=0;
DOTL: kiv i<n dau soru x:=x+(M[a+i]*M[b+i]); i:=i+1; zaq DOTL nelo;
S[sp]:=x; sp:=sp+1; zaq TOP;
L21: z:=S[sp-1]; y:=S[sp-2]; x:=S[sp-3]; sp:=sp-2;
q:=x%10007; x:=x-(q*10007); kiv x<0 dau x:=x+10007;
q:=y%10007; y:=y-(q*10007); kiv y<0 dau y:=y+10007;
q:=z%10007; z:=z-(q*10007); kiv z<0 dau z:=z+10007;
t:=(x*y)+z; q:=t%10007; t:=t-(q*10007); kiv t<0 dau t:=t+10007;
S[sp-1]:=t; zaq TOP;
L22: n:=S[sp-1]; a:=S[sp-2]; sp:=sp-2; i:=0; j:=n-1;
REVL: kiv i<j dau soru t:=M[a+i]; M[a+i]:=M[a+j]; M[a+j]:=t; i:=i+1; j:=j-1; zaq REVL nelo;
zaq TOP;
L23: c:=S[sp-1]; b:=S[sp-2]; a:=S[sp-3]; sp:=sp-2;
t:=(3*a)+(2*b); S[sp-1]:=t-(5*c); zaq TOP;
FIN: skn(1,steps); sks(1,"\n");
rax i:=0 jeb 1 gom 16 pul soru skn(1,M[i]); sks(1,"\n") nelo
nelo
```

Output:

```
53372 
49200 
4 
30 
7314 
8351 
4259 
12677 
608 
-473 
-21290 
1893 
60 
45 
91 
24 
14 
11 
0 
27 
25 
85 
2 
68 
136 
3 
168 
47
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 90 lines, 3 procedures | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 83 lines, 0 procedures | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | wrong output | wrong | 69 lines, 3 procedures | printed 28 numbers, 21 of 28 right; first wrong: #5 is 5524, expected 7314 | unclear: 21 of 28 values right, wrong from the 5th value on (5524 instead of 7314); not traced |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | tr → ran×2 → ok → final ok | 60 lines, 2 procedures | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | wrong output | ran → final wrong | 68 lines, 0 procedures | printed 28 numbers, 21 of 28 right; first wrong: #5 is 5524, expected 7314 | unclear: wrong values from 5th output on (7314 expected, got 5524); not traced |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | tr → ok → final ok | 65 lines, 0 procedures | none found by the automatic checks |  |
