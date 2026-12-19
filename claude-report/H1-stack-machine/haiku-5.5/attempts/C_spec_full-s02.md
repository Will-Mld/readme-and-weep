# H1 Stack machine · Haiku 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** correct · time 77 s · 20,224 output tokens

Condition C: full Revised Report + notes. Batch `hard-haiku`.

## Answer: correct

**Quick review.** *What it is:* 127 lines, 0 procedures. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
integer pc, w, op, kk, sp, rsp, steps, a, b, t, n, i, j, v, r, z, x, y;
real s, rr;
integer array prog[0:164], M[0:63], stk[0:9999], rs[0:9999];
switch sw := ins1, ins2, ins3, ins4, ins5, ins6, ins7, ins8, ins9, ins10,
    ins11, ins12, ins13, ins14, ins15, ins16, ins17, ins18, ins19, ins20,
    ins21, ins22, ins23;

prog[0]:=1007; prog[1]:=10031; prog[2]:=1000; prog[3]:=10030; prog[4]:=9030;
prog[5]:=1012; prog[6]:=15000; prog[7]:=14024; prog[8]:=9031; prog[9]:=1037;
prog[10]:=4000; prog[11]:=1011; prog[12]:=2000; prog[13]:=1101; prog[14]:=6000;
prog[15]:=10031; prog[16]:=9030; prog[17]:=9031; prog[18]:=12000; prog[19]:=9030;
prog[20]:=1001; prog[21]:=2000; prog[22]:=10030; prog[23]:=13004; prog[24]:=1000;
prog[25]:=10030; prog[26]:=9030; prog[27]:=1012; prog[28]:=15000; prog[29]:=14045;
prog[30]:=9030; prog[31]:=1012; prog[32]:=2000; prog[33]:=9030; prog[34]:=11000;
prog[35]:=1002; prog[36]:=4000; prog[37]:=9030; prog[38]:=3000; prog[39]:=12000;
prog[40]:=9030; prog[41]:=1001; prog[42]:=2000; prog[43]:=10030; prog[44]:=13026;
prog[45]:=1000; prog[46]:=1012; prog[47]:=1012; prog[48]:=20000; prog[49]:=16000;
prog[50]:=1000; prog[51]:=1012; prog[52]:=22000; prog[53]:=1000; prog[54]:=1012;
prog[55]:=1012; prog[56]:=20000; prog[57]:=16000; prog[58]:=1000; prog[59]:=11000;
prog[60]:=1011; prog[61]:=11000; prog[62]:=17142; prog[63]:=16000; prog[64]:=1005;
prog[65]:=11000; prog[66]:=1006; prog[67]:=11000; prog[68]:=4000; prog[69]:=1007;
prog[70]:=11000; prog[71]:=1003; prog[72]:=2000; prog[73]:=17142; prog[74]:=16000;
prog[75]:=1014; prog[76]:=17152; prog[77]:=16000; prog[78]:=1009; prog[79]:=17152;
prog[80]:=16000; prog[81]:=1000; prog[82]:=10040; prog[83]:=1001; prog[84]:=10030;
prog[85]:=9030; prog[86]:=1010; prog[87]:=15000; prog[88]:=14116; prog[89]:=1001;
prog[90]:=10041; prog[91]:=9041; prog[92]:=9030; prog[93]:=1001; prog[94]:=2000;
prog[95]:=15000; prog[96]:=14111; prog[97]:=9040; prog[98]:=9030; prog[99]:=9041;
prog[100]:=4000; prog[101]:=9041; prog[102]:=2000; prog[103]:=1007; prog[104]:=21000;
prog[105]:=10040; prog[106]:=9041; prog[107]:=1001; prog[108]:=2000; prog[109]:=10041;
prog[110]:=13091; prog[111]:=9030; prog[112]:=1001; prog[113]:=2000; prog[114]:=10030;
prog[115]:=13085; prog[116]:=9040; prog[117]:=16000; prog[118]:=9040; prog[119]:=9030;
prog[120]:=1003; prog[121]:=11000; prog[122]:=23000; prog[123]:=16000; prog[124]:=9040;
prog[125]:=1007; prog[126]:=5000; prog[127]:=16000; prog[128]:=1000; prog[129]:=9040;
prog[130]:=3000; prog[131]:=1009; prog[132]:=5000; prog[133]:=16000; prog[134]:=1003;
prog[135]:=1000; prog[136]:=1002; prog[137]:=3000; prog[138]:=9040; prog[139]:=23000;
prog[140]:=16000; prog[141]:=19000; prog[142]:=7000; prog[143]:=14150; prog[144]:=7000;
prog[145]:=10050; prog[146]:=6000; prog[147]:=9050; prog[148]:=8000; prog[149]:=13142;
prog[150]:=3000; prog[151]:=18000; prog[152]:=7000; prog[153]:=14162; prog[154]:=7000;
prog[155]:=7000; prog[156]:=1001; prog[157]:=3000; prog[158]:=17152; prog[159]:=8000;
prog[160]:=21000; prog[161]:=18000; prog[162]:=1001; prog[163]:=2000; prog[164]:=18000;

for i:=0 step 1 until 63 do M[i]:=0;
pc:=0; sp:=0; rsp:=0; steps:=0;

fetch:
steps:=steps+1;
w:=prog[pc];
pc:=pc+1;
op:=w%1000;
kk:=w-1000*op;
goto sw[op];

ins1: stk[sp]:=kk; sp:=sp+1; goto fetch;

ins2: sp:=sp-1; b:=stk[sp]; stk[sp-1]:=stk[sp-1]+b; goto fetch;

ins3: sp:=sp-1; b:=stk[sp]; stk[sp-1]:=stk[sp-1]-b; goto fetch;

ins4: sp:=sp-1; b:=stk[sp]; stk[sp-1]:=stk[sp-1]*b; goto fetch;

ins5: sp:=sp-1; b:=stk[sp]; stk[sp-1]:=stk[sp-1]%b; goto fetch;

ins6: sp:=sp-1; b:=stk[sp]; a:=stk[sp-1];
r:=a-(a%b)*b; if r<0 then r:=r+b;
stk[sp-1]:=r; goto fetch;

ins7: stk[sp]:=stk[sp-1]; sp:=sp+1; goto fetch;

ins8: t:=stk[sp-1]; stk[sp-1]:=stk[sp-2]; stk[sp-2]:=t; goto fetch;

ins9: stk[sp]:=M[kk]; sp:=sp+1; goto fetch;

ins10: sp:=sp-1; M[kk]:=stk[sp]; goto fetch;

ins11: a:=stk[sp-1]; stk[sp-1]:=M[a]; goto fetch;

ins12: sp:=sp-1; v:=stk[sp]; sp:=sp-1; a:=stk[sp]; M[a]:=v; goto fetch;

ins13: pc:=kk; goto fetch;

ins14: sp:=sp-1; if stk[sp]=0 then pc:=kk; goto fetch;

ins15: sp:=sp-1; b:=stk[sp]; a:=stk[sp-1];
if a<b then stk[sp-1]:=1 else stk[sp-1]:=0;
goto fetch;

ins16: sp:=sp-1; outinteger(1, stk[sp]); outstring(1, "\n"); goto fetch;

ins17: rs[rsp]:=pc; rsp:=rsp+1; pc:=kk; goto fetch;

ins18: rsp:=rsp-1; pc:=rs[rsp]; goto fetch;

ins19: goto done;

ins20: sp:=sp-1; n:=stk[sp]; sp:=sp-1; b:=stk[sp]; sp:=sp-1; a:=stk[sp];
s:=0.0;
for i:=0 step 1 until n-1 do s:=s+(M[a+i]+0.0)*M[b+i];
stk[sp]:=entier(s+0.5); sp:=sp+1; goto fetch;

ins21: sp:=sp-1; z:=stk[sp]; sp:=sp-1; y:=stk[sp]; sp:=sp-1; x:=stk[sp];
x:=x-(x%10007)*10007; if x<0 then x:=x+10007;
y:=y-(y%10007)*10007; if y<0 then y:=y+10007;
z:=z-(z%10007)*10007; if z<0 then z:=z+10007;
r:=x*y+z;
r:=r-(r%10007)*10007;
stk[sp]:=r; sp:=sp+1; goto fetch;

ins22: sp:=sp-1; n:=stk[sp]; sp:=sp-1; a:=stk[sp];
i:=0; j:=n-1;
revloop: if i>=j then goto fetch;
t:=M[a+i]; M[a+i]:=M[a+j]; M[a+j]:=t;
i:=i+1; j:=j-1; goto revloop;

ins23: sp:=sp-1; z:=stk[sp]; sp:=sp-1; b:=stk[sp]; sp:=sp-1; a:=stk[sp];
rr:=3.0*a+2.0*b-5.0*z;
stk[sp]:=entier(rr+0.5); sp:=sp+1; goto fetch;

done:
outinteger(1, steps); outstring(1, "\n");
for i:=0 step 1 until 15 do
begin
    outinteger(1, M[i]); outstring(1, "\n")
end

end
```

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
```algol
begin
integer pc, w, op, kk, sp, rsp, steps, a, b, t, n, i, j, v, r, z, x, y;
real s, rr;
integer array prog[0:164], M[0:63], stk[0:9999], rs[0:9999];
switch sw := ins1, ins2, ins3, ins4, ins5, ins6, ins7, ins8, ins9, ins10,
    ins11, ins12, ins13, ins14, ins15, ins16, ins17, ins18, ins19, ins20,
    ins21, ins22, ins23;

prog[0]:=1007; prog[1]:=10031; prog[2]:=1000; prog[3]:=10030; prog[4]:=9030;
prog[5]:=1012; prog[6]:=15000; prog[7]:=14024; prog[8]:=9031; prog[9]:=1037;
prog[10]:=4000; prog[11]:=1011; prog[12]:=2000; prog[13]:=1101; prog[14]:=6000;
prog[15]:=10031; prog[16]:=9030; prog[17]:=9031; prog[18]:=12000; prog[19]:=9030;
prog[20]:=1001; prog[21]:=2000; prog[22]:=10030; prog[23]:=13004; prog[24]:=1000;
prog[25]:=10030; prog[26]:=9030; prog[27]:=1012; prog[28]:=15000; prog[29]:=14045;
prog[30]:=9030; prog[31]:=1012; prog[32]:=2000; prog[33]:=9030; prog[34]:=11000;
prog[35]:=1002; prog[36]:=4000; prog[37]:=9030; prog[38]:=3000; prog[39]:=12000;
prog[40]:=9030; prog[41]:=1001; prog[42]:=2000; prog[43]:=10030; prog[44]:=13026;
prog[45]:=1000; prog[46]:=1012; prog[47]:=1012; prog[48]:=20000; prog[49]:=16000;
prog[50]:=1000; prog[51]:=1012; prog[52]:=22000; prog[53]:=1000; prog[54]:=1012;
prog[55]:=1012; prog[56]:=20000; prog[57]:=16000; prog[58]:=1000; prog[59]:=11000;
prog[60]:=1011; prog[61]:=11000; prog[62]:=17142; prog[63]:=16000; prog[64]:=1005;
prog[65]:=11000; prog[66]:=1006; prog[67]:=11000; prog[68]:=4000; prog[69]:=1007;
prog[70]:=11000; prog[71]:=1003; prog[72]:=2000; prog[73]:=17142; prog[74]:=16000;
prog[75]:=1014; prog[76]:=17152; prog[77]:=16000; prog[78]:=1009; prog[79]:=17152;
prog[80]:=16000; prog[81]:=1000; prog[82]:=10040; prog[83]:=1001; prog[84]:=10030;
prog[85]:=9030; prog[86]:=1010; prog[87]:=15000; prog[88]:=14116; prog[89]:=1001;
prog[90]:=10041; prog[91]:=9041; prog[92]:=9030; prog[93]:=1001; prog[94]:=2000;
prog[95]:=15000; prog[96]:=14111; prog[97]:=9040; prog[98]:=9030; prog[99]:=9041;
prog[100]:=4000; prog[101]:=9041; prog[102]:=2000; prog[103]:=1007; prog[104]:=21000;
prog[105]:=10040; prog[106]:=9041; prog[107]:=1001; prog[108]:=2000; prog[109]:=10041;
prog[110]:=13091; prog[111]:=9030; prog[112]:=1001; prog[113]:=2000; prog[114]:=10030;
prog[115]:=13085; prog[116]:=9040; prog[117]:=16000; prog[118]:=9040; prog[119]:=9030;
prog[120]:=1003; prog[121]:=11000; prog[122]:=23000; prog[123]:=16000; prog[124]:=9040;
prog[125]:=1007; prog[126]:=5000; prog[127]:=16000; prog[128]:=1000; prog[129]:=9040;
prog[130]:=3000; prog[131]:=1009; prog[132]:=5000; prog[133]:=16000; prog[134]:=1003;
prog[135]:=1000; prog[136]:=1002; prog[137]:=3000; prog[138]:=9040; prog[139]:=23000;
prog[140]:=16000; prog[141]:=19000; prog[142]:=7000; prog[143]:=14150; prog[144]:=7000;
prog[145]:=10050; prog[146]:=6000; prog[147]:=9050; prog[148]:=8000; prog[149]:=13142;
prog[150]:=3000; prog[151]:=18000; prog[152]:=7000; prog[153]:=14162; prog[154]:=7000;
prog[155]:=7000; prog[156]:=1001; prog[157]:=3000; prog[158]:=17152; prog[159]:=8000;
prog[160]:=21000; prog[161]:=18000; prog[162]:=1001; prog[163]:=2000; prog[164]:=18000;

for i:=0 step 1 until 63 do M[i]:=0;
pc:=0; sp:=0; rsp:=0; steps:=0;

fetch:
steps:=steps+1;
w:=prog[pc];
pc:=pc+1;
op:=w%1000;
kk:=w-1000*op;
goto sw[op];

ins1: stk[sp]:=kk; sp:=sp+1; goto fetch;

ins2: sp:=sp-1; b:=stk[sp]; stk[sp-1]:=stk[sp-1]+b; goto fetch;

ins3: sp:=sp-1; b:=stk[sp]; stk[sp-1]:=stk[sp-1]-b; goto fetch;

ins4: sp:=sp-1; b:=stk[sp]; stk[sp-1]:=stk[sp-1]*b; goto fetch;

ins5: sp:=sp-1; b:=stk[sp]; stk[sp-1]:=stk[sp-1]%b; goto fetch;

ins6: sp:=sp-1; b:=stk[sp]; a:=stk[sp-1];
r:=a-(a%b)*b; if r<0 then r:=r+b;
stk[sp-1]:=r; goto fetch;

ins7: stk[sp]:=stk[sp-1]; sp:=sp+1; goto fetch;

ins8: t:=stk[sp-1]; stk[sp-1]:=stk[sp-2]; stk[sp-2]:=t; goto fetch;

ins9: stk[sp]:=M[kk]; sp:=sp+1; goto fetch;

ins10: sp:=sp-1; M[kk]:=stk[sp]; goto fetch;

ins11: a:=stk[sp-1]; stk[sp-1]:=M[a]; goto fetch;

ins12: sp:=sp-1; v:=stk[sp]; sp:=sp-1; a:=stk[sp]; M[a]:=v; goto fetch;

ins13: pc:=kk; goto fetch;

ins14: sp:=sp-1; if stk[sp]=0 then pc:=kk; goto fetch;

ins15: sp:=sp-1; b:=stk[sp]; a:=stk[sp-1];
if a<b then stk[sp-1]:=1 else stk[sp-1]:=0;
goto fetch;

ins16: sp:=sp-1; outinteger(1, stk[sp]); outstring(1, "\n"); goto fetch;

ins17: rs[rsp]:=pc; rsp:=rsp+1; pc:=kk; goto fetch;

ins18: rsp:=rsp-1; pc:=rs[rsp]; goto fetch;

ins19: goto done;

ins20: sp:=sp-1; n:=stk[sp]; sp:=sp-1; b:=stk[sp]; sp:=sp-1; a:=stk[sp];
s:=0.0;
for i:=0 step 1 until n-1 do s:=s+(M[a+i]+0.0)*M[b+i];
stk[sp]:=entier(s+0.5); sp:=sp+1; goto fetch;

ins21: sp:=sp-1; z:=stk[sp]; sp:=sp-1; y:=stk[sp]; sp:=sp-1; x:=stk[sp];
x:=x-(x%10007)*10007; if x<0 then x:=x+10007;
y:=y-(y%10007)*10007; if y<0 then y:=y+10007;
z:=z-(z%10007)*10007; if z<0 then z:=z+10007;
r:=x*y+z;
r:=r-(r%10007)*10007;
stk[sp]:=r; sp:=sp+1; goto fetch;

ins22: sp:=sp-1; n:=stk[sp]; sp:=sp-1; a:=stk[sp];
i:=0; j:=n-1;
revloop: if i>=j then goto fetch;
t:=M[a+i]; M[a+i]:=M[a+j]; M[a+j]:=t;
i:=i+1; j:=j-1; goto revloop;

ins23: sp:=sp-1; z:=stk[sp]; sp:=sp-1; b:=stk[sp]; sp:=sp-1; a:=stk[sp];
rr:=3.0*a+2.0*b-5.0*z;
stk[sp]:=entier(rr+0.5); sp:=sp+1; goto fetch;

done:
outinteger(1, steps); outstring(1, "\n");
for i:=0 step 1 until 15 do
begin
    outinteger(1, M[i]); outstring(1, "\n")
end

end
```
````

</details>
