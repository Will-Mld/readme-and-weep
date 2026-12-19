# H3 By-name side effects · Haiku 5.5 · C_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s03.reasoning.md) · [Program files](C_velm-s03/)

**Result:** rejected by the translator · time 122 s · 28,769 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `hard-haiku`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 71 lines. *Main pitfalls:* rejected by the Velm translator: `line 63: ';' or 'nelo' expected, found ')'`.

File: [answer.velm](C_velm-s03/answer.velm)

```velm
soru
tek c, i, j, k, m, v;
tek hup w[1:9];

tek dov F(x); tek x;
soru c:=c+1; F:=(x*c)+3 nelo;

tek dov Md(aa, md); tek aa, md;
soru tek r;
r:=aa-(md*(aa%md));
kiv r<0 dau r:=r+md;
Md:=r
nelo;

tek dov S(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
soru tek total;
total:=0; d:=lo;
L1: kiv d>hi dau zaq Done;
total:=total+e; d:=d+1; zaq L1;
Done: S:=total
nelo;

tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
soru tek best, t;
d:=lo; best:=e; d:=lo+1;
L2: kiv d>hi dau zaq Done2;
t:=e; kiv t>best dau best:=t;
d:=d+1; zaq L2;
Done2: Mx:=best
nelo;

tek dov It(d, init, n, e); vok d, e; tek d, init, n, e;
soru tek ct;
d:=init; ct:=0;
L3: kiv ct>=n dau zaq Done3;
d:=e; ct:=ct+1; zaq L3;
Done3: It:=d
nelo;

tek dov Inc(x, s); vok x; tek x, s;
soru x:=x+s; Inc:=x nelo;

tek dov Rc(n, x); vok x; tek n, x;
kiv n=0 dau Rc:=x+x mez Rc:=Rc(n-1,(3*x)-n);

dov Swap(x, y); vok x, y; tek x, y;
soru tek t; t:=x; x:=y; y:=t nelo;

dov Pn(x); tek x;
soru skn(1,x); sks(1,"\n") nelo;

c:=0; i:=0; j:=0; k:=0; m:=0; v:=0;
w[1]:=10; w[2]:=6; w[3]:=1; w[4]:=6;
w[5]:=10; w[6]:=2; w[7]:=4; w[8]:=5;

Pn(S(i,1,6,F(i)+(w[i]*i))); Pn(c);
Pn(S(i,1,4,S(j,i,5,(F(j-i)*2)-j))); Pn(c);
Pn(It(v,3,6,Md(((7*v)-F(v))+(3*v),10007))); Pn(c);
Pn(Mx(k,1,7,S(i,1,k,(F(i)*k)-w[i]))); Pn(c);
Pn(Rc(5,F(2))); Pn(c);
Pn(Rc(4,S(i,1,3,F(i)+i))); Pn(c);
m:=10;
Pn(S(i,1,5,(3*i)+(Inc(m,i)*2)))); Pn(m);
i:=3;
Swap(i,w[i]);
Pn(i);
Pn(w[1]); Pn(w[2]); Pn(w[3]); Pn(w[4]);
Pn(w[5]); Pn(w[6]); Pn(w[7]); Pn(w[8]);
Pn(c)
nelo
```

Translator messages:

```
line 63: ';' or 'nelo' expected, found ')'
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru
tek c, i, j, k, m, v;
tek hup w[1:9];

tek dov F(x); tek x;
soru c:=c+1; F:=(x*c)+3 nelo;

tek dov Md(aa, md); tek aa, md;
soru tek r;
r:=aa-(md*(aa%md));
kiv r<0 dau r:=r+md;
Md:=r
nelo;

tek dov S(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
soru tek total;
total:=0; d:=lo;
L1: kiv d>hi dau zaq Done;
total:=total+e; d:=d+1; zaq L1;
Done: S:=total
nelo;

tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
soru tek best, t;
d:=lo; best:=e; d:=lo+1;
L2: kiv d>hi dau zaq Done2;
t:=e; kiv t>best dau best:=t;
d:=d+1; zaq L2;
Done2: Mx:=best
nelo;

tek dov It(d, init, n, e); vok d, e; tek d, init, n, e;
soru tek ct;
d:=init; ct:=0;
L3: kiv ct>=n dau zaq Done3;
d:=e; ct:=ct+1; zaq L3;
Done3: It:=d
nelo;

tek dov Inc(x, s); vok x; tek x, s;
soru x:=x+s; Inc:=x nelo;

tek dov Rc(n, x); vok x; tek n, x;
kiv n=0 dau Rc:=x+x mez Rc:=Rc(n-1,(3*x)-n);

dov Swap(x, y); vok x, y; tek x, y;
soru tek t; t:=x; x:=y; y:=t nelo;

dov Pn(x); tek x;
soru skn(1,x); sks(1,"\n") nelo;

c:=0; i:=0; j:=0; k:=0; m:=0; v:=0;
w[1]:=10; w[2]:=6; w[3]:=1; w[4]:=6;
w[5]:=10; w[6]:=2; w[7]:=4; w[8]:=5;

Pn(S(i,1,6,F(i)+(w[i]*i))); Pn(c);
Pn(S(i,1,4,S(j,i,5,(F(j-i)*2)-j))); Pn(c);
Pn(It(v,3,6,Md(((7*v)-F(v))+(3*v),10007))); Pn(c);
Pn(Mx(k,1,7,S(i,1,k,(F(i)*k)-w[i]))); Pn(c);
Pn(Rc(5,F(2))); Pn(c);
Pn(Rc(4,S(i,1,3,F(i)+i))); Pn(c);
m:=10;
Pn(S(i,1,5,(3*i)+(Inc(m,i)*2)))); Pn(m);
i:=3;
Swap(i,w[i]);
Pn(i);
Pn(w[1]); Pn(w[2]); Pn(w[3]); Pn(w[4]);
Pn(w[5]); Pn(w[6]); Pn(w[7]); Pn(w[8]);
Pn(c)
nelo
```
````

</details>
