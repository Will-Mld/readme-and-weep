# H1 Stack machine · Haiku 5.5 · C_velm · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s01.reasoning.md) · [Program files](C_velm-s01/)

**Result:** correct · time 113 s · 27,248 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `hard-haiku`.

## Answer: correct

**Quick review.** *What it is:* 90 lines, 3 procedures. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s01/answer.velm)

```velm
soru
tek pc, sp, rp, w, op, k, a, b, c, n, i, j, x, y, z, s, tmp, steps, running;
tek hup prog[0:200], M[0:100], st[0:1000], rs[0:1000];

dov push (v); tek v;
soru st[sp]:=v; sp:=sp+1 nelo;

tek dov pop;
soru sp:=sp-1; pop:=st[sp] nelo;

tek dov md (p1, p2); tek p1, p2;
soru tek r;
r:=p1-((p1%p2)*p2);
kiv r<0 dau r:=r+p2;
md:=r
nelo;

prog[0]:=1007; prog[1]:=10031; prog[2]:=1000; prog[3]:=10030; prog[4]:=9030; prog[5]:=1012; prog[6]:=15000; prog[7]:=14024;
prog[8]:=9031; prog[9]:=1037; prog[10]:=4000; prog[11]:=1011; prog[12]:=2000; prog[13]:=1101; prog[14]:=6000; prog[15]:=10031;
prog[16]:=9030; prog[17]:=9031; prog[18]:=12000; prog[19]:=9030; prog[20]:=1001; prog[21]:=2000; prog[22]:=10030; prog[23]:=13004;
prog[24]:=1000; prog[25]:=10030; prog[26]:=9030; prog[27]:=1012; prog[28]:=15000; prog[29]:=14045; prog[30]:=9030; prog[31]:=1012;
prog[32]:=2000; prog[33]:=9030; prog[34]:=11000; prog[35]:=1002; prog[36]:=4000; prog[37]:=9030; prog[38]:=3000; prog[39]:=12000;
prog[40]:=9030; prog[41]:=1001; prog[42]:=2000; prog[43]:=10030; prog[44]:=13026; prog[45]:=1000; prog[46]:=1012; prog[47]:=1012;
prog[48]:=20000; prog[49]:=16000; prog[50]:=1000; prog[51]:=1012; prog[52]:=22000; prog[53]:=1000; prog[54]:=1012; prog[55]:=1012;
prog[56]:=20000; prog[57]:=16000; prog[58]:=1000; prog[59]:=11000; prog[60]:=1011; prog[61]:=11000; prog[62]:=17142; prog[63]:=16000;
prog[64]:=1005; prog[65]:=11000; prog[66]:=1006; prog[67]:=11000; prog[68]:=4000; prog[69]:=1007; prog[70]:=11000; prog[71]:=1003;
prog[72]:=2000; prog[73]:=17142; prog[74]:=16000; prog[75]:=1014; prog[76]:=17152; prog[77]:=16000; prog[78]:=1009; prog[79]:=17152;
prog[80]:=16000; prog[81]:=1000; prog[82]:=10040; prog[83]:=1001; prog[84]:=10030; prog[85]:=9030; prog[86]:=1010; prog[87]:=15000;
prog[88]:=14116; prog[89]:=1001; prog[90]:=10041; prog[91]:=9041; prog[92]:=9030; prog[93]:=1001; prog[94]:=2000; prog[95]:=15000;
prog[96]:=14111; prog[97]:=9040; prog[98]:=9030; prog[99]:=9041; prog[100]:=4000; prog[101]:=9041; prog[102]:=2000; prog[103]:=1007;
prog[104]:=21000; prog[105]:=10040; prog[106]:=9041; prog[107]:=1001; prog[108]:=2000; prog[109]:=10041; prog[110]:=13091; prog[111]:=9030;
prog[112]:=1001; prog[113]:=2000; prog[114]:=10030; prog[115]:=13085; prog[116]:=9040; prog[117]:=16000; prog[118]:=9040; prog[119]:=9030;
prog[120]:=1003; prog[121]:=11000; prog[122]:=23000; prog[123]:=16000; prog[124]:=9040; prog[125]:=1007; prog[126]:=5000; prog[127]:=16000;
prog[128]:=1000; prog[129]:=9040; prog[130]:=3000; prog[131]:=1009; prog[132]:=5000; prog[133]:=16000; prog[134]:=1003; prog[135]:=1000;
prog[136]:=1002; prog[137]:=3000; prog[138]:=9040; prog[139]:=23000; prog[140]:=16000; prog[141]:=19000; prog[142]:=7000; prog[143]:=14150;
prog[144]:=7000; prog[145]:=10050; prog[146]:=6000; prog[147]:=9050; prog[148]:=8000; prog[149]:=13142; prog[150]:=3000; prog[151]:=18000;
prog[152]:=7000; prog[153]:=14162; prog[154]:=7000; prog[155]:=7000; prog[156]:=1001; prog[157]:=3000; prog[158]:=17152; prog[159]:=8000;
prog[160]:=21000; prog[161]:=18000; prog[162]:=1001; prog[163]:=2000; prog[164]:=18000;

i:=0;
i0: kiv i<64 dau soru M[i]:=0; i:=i+1; zaq i0 nelo;
pc:=0; sp:=0; rp:=0; steps:=0;

running:=1;
top: kiv running=1 dau soru
  w:=prog[pc]; pc:=pc+1; steps:=steps+1;
  op:=w%1000; k:=w-(1000*op);

  kiv op=1 dau push(k);
  kiv op=2 dau soru b:=pop; a:=pop; push(a+b) nelo;
  kiv op=3 dau soru b:=pop; a:=pop; push(a-b) nelo;
  kiv op=4 dau soru b:=pop; a:=pop; push(a*b) nelo;
  kiv op=5 dau soru b:=pop; a:=pop; push(a%b) nelo;
  kiv op=6 dau soru b:=pop; a:=pop; push(md(a,b)) nelo;
  kiv op=7 dau soru a:=pop; push(a); push(a) nelo;
  kiv op=8 dau soru b:=pop; a:=pop; push(b); push(a) nelo;
  kiv op=9 dau push(M[k]);
  kiv op=10 dau soru x:=pop; M[k]:=x nelo;
  kiv op=11 dau soru a:=pop; push(M[a]) nelo;
  kiv op=12 dau soru y:=pop; a:=pop; M[a]:=y nelo;
  kiv op=13 dau pc:=k;
  kiv op=14 dau soru x:=pop; kiv x=0 dau pc:=k nelo;
  kiv op=15 dau soru b:=pop; a:=pop; kiv a<b dau push(1) mez push(0) nelo;
  kiv op=16 dau soru x:=pop; skn(1,x); sks(1,"\n") nelo;
  kiv op=17 dau soru rs[rp]:=pc; rp:=rp+1; pc:=k nelo;
  kiv op=18 dau soru rp:=rp-1; pc:=rs[rp] nelo;
  kiv op=19 dau running:=0;
  kiv op=20 dau soru
    n:=pop; b:=pop; a:=pop; s:=0; i:=0;
    dl: kiv i<n dau soru s:=s+((M[a+i])*(M[b+i])); i:=i+1; zaq dl nelo;
    push(s)
  nelo;
  kiv op=21 dau soru z:=pop; y:=pop; x:=pop; push(md((x*y)+z, 10007)) nelo;
  kiv op=22 dau soru
    n:=pop; a:=pop; i:=0; j:=(n-1);
    rl: kiv i<j dau soru
      tmp:=M[a+i]; M[a+i]:=M[a+j]; M[a+j]:=tmp;
      i:=i+1; j:=j-1; zaq rl
    nelo
  nelo;
  kiv op=23 dau soru c:=pop; b:=pop; a:=pop; push((((3*a)+(2*b))-(5*c))) nelo;

  zaq top
nelo;

skn(1,steps); sks(1,"\n");
i:=0;
ol: kiv i<16 dau soru skn(1,M[i]); sks(1,"\n"); i:=i+1; zaq ol nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer pc , sp , rp , w , op , k , a , b , c , n , i , j , x , y , z , s , tmp , steps , running ;
integer array prog [ 0 : 199 ] , M [ 0 : 99 ] , st [ 0 : 999 ] , rs [ 0 : 999 ] ;

procedure push ( v ) ; value v ; integer v ;
begin st [ sp ] := v ; sp := sp + 1 end ;

integer procedure pop ;
begin sp := sp - 1 ; pop := st [ sp ] end ;

integer procedure md ( p1 , p2 ) ; value p1 , p2 ; integer p1 , p2 ;
begin integer r ;
r := p1 - ( ( p1 % p2 ) * p2 ) ;
if r < 0 then r := r + p2 ;
md := r
end ;

prog [ 0 ] := 1007 ; prog [ 1 ] := 10031 ; prog [ 2 ] := 1000 ; prog [ 3 ] := 10030 ; prog [ 4 ] := 9030 ; prog [ 5 ] := 1012 ; prog [ 6 ] := 15000 ; prog [ 7 ] := 14024 ;
prog [ 8 ] := 9031 ; prog [ 9 ] := 1037 ; prog [ 10 ] := 4000 ; prog [ 11 ] := 1011 ; prog [ 12 ] := 2000 ; prog [ 13 ] := 1101 ; prog [ 14 ] := 6000 ; prog [ 15 ] := 10031 ;
prog [ 16 ] := 9030 ; prog [ 17 ] := 9031 ; prog [ 18 ] := 12000 ; prog [ 19 ] := 9030 ; prog [ 20 ] := 1001 ; prog [ 21 ] := 2000 ; prog [ 22 ] := 10030 ; prog [ 23 ] := 13004 ;
prog [ 24 ] := 1000 ; prog [ 25 ] := 10030 ; prog [ 26 ] := 9030 ; prog [ 27 ] := 1012 ; prog [ 28 ] := 15000 ; prog [ 29 ] := 14045 ; prog [ 30 ] := 9030 ; prog [ 31 ] := 1012 ;
prog [ 32 ] := 2000 ; prog [ 33 ] := 9030 ; prog [ 34 ] := 11000 ; prog [ 35 ] := 1002 ; prog [ 36 ] := 4000 ; prog [ 37 ] := 9030 ; prog [ 38 ] := 3000 ; prog [ 39 ] := 12000 ;
prog [ 40 ] := 9030 ; prog [ 41 ] := 1001 ; prog [ 42 ] := 2000 ; prog [ 43 ] := 10030 ; prog [ 44 ] := 13026 ; prog [ 45 ] := 1000 ; prog [ 46 ] := 1012 ; prog [ 47 ] := 1012 ;
prog [ 48 ] := 20000 ; prog [ 49 ] := 16000 ; prog [ 50 ] := 1000 ; prog [ 51 ] := 1012 ; prog [ 52 ] := 22000 ; prog [ 53 ] := 1000 ; prog [ 54 ] := 1012 ; prog [ 55 ] := 1012 ;
prog [ 56 ] := 20000 ; prog [ 57 ] := 16000 ; prog [ 58 ] := 1000 ; prog [ 59 ] := 11000 ; prog [ 60 ] := 1011 ; prog [ 61 ] := 11000 ; prog [ 62 ] := 17142 ; prog [ 63 ] := 16000 ;
prog [ 64 ] := 1005 ; prog [ 65 ] := 11000 ; prog [ 66 ] := 1006 ; prog [ 67 ] := 11000 ; prog [ 68 ] := 4000 ; prog [ 69 ] := 1007 ; prog [ 70 ] := 11000 ; prog [ 71 ] := 1003 ;
prog [ 72 ] := 2000 ; prog [ 73 ] := 17142 ; prog [ 74 ] := 16000 ; prog [ 75 ] := 1014 ; prog [ 76 ] := 17152 ; prog [ 77 ] := 16000 ; prog [ 78 ] := 1009 ; prog [ 79 ] := 17152 ;
prog [ 80 ] := 16000 ; prog [ 81 ] := 1000 ; prog [ 82 ] := 10040 ; prog [ 83 ] := 1001 ; prog [ 84 ] := 10030 ; prog [ 85 ] := 9030 ; prog [ 86 ] := 1010 ; prog [ 87 ] := 15000 ;
prog [ 88 ] := 14116 ; prog [ 89 ] := 1001 ; prog [ 90 ] := 10041 ; prog [ 91 ] := 9041 ; prog [ 92 ] := 9030 ; prog [ 93 ] := 1001 ; prog [ 94 ] := 2000 ; prog [ 95 ] := 15000 ;
prog [ 96 ] := 14111 ; prog [ 97 ] := 9040 ; prog [ 98 ] := 9030 ; prog [ 99 ] := 9041 ; prog [ 100 ] := 4000 ; prog [ 101 ] := 9041 ; prog [ 102 ] := 2000 ; prog [ 103 ] := 1007 ;
prog [ 104 ] := 21000 ; prog [ 105 ] := 10040 ; prog [ 106 ] := 9041 ; prog [ 107 ] := 1001 ; prog [ 108 ] := 2000 ; prog [ 109 ] := 10041 ; prog [ 110 ] := 13091 ; prog [ 111 ] := 9030 ;
prog [ 112 ] := 1001 ; prog [ 113 ] := 2000 ; prog [ 114 ] := 10030 ; prog [ 115 ] := 13085 ; prog [ 116 ] := 9040 ; prog [ 117 ] := 16000 ; prog [ 118 ] := 9040 ; prog [ 119 ] := 9030 ;
prog [ 120 ] := 1003 ; prog [ 121 ] := 11000 ; prog [ 122 ] := 23000 ; prog [ 123 ] := 16000 ; prog [ 124 ] := 9040 ; prog [ 125 ] := 1007 ; prog [ 126 ] := 5000 ; prog [ 127 ] := 16000 ;
prog [ 128 ] := 1000 ; prog [ 129 ] := 9040 ; prog [ 130 ] := 3000 ; prog [ 131 ] := 1009 ; prog [ 132 ] := 5000 ; prog [ 133 ] := 16000 ; prog [ 134 ] := 1003 ; prog [ 135 ] := 1000 ;
prog [ 136 ] := 1002 ; prog [ 137 ] := 3000 ; prog [ 138 ] := 9040 ; prog [ 139 ] := 23000 ; prog [ 140 ] := 16000 ; prog [ 141 ] := 19000 ; prog [ 142 ] := 7000 ; prog [ 143 ] := 14150 ;
prog [ 144 ] := 7000 ; prog [ 145 ] := 10050 ; prog [ 146 ] := 6000 ; prog [ 147 ] := 9050 ; prog [ 148 ] := 8000 ; prog [ 149 ] := 13142 ; prog [ 150 ] := 3000 ; prog [ 151 ] := 18000 ;
prog [ 152 ] := 7000 ; prog [ 153 ] := 14162 ; prog [ 154 ] := 7000 ; prog [ 155 ] := 7000 ; prog [ 156 ] := 1001 ; prog [ 157 ] := 3000 ; prog [ 158 ] := 17152 ; prog [ 159 ] := 8000 ;
prog [ 160 ] := 21000 ; prog [ 161 ] := 18000 ; prog [ 162 ] := 1001 ; prog [ 163 ] := 2000 ; prog [ 164 ] := 18000 ;

i := 0 ;
i0 : if i < 64 then begin M [ i ] := 0 ; i := i + 1 ; goto i0 end ;
pc := 0 ; sp := 0 ; rp := 0 ; steps := 0 ;

running := 1 ;
top : if running = 1 then begin
w := prog [ pc ] ; pc := pc + 1 ; steps := steps + 1 ;
op := w % 1000 ; k := w - ( 1000 * op ) ;

if op = 1 then push ( k ) ;
if op = 2 then begin b := pop ; a := pop ; push ( a + b ) end ;
if op = 3 then begin b := pop ; a := pop ; push ( a - b ) end ;
if op = 4 then begin b := pop ; a := pop ; push ( a * b ) end ;
if op = 5 then begin b := pop ; a := pop ; push ( a % b ) end ;
if op = 6 then begin b := pop ; a := pop ; push ( md ( a , b ) ) end ;
if op = 7 then begin a := pop ; push ( a ) ; push ( a ) end ;
if op = 8 then begin b := pop ; a := pop ; push ( b ) ; push ( a ) end ;
if op = 9 then push ( M [ k ] ) ;
if op = 10 then begin x := pop ; M [ k ] := x end ;
if op = 11 then begin a := pop ; push ( M [ a ] ) end ;
if op = 12 then begin y := pop ; a := pop ; M [ a ] := y end ;
if op = 13 then pc := k ;
if op = 14 then begin x := pop ; if x = 0 then pc := k end ;
if op = 15 then begin b := pop ; a := pop ; if a < b then push ( 1 ) else push ( 0 ) end ;
if op = 16 then begin x := pop ; outinteger ( 1 , x ) ; outstring ( 1 , "\n" ) end ;
if op = 17 then begin rs [ rp ] := pc ; rp := rp + 1 ; pc := k end ;
if op = 18 then begin rp := rp - 1 ; pc := rs [ rp ] end ;
if op = 19 then running := 0 ;
if op = 20 then begin
n := pop ; b := pop ; a := pop ; s := 0 ; i := 0 ;
dl : if i < n then begin s := s + ( ( M [ a + i ] ) * ( M [ b + i ] ) ) ; i := i + 1 ; goto dl end ;
push ( s )
end ;
if op = 21 then begin z := pop ; y := pop ; x := pop ; push ( md ( ( x * y ) + z , 10007 ) ) end ;
if op = 22 then begin
n := pop ; a := pop ; i := 0 ; j := ( n - 1 ) ;
rl : if i < j then begin
tmp := M [ a + i ] ; M [ a + i ] := M [ a + j ] ; M [ a + j ] := tmp ;
i := i + 1 ; j := j - 1 ; goto rl
end
end ;
if op = 23 then begin c := pop ; b := pop ; a := pop ; push ( ( ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) ) ) end ;

goto top
end ;

outinteger ( 1 , steps ) ; outstring ( 1 , "\n" ) ;
i := 0 ;
ol : if i < 16 then begin outinteger ( 1 , M [ i ] ) ; outstring ( 1 , "\n" ) ; i := i + 1 ; goto ol end
end
```

</details>

Program output:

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


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru
tek pc, sp, rp, w, op, k, a, b, c, n, i, j, x, y, z, s, tmp, steps, running;
tek hup prog[0:200], M[0:100], st[0:1000], rs[0:1000];

dov push (v); tek v;
soru st[sp]:=v; sp:=sp+1 nelo;

tek dov pop;
soru sp:=sp-1; pop:=st[sp] nelo;

tek dov md (p1, p2); tek p1, p2;
soru tek r;
r:=p1-((p1%p2)*p2);
kiv r<0 dau r:=r+p2;
md:=r
nelo;

prog[0]:=1007; prog[1]:=10031; prog[2]:=1000; prog[3]:=10030; prog[4]:=9030; prog[5]:=1012; prog[6]:=15000; prog[7]:=14024;
prog[8]:=9031; prog[9]:=1037; prog[10]:=4000; prog[11]:=1011; prog[12]:=2000; prog[13]:=1101; prog[14]:=6000; prog[15]:=10031;
prog[16]:=9030; prog[17]:=9031; prog[18]:=12000; prog[19]:=9030; prog[20]:=1001; prog[21]:=2000; prog[22]:=10030; prog[23]:=13004;
prog[24]:=1000; prog[25]:=10030; prog[26]:=9030; prog[27]:=1012; prog[28]:=15000; prog[29]:=14045; prog[30]:=9030; prog[31]:=1012;
prog[32]:=2000; prog[33]:=9030; prog[34]:=11000; prog[35]:=1002; prog[36]:=4000; prog[37]:=9030; prog[38]:=3000; prog[39]:=12000;
prog[40]:=9030; prog[41]:=1001; prog[42]:=2000; prog[43]:=10030; prog[44]:=13026; prog[45]:=1000; prog[46]:=1012; prog[47]:=1012;
prog[48]:=20000; prog[49]:=16000; prog[50]:=1000; prog[51]:=1012; prog[52]:=22000; prog[53]:=1000; prog[54]:=1012; prog[55]:=1012;
prog[56]:=20000; prog[57]:=16000; prog[58]:=1000; prog[59]:=11000; prog[60]:=1011; prog[61]:=11000; prog[62]:=17142; prog[63]:=16000;
prog[64]:=1005; prog[65]:=11000; prog[66]:=1006; prog[67]:=11000; prog[68]:=4000; prog[69]:=1007; prog[70]:=11000; prog[71]:=1003;
prog[72]:=2000; prog[73]:=17142; prog[74]:=16000; prog[75]:=1014; prog[76]:=17152; prog[77]:=16000; prog[78]:=1009; prog[79]:=17152;
prog[80]:=16000; prog[81]:=1000; prog[82]:=10040; prog[83]:=1001; prog[84]:=10030; prog[85]:=9030; prog[86]:=1010; prog[87]:=15000;
prog[88]:=14116; prog[89]:=1001; prog[90]:=10041; prog[91]:=9041; prog[92]:=9030; prog[93]:=1001; prog[94]:=2000; prog[95]:=15000;
prog[96]:=14111; prog[97]:=9040; prog[98]:=9030; prog[99]:=9041; prog[100]:=4000; prog[101]:=9041; prog[102]:=2000; prog[103]:=1007;
prog[104]:=21000; prog[105]:=10040; prog[106]:=9041; prog[107]:=1001; prog[108]:=2000; prog[109]:=10041; prog[110]:=13091; prog[111]:=9030;
prog[112]:=1001; prog[113]:=2000; prog[114]:=10030; prog[115]:=13085; prog[116]:=9040; prog[117]:=16000; prog[118]:=9040; prog[119]:=9030;
prog[120]:=1003; prog[121]:=11000; prog[122]:=23000; prog[123]:=16000; prog[124]:=9040; prog[125]:=1007; prog[126]:=5000; prog[127]:=16000;
prog[128]:=1000; prog[129]:=9040; prog[130]:=3000; prog[131]:=1009; prog[132]:=5000; prog[133]:=16000; prog[134]:=1003; prog[135]:=1000;
prog[136]:=1002; prog[137]:=3000; prog[138]:=9040; prog[139]:=23000; prog[140]:=16000; prog[141]:=19000; prog[142]:=7000; prog[143]:=14150;
prog[144]:=7000; prog[145]:=10050; prog[146]:=6000; prog[147]:=9050; prog[148]:=8000; prog[149]:=13142; prog[150]:=3000; prog[151]:=18000;
prog[152]:=7000; prog[153]:=14162; prog[154]:=7000; prog[155]:=7000; prog[156]:=1001; prog[157]:=3000; prog[158]:=17152; prog[159]:=8000;
prog[160]:=21000; prog[161]:=18000; prog[162]:=1001; prog[163]:=2000; prog[164]:=18000;

i:=0;
i0: kiv i<64 dau soru M[i]:=0; i:=i+1; zaq i0 nelo;
pc:=0; sp:=0; rp:=0; steps:=0;

running:=1;
top: kiv running=1 dau soru
  w:=prog[pc]; pc:=pc+1; steps:=steps+1;
  op:=w%1000; k:=w-(1000*op);

  kiv op=1 dau push(k);
  kiv op=2 dau soru b:=pop; a:=pop; push(a+b) nelo;
  kiv op=3 dau soru b:=pop; a:=pop; push(a-b) nelo;
  kiv op=4 dau soru b:=pop; a:=pop; push(a*b) nelo;
  kiv op=5 dau soru b:=pop; a:=pop; push(a%b) nelo;
  kiv op=6 dau soru b:=pop; a:=pop; push(md(a,b)) nelo;
  kiv op=7 dau soru a:=pop; push(a); push(a) nelo;
  kiv op=8 dau soru b:=pop; a:=pop; push(b); push(a) nelo;
  kiv op=9 dau push(M[k]);
  kiv op=10 dau soru x:=pop; M[k]:=x nelo;
  kiv op=11 dau soru a:=pop; push(M[a]) nelo;
  kiv op=12 dau soru y:=pop; a:=pop; M[a]:=y nelo;
  kiv op=13 dau pc:=k;
  kiv op=14 dau soru x:=pop; kiv x=0 dau pc:=k nelo;
  kiv op=15 dau soru b:=pop; a:=pop; kiv a<b dau push(1) mez push(0) nelo;
  kiv op=16 dau soru x:=pop; skn(1,x); sks(1,"\n") nelo;
  kiv op=17 dau soru rs[rp]:=pc; rp:=rp+1; pc:=k nelo;
  kiv op=18 dau soru rp:=rp-1; pc:=rs[rp] nelo;
  kiv op=19 dau running:=0;
  kiv op=20 dau soru
    n:=pop; b:=pop; a:=pop; s:=0; i:=0;
    dl: kiv i<n dau soru s:=s+((M[a+i])*(M[b+i])); i:=i+1; zaq dl nelo;
    push(s)
  nelo;
  kiv op=21 dau soru z:=pop; y:=pop; x:=pop; push(md((x*y)+z, 10007)) nelo;
  kiv op=22 dau soru
    n:=pop; a:=pop; i:=0; j:=(n-1);
    rl: kiv i<j dau soru
      tmp:=M[a+i]; M[a+i]:=M[a+j]; M[a+j]:=tmp;
      i:=i+1; j:=j-1; zaq rl
    nelo
  nelo;
  kiv op=23 dau soru c:=pop; b:=pop; a:=pop; push((((3*a)+(2*b))-(5*c))) nelo;

  zaq top
nelo;

skn(1,steps); sks(1,"\n");
i:=0;
ol: kiv i<16 dau soru skn(1,M[i]); sks(1,"\n"); i:=i+1; zaq ol nelo
nelo
```

I could not compile or run this here, so it is untested. The program follows the report's rules, including the right-to-left operator evaluation, so every compound arithmetic expression is parenthesized. The `skn` procedure writes a trailing space after each number.
````

</details>
