# H1 Stack machine · Haiku 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** correct · time 107 s · 27,587 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `hard-haiku`.

## Answer: correct

**Quick review.** *What it is:* 83 lines, 0 procedures. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s02/answer.velm)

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

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer pc , sp , rp , steps , w , op , k , a , b , c , x , y , z , n , i , j , t , q , r ;
integer array P [ 0 : 164 ] , S [ 0 : 999 ] , R [ 0 : 999 ] , M [ 0 : 63 ] ;
pc := 0 ; sp := 0 ; rp := 0 ; steps := 0 ;
begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
P [ 0 ] := 1007 ; P [ 1 ] := 10031 ; P [ 2 ] := 1000 ; P [ 3 ] := 10030 ; P [ 4 ] := 9030 ; P [ 5 ] := 1012 ; P [ 6 ] := 15000 ; P [ 7 ] := 14024 ; P [ 8 ] := 9031 ; P [ 9 ] := 1037 ;
P [ 10 ] := 4000 ; P [ 11 ] := 1011 ; P [ 12 ] := 2000 ; P [ 13 ] := 1101 ; P [ 14 ] := 6000 ; P [ 15 ] := 10031 ; P [ 16 ] := 9030 ; P [ 17 ] := 9031 ; P [ 18 ] := 12000 ; P [ 19 ] := 9030 ;
P [ 20 ] := 1001 ; P [ 21 ] := 2000 ; P [ 22 ] := 10030 ; P [ 23 ] := 13004 ; P [ 24 ] := 1000 ; P [ 25 ] := 10030 ; P [ 26 ] := 9030 ; P [ 27 ] := 1012 ; P [ 28 ] := 15000 ; P [ 29 ] := 14045 ;
P [ 30 ] := 9030 ; P [ 31 ] := 1012 ; P [ 32 ] := 2000 ; P [ 33 ] := 9030 ; P [ 34 ] := 11000 ; P [ 35 ] := 1002 ; P [ 36 ] := 4000 ; P [ 37 ] := 9030 ; P [ 38 ] := 3000 ; P [ 39 ] := 12000 ;
P [ 40 ] := 9030 ; P [ 41 ] := 1001 ; P [ 42 ] := 2000 ; P [ 43 ] := 10030 ; P [ 44 ] := 13026 ; P [ 45 ] := 1000 ; P [ 46 ] := 1012 ; P [ 47 ] := 1012 ; P [ 48 ] := 20000 ; P [ 49 ] := 16000 ;
P [ 50 ] := 1000 ; P [ 51 ] := 1012 ; P [ 52 ] := 22000 ; P [ 53 ] := 1000 ; P [ 54 ] := 1012 ; P [ 55 ] := 1012 ; P [ 56 ] := 20000 ; P [ 57 ] := 16000 ; P [ 58 ] := 1000 ; P [ 59 ] := 11000 ;
P [ 60 ] := 1011 ; P [ 61 ] := 11000 ; P [ 62 ] := 17142 ; P [ 63 ] := 16000 ; P [ 64 ] := 1005 ; P [ 65 ] := 11000 ; P [ 66 ] := 1006 ; P [ 67 ] := 11000 ; P [ 68 ] := 4000 ; P [ 69 ] := 1007 ;
P [ 70 ] := 11000 ; P [ 71 ] := 1003 ; P [ 72 ] := 2000 ; P [ 73 ] := 17142 ; P [ 74 ] := 16000 ; P [ 75 ] := 1014 ; P [ 76 ] := 17152 ; P [ 77 ] := 16000 ; P [ 78 ] := 1009 ; P [ 79 ] := 17152 ;
P [ 80 ] := 16000 ; P [ 81 ] := 1000 ; P [ 82 ] := 10040 ; P [ 83 ] := 1001 ; P [ 84 ] := 10030 ; P [ 85 ] := 9030 ; P [ 86 ] := 1010 ; P [ 87 ] := 15000 ; P [ 88 ] := 14116 ; P [ 89 ] := 1001 ;
P [ 90 ] := 10041 ; P [ 91 ] := 9041 ; P [ 92 ] := 9030 ; P [ 93 ] := 1001 ; P [ 94 ] := 2000 ; P [ 95 ] := 15000 ; P [ 96 ] := 14111 ; P [ 97 ] := 9040 ; P [ 98 ] := 9030 ; P [ 99 ] := 9041 ;
P [ 100 ] := 4000 ; P [ 101 ] := 9041 ; P [ 102 ] := 2000 ; P [ 103 ] := 1007 ; P [ 104 ] := 21000 ; P [ 105 ] := 10040 ; P [ 106 ] := 9041 ; P [ 107 ] := 1001 ; P [ 108 ] := 2000 ; P [ 109 ] := 10041 ;
P [ 110 ] := 13091 ; P [ 111 ] := 9030 ; P [ 112 ] := 1001 ; P [ 113 ] := 2000 ; P [ 114 ] := 10030 ; P [ 115 ] := 13085 ; P [ 116 ] := 9040 ; P [ 117 ] := 16000 ; P [ 118 ] := 9040 ; P [ 119 ] := 9030 ;
P [ 120 ] := 1003 ; P [ 121 ] := 11000 ; P [ 122 ] := 23000 ; P [ 123 ] := 16000 ; P [ 124 ] := 9040 ; P [ 125 ] := 1007 ; P [ 126 ] := 5000 ; P [ 127 ] := 16000 ; P [ 128 ] := 1000 ; P [ 129 ] := 9040 ;
P [ 130 ] := 3000 ; P [ 131 ] := 1009 ; P [ 132 ] := 5000 ; P [ 133 ] := 16000 ; P [ 134 ] := 1003 ; P [ 135 ] := 1000 ; P [ 136 ] := 1002 ; P [ 137 ] := 3000 ; P [ 138 ] := 9040 ; P [ 139 ] := 23000 ;
P [ 140 ] := 16000 ; P [ 141 ] := 19000 ; P [ 142 ] := 7000 ; P [ 143 ] := 14150 ; P [ 144 ] := 7000 ; P [ 145 ] := 10050 ; P [ 146 ] := 6000 ; P [ 147 ] := 9050 ; P [ 148 ] := 8000 ; P [ 149 ] := 13142 ;
P [ 150 ] := 3000 ; P [ 151 ] := 18000 ; P [ 152 ] := 7000 ; P [ 153 ] := 14162 ; P [ 154 ] := 7000 ; P [ 155 ] := 7000 ; P [ 156 ] := 1001 ; P [ 157 ] := 3000 ; P [ 158 ] := 17152 ; P [ 159 ] := 8000 ;
P [ 160 ] := 21000 ; P [ 161 ] := 18000 ; P [ 162 ] := 1001 ; P [ 163 ] := 2000 ; P [ 164 ] := 18000 ;
TOP : w := P [ pc ] ; pc := pc + 1 ; steps := steps + 1 ; op := w % 1000 ; k := w - ( 1000 * op ) ;
if op = 1 then goto L1 ;
if op = 2 then goto L2 ;
if op = 3 then goto L3 ;
if op = 4 then goto L4 ;
if op = 5 then goto L5 ;
if op = 6 then goto L6 ;
if op = 7 then goto L7 ;
if op = 8 then goto L8 ;
if op = 9 then goto L9 ;
if op = 10 then goto L10 ;
if op = 11 then goto L11 ;
if op = 12 then goto L12 ;
if op = 13 then goto L13 ;
if op = 14 then goto L14 ;
if op = 15 then goto L15 ;
if op = 16 then goto L16 ;
if op = 17 then goto L17 ;
if op = 18 then goto L18 ;
if op = 19 then goto FIN ;
if op = 20 then goto L20 ;
if op = 21 then goto L21 ;
if op = 22 then goto L22 ;
if op = 23 then goto L23 ;
goto TOP ;
L1 : S [ sp ] := k ; sp := sp + 1 ; goto TOP ;
L2 : sp := sp - 1 ; S [ sp - 1 ] := S [ sp - 1 ] + S [ sp ] ; goto TOP ;
L3 : sp := sp - 1 ; S [ sp - 1 ] := S [ sp - 1 ] - S [ sp ] ; goto TOP ;
L4 : sp := sp - 1 ; S [ sp - 1 ] := S [ sp - 1 ] * S [ sp ] ; goto TOP ;
L5 : sp := sp - 1 ; S [ sp - 1 ] := S [ sp - 1 ] % S [ sp ] ; goto TOP ;
L6 : sp := sp - 1 ; a := S [ sp - 1 ] ; b := S [ sp ] ; q := a % b ; r := a - ( q * b ) ; if r < 0 then r := r + b ; S [ sp - 1 ] := r ; goto TOP ;
L7 : S [ sp ] := S [ sp - 1 ] ; sp := sp + 1 ; goto TOP ;
L8 : t := S [ sp - 1 ] ; S [ sp - 1 ] := S [ sp - 2 ] ; S [ sp - 2 ] := t ; goto TOP ;
L9 : S [ sp ] := M [ k ] ; sp := sp + 1 ; goto TOP ;
L10 : sp := sp - 1 ; M [ k ] := S [ sp ] ; goto TOP ;
L11 : S [ sp - 1 ] := M [ S [ sp - 1 ] ] ; goto TOP ;
L12 : M [ S [ sp - 2 ] ] := S [ sp - 1 ] ; sp := sp - 2 ; goto TOP ;
L13 : pc := k ; goto TOP ;
L14 : sp := sp - 1 ; if S [ sp ] = 0 then pc := k ; goto TOP ;
L15 : sp := sp - 1 ; t := 0 ; if S [ sp - 1 ] < S [ sp ] then t := 1 ; S [ sp - 1 ] := t ; goto TOP ;
L16 : sp := sp - 1 ; outinteger ( 1 , S [ sp ] ) ; outstring ( 1 , "\n" ) ; goto TOP ;
L17 : R [ rp ] := pc ; rp := rp + 1 ; pc := k ; goto TOP ;
L18 : rp := rp - 1 ; pc := R [ rp ] ; goto TOP ;
L20 : n := S [ sp - 1 ] ; b := S [ sp - 2 ] ; a := S [ sp - 3 ] ; sp := sp - 3 ; x := 0 ; i := 0 ;
DOTL : if i < n then begin x := x + ( M [ a + i ] * M [ b + i ] ) ; i := i + 1 ; goto DOTL end ;
S [ sp ] := x ; sp := sp + 1 ; goto TOP ;
L21 : z := S [ sp - 1 ] ; y := S [ sp - 2 ] ; x := S [ sp - 3 ] ; sp := sp - 2 ;
q := x % 10007 ; x := x - ( q * 10007 ) ; if x < 0 then x := x + 10007 ;
q := y % 10007 ; y := y - ( q * 10007 ) ; if y < 0 then y := y + 10007 ;
q := z % 10007 ; z := z - ( q * 10007 ) ; if z < 0 then z := z + 10007 ;
t := ( x * y ) + z ; q := t % 10007 ; t := t - ( q * 10007 ) ; if t < 0 then t := t + 10007 ;
S [ sp - 1 ] := t ; goto TOP ;
L22 : n := S [ sp - 1 ] ; a := S [ sp - 2 ] ; sp := sp - 2 ; i := 0 ; j := n - 1 ;
REVL : if i < j then begin t := M [ a + i ] ; M [ a + i ] := M [ a + j ] ; M [ a + j ] := t ; i := i + 1 ; j := j - 1 ; goto REVL end ;
goto TOP ;
L23 : c := S [ sp - 1 ] ; b := S [ sp - 2 ] ; a := S [ sp - 3 ] ; sp := sp - 2 ;
t := ( 3 * a ) + ( 2 * b ) ; S [ sp - 1 ] := t - ( 5 * c ) ; goto TOP ;
FIN : outinteger ( 1 , steps ) ; outstring ( 1 , "\n" ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do begin outinteger ( 1 , M [ i ] ) ; outstring ( 1 , "\n" ) end end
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

I could not compile or run this program here, so it is untested. Two things to check against the translator: `skn` writes a trailing space after each number, and all operators in Velm have equal precedence and associate right-to-left, so I parenthesized every compound expression.
````

</details>
