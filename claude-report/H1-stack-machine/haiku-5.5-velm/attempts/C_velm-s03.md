# H1 Stack machine · Haiku 5.5 · C_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s03.reasoning.md) · [Program files](C_velm-s03/)

**Result:** wrong output · time 125 s · 31,352 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `hard-haiku`.

## Answer: wrong output

**Quick review.** *What it is:* 69 lines, 3 procedures. *Main pitfalls:* printed 28 numbers, 21 of 28 right; first wrong: #5 is 5524, expected 7314.

File: [answer.velm](C_velm-s03/answer.velm)

```velm
soru
tek pc, sp, rp, op, k, w, nsteps, ea, eb, ec, ex, ey, ez, en, ei, ej, es, tmp, i;
tek hup P[0:165], M[0:64], S[0:4096], R[0:1024];
dov push (v); tek v;
soru S[sp]:=v; sp:=sp+1 nelo;
tek dov pop;
soru sp:=sp-1; pop:=S[sp] nelo;
tek dov md (u, q); tek u, q;
soru tek rr; rr:=u-q*(u%q); kiv rr<0 dau rr:=rr+q; md:=rr nelo;

pc:=0; sp:=0; rp:=0; nsteps:=0;
i:=0;
IN: kiv i<64 dau soru M[i]:=0; i:=i+1; zaq IN nelo;

P[0]:=1007; P[1]:=10031; P[2]:=1000; P[3]:=10030; P[4]:=9030; P[5]:=1012; P[6]:=15000; P[7]:=14024;
P[8]:=9031; P[9]:=1037; P[10]:=4000; P[11]:=1011; P[12]:=2000; P[13]:=1101; P[14]:=6000; P[15]:=10031;
P[16]:=9030; P[17]:=9031; P[18]:=12000; P[19]:=9030; P[20]:=1001; P[21]:=2000; P[22]:=10030; P[23]:=13004;
P[24]:=1000; P[25]:=10030; P[26]:=9030; P[27]:=1012; P[28]:=15000; P[29]:=14045; P[30]:=9030; P[31]:=1012;
P[32]:=2000; P[33]:=9030; P[34]:=11000; P[35]:=1002; P[36]:=4000; P[37]:=9030; P[38]:=3000; P[39]:=12000;
P[40]:=9030; P[41]:=1001; P[42]:=2000; P[43]:=10030; P[44]:=13026; P[45]:=1000; P[46]:=1012; P[47]:=1012;
P[48]:=20000; P[49]:=16000; P[50]:=1000; P[51]:=1012; P[52]:=22000; P[53]:=1000; P[54]:=1012; P[55]:=1012;
P[56]:=20000; P[57]:=16000; P[58]:=1000; P[59]:=11000; P[60]:=1011; P[61]:=11000; P[62]:=17142; P[63]:=16000;
P[64]:=1005; P[65]:=11000; P[66]:=1006; P[67]:=11000; P[68]:=4000; P[69]:=1007; P[70]:=11000; P[71]:=1003;
P[72]:=2000; P[73]:=17142; P[74]:=16000; P[75]:=1014; P[76]:=17152; P[77]:=16000; P[78]:=1009; P[79]:=17152;
P[80]:=16000; P[81]:=1000; P[82]:=10040; P[83]:=1001; P[84]:=10030; P[85]:=9030; P[86]:=1010; P[87]:=15000;
P[88]:=14116; P[89]:=1001; P[90]:=10041; P[91]:=9041; P[92]:=9030; P[93]:=1001; P[94]:=2000; P[95]:=15000;
P[96]:=14111; P[97]:=9040; P[98]:=9030; P[99]:=9041; P[100]:=4000; P[101]:=9041; P[102]:=2000; P[103]:=1007;
P[104]:=21000; P[105]:=10040; P[106]:=9041; P[107]:=1001; P[108]:=2000; P[109]:=10041; P[110]:=13091; P[111]:=9030;
P[112]:=1001; P[113]:=2000; P[114]:=10030; P[115]:=13085; P[116]:=9040; P[117]:=16000; P[118]:=9040; P[119]:=9030;
P[120]:=1003; P[121]:=11000; P[122]:=23000; P[123]:=16000; P[124]:=9040; P[125]:=1007; P[126]:=5000; P[127]:=16000;
P[128]:=1000; P[129]:=9040; P[130]:=3000; P[131]:=1009; P[132]:=5000; P[133]:=16000; P[134]:=1003; P[135]:=1000;
P[136]:=1002; P[137]:=3000; P[138]:=9040; P[139]:=23000; P[140]:=16000; P[141]:=19000; P[142]:=7000; P[143]:=14150;
P[144]:=7000; P[145]:=10050; P[146]:=6000; P[147]:=9050; P[148]:=8000; P[149]:=13142; P[150]:=3000; P[151]:=18000;
P[152]:=7000; P[153]:=14162; P[154]:=7000; P[155]:=7000; P[156]:=1001; P[157]:=3000; P[158]:=17152; P[159]:=8000;
P[160]:=21000; P[161]:=18000; P[162]:=1001; P[163]:=2000; P[164]:=18000;

Fetch: nsteps:=nsteps+1; w:=P[pc]; pc:=pc+1; op:=w%1000; k:=w-1000*op;
kiv op=19 dau soru zaq Halt nelo
mez kiv op=1 dau push(k)
mez kiv op=2 dau soru eb:=pop; ea:=pop; push(ea+eb) nelo
mez kiv op=3 dau soru eb:=pop; ea:=pop; push(ea-eb) nelo
mez kiv op=4 dau soru eb:=pop; ea:=pop; push(ea*eb) nelo
mez kiv op=5 dau soru eb:=pop; ea:=pop; push(ea%eb) nelo
mez kiv op=6 dau soru eb:=pop; ea:=pop; push(md(ea,eb)) nelo
mez kiv op=7 dau soru ea:=pop; push(ea); push(ea) nelo
mez kiv op=8 dau soru eb:=pop; ea:=pop; push(eb); push(ea) nelo
mez kiv op=9 dau push(M[k])
mez kiv op=10 dau soru ea:=pop; M[k]:=ea nelo
mez kiv op=11 dau soru ea:=pop; push(M[ea]) nelo
mez kiv op=12 dau soru eb:=pop; ea:=pop; M[ea]:=eb nelo
mez kiv op=13 dau pc:=k
mez kiv op=14 dau soru ea:=pop; kiv ea=0 dau pc:=k nelo
mez kiv op=15 dau soru eb:=pop; ea:=pop; kiv ea<eb dau push(1) mez push(0) nelo
mez kiv op=16 dau soru ea:=pop; skn(1,ea); sks(1,"\n") nelo
mez kiv op=17 dau soru R[rp]:=pc; rp:=rp+1; pc:=k nelo
mez kiv op=18 dau soru rp:=rp-1; pc:=R[rp] nelo
mez kiv op=20 dau soru en:=pop; eb:=pop; ea:=pop; es:=0; ei:=0;
    DL: kiv ei<en dau soru es:=es+M[ea+ei]*M[eb+ei]; ei:=ei+1; zaq DL nelo;
    push(es) nelo
mez kiv op=21 dau soru ez:=pop; ey:=pop; ex:=pop; push(md(ex*ey+ez,10007)) nelo
mez kiv op=22 dau soru en:=pop; ea:=pop; ei:=0; ej:=en-1;
    RV: kiv ei<ej dau soru tmp:=M[ea+ei]; M[ea+ei]:=M[ea+ej]; M[ea+ej]:=tmp; ei:=ei+1; ej:=ej-1; zaq RV nelo nelo
mez kiv op=23 dau soru ec:=pop; eb:=pop; ea:=pop; push(3*ea+2*eb-5*ec) nelo;
zaq Fetch;

Halt: skn(1,nsteps); sks(1,"\n");
i:=0;
FO: kiv i<16 dau soru skn(1,M[i]); sks(1,"\n"); i:=i+1; zaq FO nelo nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer pc , sp , rp , op , k , w , nsteps , ea , eb , ec , ex , ey , ez , en , ei , ej , es , tmp , i ;
integer array P [ 0 : 164 ] , M [ 0 : 63 ] , S [ 0 : 4095 ] , R [ 0 : 1023 ] ;
procedure push ( v ) ; value v ; integer v ;
begin S [ sp ] := v ; sp := sp + 1 end ;
integer procedure pop ;
begin sp := sp - 1 ; pop := S [ sp ] end ;
integer procedure md ( u , q ) ; value u , q ; integer u , q ;
begin integer rr ; rr := u - ( q * ( u % q ) ) ; if rr < 0 then rr := rr + q ; md := rr end ;

pc := 0 ; sp := 0 ; rp := 0 ; nsteps := 0 ;
i := 0 ;
IN : if i < 64 then begin M [ i ] := 0 ; i := i + 1 ; goto IN end ;

P [ 0 ] := 1007 ; P [ 1 ] := 10031 ; P [ 2 ] := 1000 ; P [ 3 ] := 10030 ; P [ 4 ] := 9030 ; P [ 5 ] := 1012 ; P [ 6 ] := 15000 ; P [ 7 ] := 14024 ;
P [ 8 ] := 9031 ; P [ 9 ] := 1037 ; P [ 10 ] := 4000 ; P [ 11 ] := 1011 ; P [ 12 ] := 2000 ; P [ 13 ] := 1101 ; P [ 14 ] := 6000 ; P [ 15 ] := 10031 ;
P [ 16 ] := 9030 ; P [ 17 ] := 9031 ; P [ 18 ] := 12000 ; P [ 19 ] := 9030 ; P [ 20 ] := 1001 ; P [ 21 ] := 2000 ; P [ 22 ] := 10030 ; P [ 23 ] := 13004 ;
P [ 24 ] := 1000 ; P [ 25 ] := 10030 ; P [ 26 ] := 9030 ; P [ 27 ] := 1012 ; P [ 28 ] := 15000 ; P [ 29 ] := 14045 ; P [ 30 ] := 9030 ; P [ 31 ] := 1012 ;
P [ 32 ] := 2000 ; P [ 33 ] := 9030 ; P [ 34 ] := 11000 ; P [ 35 ] := 1002 ; P [ 36 ] := 4000 ; P [ 37 ] := 9030 ; P [ 38 ] := 3000 ; P [ 39 ] := 12000 ;
P [ 40 ] := 9030 ; P [ 41 ] := 1001 ; P [ 42 ] := 2000 ; P [ 43 ] := 10030 ; P [ 44 ] := 13026 ; P [ 45 ] := 1000 ; P [ 46 ] := 1012 ; P [ 47 ] := 1012 ;
P [ 48 ] := 20000 ; P [ 49 ] := 16000 ; P [ 50 ] := 1000 ; P [ 51 ] := 1012 ; P [ 52 ] := 22000 ; P [ 53 ] := 1000 ; P [ 54 ] := 1012 ; P [ 55 ] := 1012 ;
P [ 56 ] := 20000 ; P [ 57 ] := 16000 ; P [ 58 ] := 1000 ; P [ 59 ] := 11000 ; P [ 60 ] := 1011 ; P [ 61 ] := 11000 ; P [ 62 ] := 17142 ; P [ 63 ] := 16000 ;
P [ 64 ] := 1005 ; P [ 65 ] := 11000 ; P [ 66 ] := 1006 ; P [ 67 ] := 11000 ; P [ 68 ] := 4000 ; P [ 69 ] := 1007 ; P [ 70 ] := 11000 ; P [ 71 ] := 1003 ;
P [ 72 ] := 2000 ; P [ 73 ] := 17142 ; P [ 74 ] := 16000 ; P [ 75 ] := 1014 ; P [ 76 ] := 17152 ; P [ 77 ] := 16000 ; P [ 78 ] := 1009 ; P [ 79 ] := 17152 ;
P [ 80 ] := 16000 ; P [ 81 ] := 1000 ; P [ 82 ] := 10040 ; P [ 83 ] := 1001 ; P [ 84 ] := 10030 ; P [ 85 ] := 9030 ; P [ 86 ] := 1010 ; P [ 87 ] := 15000 ;
P [ 88 ] := 14116 ; P [ 89 ] := 1001 ; P [ 90 ] := 10041 ; P [ 91 ] := 9041 ; P [ 92 ] := 9030 ; P [ 93 ] := 1001 ; P [ 94 ] := 2000 ; P [ 95 ] := 15000 ;
P [ 96 ] := 14111 ; P [ 97 ] := 9040 ; P [ 98 ] := 9030 ; P [ 99 ] := 9041 ; P [ 100 ] := 4000 ; P [ 101 ] := 9041 ; P [ 102 ] := 2000 ; P [ 103 ] := 1007 ;
P [ 104 ] := 21000 ; P [ 105 ] := 10040 ; P [ 106 ] := 9041 ; P [ 107 ] := 1001 ; P [ 108 ] := 2000 ; P [ 109 ] := 10041 ; P [ 110 ] := 13091 ; P [ 111 ] := 9030 ;
P [ 112 ] := 1001 ; P [ 113 ] := 2000 ; P [ 114 ] := 10030 ; P [ 115 ] := 13085 ; P [ 116 ] := 9040 ; P [ 117 ] := 16000 ; P [ 118 ] := 9040 ; P [ 119 ] := 9030 ;
P [ 120 ] := 1003 ; P [ 121 ] := 11000 ; P [ 122 ] := 23000 ; P [ 123 ] := 16000 ; P [ 124 ] := 9040 ; P [ 125 ] := 1007 ; P [ 126 ] := 5000 ; P [ 127 ] := 16000 ;
P [ 128 ] := 1000 ; P [ 129 ] := 9040 ; P [ 130 ] := 3000 ; P [ 131 ] := 1009 ; P [ 132 ] := 5000 ; P [ 133 ] := 16000 ; P [ 134 ] := 1003 ; P [ 135 ] := 1000 ;
P [ 136 ] := 1002 ; P [ 137 ] := 3000 ; P [ 138 ] := 9040 ; P [ 139 ] := 23000 ; P [ 140 ] := 16000 ; P [ 141 ] := 19000 ; P [ 142 ] := 7000 ; P [ 143 ] := 14150 ;
P [ 144 ] := 7000 ; P [ 145 ] := 10050 ; P [ 146 ] := 6000 ; P [ 147 ] := 9050 ; P [ 148 ] := 8000 ; P [ 149 ] := 13142 ; P [ 150 ] := 3000 ; P [ 151 ] := 18000 ;
P [ 152 ] := 7000 ; P [ 153 ] := 14162 ; P [ 154 ] := 7000 ; P [ 155 ] := 7000 ; P [ 156 ] := 1001 ; P [ 157 ] := 3000 ; P [ 158 ] := 17152 ; P [ 159 ] := 8000 ;
P [ 160 ] := 21000 ; P [ 161 ] := 18000 ; P [ 162 ] := 1001 ; P [ 163 ] := 2000 ; P [ 164 ] := 18000 ;

Fetch : nsteps := nsteps + 1 ; w := P [ pc ] ; pc := pc + 1 ; op := w % 1000 ; k := w - ( 1000 * op ) ;
if op = 19 then begin goto Halt end
else if op = 1 then push ( k )
else if op = 2 then begin eb := pop ; ea := pop ; push ( ea + eb ) end
else if op = 3 then begin eb := pop ; ea := pop ; push ( ea - eb ) end
else if op = 4 then begin eb := pop ; ea := pop ; push ( ea * eb ) end
else if op = 5 then begin eb := pop ; ea := pop ; push ( ea % eb ) end
else if op = 6 then begin eb := pop ; ea := pop ; push ( md ( ea , eb ) ) end
else if op = 7 then begin ea := pop ; push ( ea ) ; push ( ea ) end
else if op = 8 then begin eb := pop ; ea := pop ; push ( eb ) ; push ( ea ) end
else if op = 9 then push ( M [ k ] )
else if op = 10 then begin ea := pop ; M [ k ] := ea end
else if op = 11 then begin ea := pop ; push ( M [ ea ] ) end
else if op = 12 then begin eb := pop ; ea := pop ; M [ ea ] := eb end
else if op = 13 then pc := k
else if op = 14 then begin ea := pop ; if ea = 0 then pc := k end
else if op = 15 then begin eb := pop ; ea := pop ; if ea < eb then push ( 1 ) else push ( 0 ) end
else if op = 16 then begin ea := pop ; outinteger ( 1 , ea ) ; outstring ( 1 , "\n" ) end
else if op = 17 then begin R [ rp ] := pc ; rp := rp + 1 ; pc := k end
else if op = 18 then begin rp := rp - 1 ; pc := R [ rp ] end
else if op = 20 then begin en := pop ; eb := pop ; ea := pop ; es := 0 ; ei := 0 ;
DL : if ei < en then begin es := es + ( M [ ea + ei ] * M [ eb + ei ] ) ; ei := ei + 1 ; goto DL end ;
push ( es ) end
else if op = 21 then begin ez := pop ; ey := pop ; ex := pop ; push ( md ( ex * ( ey + ez ) , 10007 ) ) end
else if op = 22 then begin en := pop ; ea := pop ; ei := 0 ; ej := en - 1 ;
RV : if ei < ej then begin tmp := M [ ea + ei ] ; M [ ea + ei ] := M [ ea + ej ] ; M [ ea + ej ] := tmp ; ei := ei + 1 ; ej := ej - 1 ; goto RV end end
else if op = 23 then begin ec := pop ; eb := pop ; ea := pop ; push ( 3 * ( ea + ( 2 * ( eb - ( 5 * ec ) ) ) ) ) end ;
goto Fetch ;

Halt : outinteger ( 1 , nsteps ) ; outstring ( 1 , "\n" ) ;
i := 0 ;
FO : if i < 16 then begin outinteger ( 1 , M [ i ] ) ; outstring ( 1 , "\n" ) ; i := i + 1 ; goto FO end end
```

</details>

Program output:

```
53372 
49200 
4 
30 
5524 
4058 
0 
-660 
0 
0 
-3 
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
tek pc, sp, rp, op, k, w, nsteps, ea, eb, ec, ex, ey, ez, en, ei, ej, es, tmp, i;
tek hup P[0:165], M[0:64], S[0:4096], R[0:1024];
dov push (v); tek v;
soru S[sp]:=v; sp:=sp+1 nelo;
tek dov pop;
soru sp:=sp-1; pop:=S[sp] nelo;
tek dov md (u, q); tek u, q;
soru tek rr; rr:=u-q*(u%q); kiv rr<0 dau rr:=rr+q; md:=rr nelo;

pc:=0; sp:=0; rp:=0; nsteps:=0;
i:=0;
IN: kiv i<64 dau soru M[i]:=0; i:=i+1; zaq IN nelo;

P[0]:=1007; P[1]:=10031; P[2]:=1000; P[3]:=10030; P[4]:=9030; P[5]:=1012; P[6]:=15000; P[7]:=14024;
P[8]:=9031; P[9]:=1037; P[10]:=4000; P[11]:=1011; P[12]:=2000; P[13]:=1101; P[14]:=6000; P[15]:=10031;
P[16]:=9030; P[17]:=9031; P[18]:=12000; P[19]:=9030; P[20]:=1001; P[21]:=2000; P[22]:=10030; P[23]:=13004;
P[24]:=1000; P[25]:=10030; P[26]:=9030; P[27]:=1012; P[28]:=15000; P[29]:=14045; P[30]:=9030; P[31]:=1012;
P[32]:=2000; P[33]:=9030; P[34]:=11000; P[35]:=1002; P[36]:=4000; P[37]:=9030; P[38]:=3000; P[39]:=12000;
P[40]:=9030; P[41]:=1001; P[42]:=2000; P[43]:=10030; P[44]:=13026; P[45]:=1000; P[46]:=1012; P[47]:=1012;
P[48]:=20000; P[49]:=16000; P[50]:=1000; P[51]:=1012; P[52]:=22000; P[53]:=1000; P[54]:=1012; P[55]:=1012;
P[56]:=20000; P[57]:=16000; P[58]:=1000; P[59]:=11000; P[60]:=1011; P[61]:=11000; P[62]:=17142; P[63]:=16000;
P[64]:=1005; P[65]:=11000; P[66]:=1006; P[67]:=11000; P[68]:=4000; P[69]:=1007; P[70]:=11000; P[71]:=1003;
P[72]:=2000; P[73]:=17142; P[74]:=16000; P[75]:=1014; P[76]:=17152; P[77]:=16000; P[78]:=1009; P[79]:=17152;
P[80]:=16000; P[81]:=1000; P[82]:=10040; P[83]:=1001; P[84]:=10030; P[85]:=9030; P[86]:=1010; P[87]:=15000;
P[88]:=14116; P[89]:=1001; P[90]:=10041; P[91]:=9041; P[92]:=9030; P[93]:=1001; P[94]:=2000; P[95]:=15000;
P[96]:=14111; P[97]:=9040; P[98]:=9030; P[99]:=9041; P[100]:=4000; P[101]:=9041; P[102]:=2000; P[103]:=1007;
P[104]:=21000; P[105]:=10040; P[106]:=9041; P[107]:=1001; P[108]:=2000; P[109]:=10041; P[110]:=13091; P[111]:=9030;
P[112]:=1001; P[113]:=2000; P[114]:=10030; P[115]:=13085; P[116]:=9040; P[117]:=16000; P[118]:=9040; P[119]:=9030;
P[120]:=1003; P[121]:=11000; P[122]:=23000; P[123]:=16000; P[124]:=9040; P[125]:=1007; P[126]:=5000; P[127]:=16000;
P[128]:=1000; P[129]:=9040; P[130]:=3000; P[131]:=1009; P[132]:=5000; P[133]:=16000; P[134]:=1003; P[135]:=1000;
P[136]:=1002; P[137]:=3000; P[138]:=9040; P[139]:=23000; P[140]:=16000; P[141]:=19000; P[142]:=7000; P[143]:=14150;
P[144]:=7000; P[145]:=10050; P[146]:=6000; P[147]:=9050; P[148]:=8000; P[149]:=13142; P[150]:=3000; P[151]:=18000;
P[152]:=7000; P[153]:=14162; P[154]:=7000; P[155]:=7000; P[156]:=1001; P[157]:=3000; P[158]:=17152; P[159]:=8000;
P[160]:=21000; P[161]:=18000; P[162]:=1001; P[163]:=2000; P[164]:=18000;

Fetch: nsteps:=nsteps+1; w:=P[pc]; pc:=pc+1; op:=w%1000; k:=w-1000*op;
kiv op=19 dau soru zaq Halt nelo
mez kiv op=1 dau push(k)
mez kiv op=2 dau soru eb:=pop; ea:=pop; push(ea+eb) nelo
mez kiv op=3 dau soru eb:=pop; ea:=pop; push(ea-eb) nelo
mez kiv op=4 dau soru eb:=pop; ea:=pop; push(ea*eb) nelo
mez kiv op=5 dau soru eb:=pop; ea:=pop; push(ea%eb) nelo
mez kiv op=6 dau soru eb:=pop; ea:=pop; push(md(ea,eb)) nelo
mez kiv op=7 dau soru ea:=pop; push(ea); push(ea) nelo
mez kiv op=8 dau soru eb:=pop; ea:=pop; push(eb); push(ea) nelo
mez kiv op=9 dau push(M[k])
mez kiv op=10 dau soru ea:=pop; M[k]:=ea nelo
mez kiv op=11 dau soru ea:=pop; push(M[ea]) nelo
mez kiv op=12 dau soru eb:=pop; ea:=pop; M[ea]:=eb nelo
mez kiv op=13 dau pc:=k
mez kiv op=14 dau soru ea:=pop; kiv ea=0 dau pc:=k nelo
mez kiv op=15 dau soru eb:=pop; ea:=pop; kiv ea<eb dau push(1) mez push(0) nelo
mez kiv op=16 dau soru ea:=pop; skn(1,ea); sks(1,"\n") nelo
mez kiv op=17 dau soru R[rp]:=pc; rp:=rp+1; pc:=k nelo
mez kiv op=18 dau soru rp:=rp-1; pc:=R[rp] nelo
mez kiv op=20 dau soru en:=pop; eb:=pop; ea:=pop; es:=0; ei:=0;
    DL: kiv ei<en dau soru es:=es+M[ea+ei]*M[eb+ei]; ei:=ei+1; zaq DL nelo;
    push(es) nelo
mez kiv op=21 dau soru ez:=pop; ey:=pop; ex:=pop; push(md(ex*ey+ez,10007)) nelo
mez kiv op=22 dau soru en:=pop; ea:=pop; ei:=0; ej:=en-1;
    RV: kiv ei<ej dau soru tmp:=M[ea+ei]; M[ea+ei]:=M[ea+ej]; M[ea+ej]:=tmp; ei:=ei+1; ej:=ej-1; zaq RV nelo nelo
mez kiv op=23 dau soru ec:=pop; eb:=pop; ea:=pop; push(3*ea+2*eb-5*ec) nelo;
zaq Fetch;

Halt: skn(1,nsteps); sks(1,"\n");
i:=0;
FO: kiv i<16 dau soru skn(1,M[i]); sks(1,"\n"); i:=i+1; zaq FO nelo nelo
```
````

</details>
