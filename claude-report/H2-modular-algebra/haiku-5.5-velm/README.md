# H2 Modular algebra × Haiku 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: mixed** (C-Velm 0/3 · F-Velm 2/2)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 0/3 |  | no program 3 | 568 s | [C_velm.txt](prompts/C_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 2/2 |  | – | 344 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [F_velm-s02](attempts/F_velm-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 92 lines, 6 procedures.

*Automatic checks:* none found by the automatic checks.

```velm
soru
tek i, j, k, t, c, s, d, q, deg, tr, tot;
tek hup xs[0:37];
tek hup a[1:7,1:7], lm[1:7,1:7], um[1:7,1:7], cc[1:7,1:7], bm[1:7,1:8], res[1:7,1:8];
tek hup bv[1:7], iu[1:7], w[1:7], pc[0:10], rr[0:10], pv[0:10], uc[0:6], cf[0:14], tt[0:14];
tek dov md(x); tek x;
  soru tek r; r:=x-((x%32003)*32003); kiv r<0 dau r:=r+32003; md:=r nelo;
tek dov inv(x); tek x;
  soru tek i, r; r:=1; rax i:=1 jeb 1 gom 32002 pul r:=md(r*x); inv:=r nelo;
dov reset;
  soru tek k; deg:=0; rax k:=0 jeb 1 gom 14 pul cf[k]:=0; cf[0]:=1 nelo;
dov mulq(q0,q1,q2); tek q0, q1, q2;
  soru tek k, dg;
    dg:=2; kiv q2=0 dau dg:=1;
    rax k:=0 jeb 1 gom 14 pul tt[k]:=0;
    rax k:=0 jeb 1 gom deg+1 pul soru
      tt[k]:=md(tt[k]+(q0*cf[k]));
      tt[k+1]:=md(tt[k+1]+(q1*cf[k]));
      tt[k+2]:=md(tt[k+2]+(q2*cf[k]))
    nelo;
    rax k:=0 jeb 1 gom deg+dg+1 pul cf[k]:=tt[k];
    deg:=deg+dg
  nelo;
  xs[0]:=12345;
  rax t:=1 jeb 1 gom 37 pul xs[t]:=md((xs[t-1]*xs[t-1])+(7*xs[t-1])+3);
  rax i:=1 jeb 1 gom 7 pul rax j:=1 jeb 1 gom 7 pul a[i,j]:=xs[(6*(i-1))+j];
  rax i:=1 jeb 1 gom 7 pul bv[i]:=md((3*i*i)+(7*i)+1);
  rax k:=1 jeb 1 gom 7 pul soru
    lm[k,k]:=1;
    rax j:=k jeb 1 gom 7 pul soru
      s:=a[k,j];
      rax t:=1 jeb 1 gom k pul s:=md(s-(lm[k,t]*um[t,j]));
      um[k,j]:=md(s)
    nelo;
    iu[k]:=inv(um[k,k]);
    rax i:=k+1 jeb 1 gom 7 pul soru
      s:=a[i,k];
      rax t:=1 jeb 1 gom k pul s:=md(s-(lm[i,t]*um[t,k]));
      lm[i,k]:=md(s*iu[k])
    nelo
  nelo;
  d:=1; rax k:=1 jeb 1 gom 7 pul d:=md(d*um[k,k]);
  skn(1,d); sks(1,"\n");
  rax i:=1 jeb 1 gom 7 pul rax c:=1 jeb 1 gom 8 pul bm[i,c]:=0;
  rax c:=1 jeb 1 gom 7 pul bm[c,c]:=1;
  rax i:=1 jeb 1 gom 7 pul bm[i,7]:=bv[i];
  rax c:=1 jeb 1 gom 8 pul soru
    rax i:=1 jeb 1 gom 7 pul soru
      s:=bm[i,c];
      rax t:=1 jeb 1 gom i pul s:=md(s-(lm[i,t]*w[t]));
      w[i]:=md(s)
    nelo;
    rax i:=6 jeb -1 gom 0 pul soru
      s:=w[i];
      rax t:=i+1 jeb 1 gom 7 pul s:=md(s-(um[i,t]*res[t,c]));
      res[i,c]:=md(s*iu[i])
    nelo
  nelo;
  rax i:=1 jeb 1 gom 7 pul skn(1,res[i,7]); sks(1,"\n");
  rax c:=1 jeb 1 gom 7 pul skn(1,res[1,c]); sks(1,"\n");
  rax i:=1 jeb 1 gom 7 pul rax j:=1 jeb 1 gom 7 pul soru
    s:=0;
    rax k:=1 jeb 1 gom 7 pul s:=md(s+(a[i,k]*a[k,j]));
    cc[i,j]:=s
  nelo;
  tr:=0; tot:=0;
  rax i:=1 jeb 1 gom 7 pul rax j:=1 jeb 1 gom 7 pul soru
    tot:=tot+cc[i,j];
    kiv i=j dau tr:=tr+cc[i,j]
  nelo;
  skn(1,md(tr)); skn(1,md(tot)); sks(1,"\n");
  rax i:=1 jeb 1 gom 7 pul skn(1,um[i,i]); sks(1,"\n");
  reset;
  mulq(-3,1,0); mulq(7,1,0); mulq(-12,1,0); mulq(4,1,0);
  rax k:=0 jeb 1 gom 5 pul uc[k]:=cf[k];
  rax t:=0 jeb 1 gom 10 pul pc[t]:=md((29*t*t*t)+(17*t)+5);
  rax t:=0 jeb 1 gom 10 pul rr[t]:=pc[t];
  rax k:=9 jeb -1 gom 3 pul soru
    q:=rr[k];
    rax j:=0 jeb 1 gom 5 pul rr[(k-4)+j]:=md(rr[(k-4)+j]-(q*uc[j]))
  nelo;
  rax k:=0 jeb 1 gom 4 pul skn(1,rr[k]); sks(1,"\n");
  reset;
  mulq(-3,1,0); mulq(-12,1,0);
  skn(1,cf[0]); skn(1,cf[1]); sks(1,"\n");
  reset;
  mulq(-3,1,0); mulq(7,1,0); mulq(-12,1,0); mulq(4,1,0);
  mulq(-3,1,0); mulq(-12,1,0); mulq(9,5,1); mulq(-2,1,0);
  rax k:=0 jeb 1 gom 10 pul pv[k]:=cf[k];
  rax k:=0 jeb 1 gom 10 pul skn(1,pv[k]); sks(1,"\n")
nelo
```

Output:

```
26900 
27141 17936 28075 8942 23418 31100 
18962 10874 15853 31490 6811 3072 
10032 567 
23151 20438 18796 25190 28821 9121 
22200 28370 9775 30471 
36 31988 
18879 27403 5657 30364 7958 2120 1333 31940 31987 1
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_velm-s01](attempts/C_velm-s01.md) | no program | none | no program | no program in the reply: the replies used up the output limit before the program was complete | output-limit: no program: 'API Error: response exceeded the 32768 output token maximum' after 3 token-limit nudges (thinking ~131k tokens) |
| [C_velm-s02](attempts/C_velm-s02.md) | no program | none | no program | no program in the reply: the replies used up the output limit before the program was complete | output-limit: 131,072 tokens over several replies, no complete program |
| [C_velm-s03](attempts/C_velm-s03.md) | no program | none | no program | no program in the reply: the replies used up the output limit before the program was complete | output-limit: 131,072 tokens over several replies, no complete program |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | tr → rt-err×3 → ok → final ok | 92 lines, 6 procedures | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | rt-err → ran → rt-err → ran → rt-err×2 → ok → final ok | 155 lines, 12 procedures | none found by the automatic checks |  |
