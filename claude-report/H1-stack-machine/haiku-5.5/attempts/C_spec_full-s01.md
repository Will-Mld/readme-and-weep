# H1 Stack machine · Haiku 5.5 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** correct · time 72 s · 17,563 output tokens

Condition C: full Revised Report + notes. Batch `hard-haiku`.

## Answer: correct

**Quick review.** *What it is:* 124 lines, 0 procedures. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
  integer array P[0:164], M[0:63], DS[0:4095], RS[0:4095];
  integer pc, sp, rp, steps, w, op, k, a, b, r, n, h, i, t, x, y, z, xm, ym, zm, s, c, v, tmp;
  Boolean halted;

  P[0]:=1007; P[1]:=10031; P[2]:=1000; P[3]:=10030; P[4]:=9030;
  P[5]:=1012; P[6]:=15000; P[7]:=14024; P[8]:=9031; P[9]:=1037;
  P[10]:=4000; P[11]:=1011; P[12]:=2000; P[13]:=1101; P[14]:=6000;
  P[15]:=10031; P[16]:=9030; P[17]:=9031; P[18]:=12000; P[19]:=9030;
  P[20]:=1001; P[21]:=2000; P[22]:=10030; P[23]:=13004; P[24]:=1000;
  P[25]:=10030; P[26]:=9030; P[27]:=1012; P[28]:=15000; P[29]:=14045;
  P[30]:=9030; P[31]:=1012; P[32]:=2000; P[33]:=9030; P[34]:=11000;
  P[35]:=1002; P[36]:=4000; P[37]:=9030; P[38]:=3000; P[39]:=12000;
  P[40]:=9030; P[41]:=1001; P[42]:=2000; P[43]:=10030; P[44]:=13026;
  P[45]:=1000; P[46]:=1012; P[47]:=1012; P[48]:=20000; P[49]:=16000;
  P[50]:=1000; P[51]:=1012; P[52]:=22000; P[53]:=1000; P[54]:=1012;
  P[55]:=1012; P[56]:=20000; P[57]:=16000; P[58]:=1000; P[59]:=11000;
  P[60]:=1011; P[61]:=11000; P[62]:=17142; P[63]:=16000; P[64]:=1005;
  P[65]:=11000; P[66]:=1006; P[67]:=11000; P[68]:=4000; P[69]:=1007;
  P[70]:=11000; P[71]:=1003; P[72]:=2000; P[73]:=17142; P[74]:=16000;
  P[75]:=1014; P[76]:=17152; P[77]:=16000; P[78]:=1009; P[79]:=17152;
  P[80]:=16000; P[81]:=1000; P[82]:=10040; P[83]:=1001; P[84]:=10030;
  P[85]:=9030; P[86]:=1010; P[87]:=15000; P[88]:=14116; P[89]:=1001;
  P[90]:=10041; P[91]:=9041; P[92]:=9030; P[93]:=1001; P[94]:=2000;
  P[95]:=15000; P[96]:=14111; P[97]:=9040; P[98]:=9030; P[99]:=9041;
  P[100]:=4000; P[101]:=9041; P[102]:=2000; P[103]:=1007; P[104]:=21000;
  P[105]:=10040; P[106]:=9041; P[107]:=1001; P[108]:=2000; P[109]:=10041;
  P[110]:=13091; P[111]:=9030; P[112]:=1001; P[113]:=2000; P[114]:=10030;
  P[115]:=13085; P[116]:=9040; P[117]:=16000; P[118]:=9040; P[119]:=9030;
  P[120]:=1003; P[121]:=11000; P[122]:=23000; P[123]:=16000; P[124]:=9040;
  P[125]:=1007; P[126]:=5000; P[127]:=16000; P[128]:=1000; P[129]:=9040;
  P[130]:=3000; P[131]:=1009; P[132]:=5000; P[133]:=16000; P[134]:=1003;
  P[135]:=1000; P[136]:=1002; P[137]:=3000; P[138]:=9040; P[139]:=23000;
  P[140]:=16000; P[141]:=19000; P[142]:=7000; P[143]:=14150; P[144]:=7000;
  P[145]:=10050; P[146]:=6000; P[147]:=9050; P[148]:=8000; P[149]:=13142;
  P[150]:=3000; P[151]:=18000; P[152]:=7000; P[153]:=14162; P[154]:=7000;
  P[155]:=7000; P[156]:=1001; P[157]:=3000; P[158]:=17152; P[159]:=8000;
  P[160]:=21000; P[161]:=18000; P[162]:=1001; P[163]:=2000; P[164]:=18000;

  pc:=0; sp:=0; rp:=0; steps:=0; halted:=false;
  for i:=0 step 1 until 63 do M[i]:=0;

loop: if !halted then begin
    w:=P[pc]; pc:=pc+1; steps:=steps+1;
    op:=w%1000; k:=w-1000*op;

    if op=1 then begin DS[sp]:=k; sp:=sp+1 end;

    if ((op>=2) & (op<=6)) | (op=15) then begin
      sp:=sp-1; b:=DS[sp]; sp:=sp-1; a:=DS[sp];
      if op=2 then r:=a+b;
      if op=3 then r:=a-b;
      if op=4 then r:=a*b;
      if op=5 then r:=a%b;
      if op=6 then begin r:=a-b*(a%b); if r<0 then r:=r+b end;
      if op=15 then begin r:=0; if a<b then r:=1 end;
      DS[sp]:=r; sp:=sp+1
    end;

    if op=7 then begin DS[sp]:=DS[sp-1]; sp:=sp+1 end;

    if op=8 then begin tmp:=DS[sp-1]; DS[sp-1]:=DS[sp-2]; DS[sp-2]:=tmp end;

    if op=9 then begin DS[sp]:=M[k]; sp:=sp+1 end;

    if op=10 then begin sp:=sp-1; M[k]:=DS[sp] end;

    if op=11 then DS[sp-1]:=M[DS[sp-1]];

    if op=12 then begin
      sp:=sp-1; v:=DS[sp]; sp:=sp-1; a:=DS[sp]; M[a]:=v
    end;

    if op=13 then pc:=k;

    if op=14 then begin sp:=sp-1; x:=DS[sp]; if x=0 then pc:=k end;

    if op=16 then begin sp:=sp-1; outinteger(1,DS[sp]); outstring(1,"\n") end;

    if op=17 then begin RS[rp]:=pc; rp:=rp+1; pc:=k end;

    if op=18 then begin rp:=rp-1; pc:=RS[rp] end;

    if op=19 then halted:=true;

    if op=20 then begin
      sp:=sp-1; n:=DS[sp]; sp:=sp-1; b:=DS[sp]; sp:=sp-1; a:=DS[sp];
      s:=0;
      for i:=0 step 1 until n-1 do s:=s+M[a+i]*M[b+i];
      DS[sp]:=s; sp:=sp+1
    end;

    if op=21 then begin
      sp:=sp-1; z:=DS[sp]; sp:=sp-1; y:=DS[sp]; sp:=sp-1; x:=DS[sp];
      xm:=x-10007*(x%10007); if xm<0 then xm:=xm+10007;
      ym:=y-10007*(y%10007); if ym<0 then ym:=ym+10007;
      zm:=z-10007*(z%10007); if zm<0 then zm:=zm+10007;
      t:=xm*ym+zm;
      r:=t-10007*(t%10007);
      DS[sp]:=r; sp:=sp+1
    end;

    if op=22 then begin
      sp:=sp-1; n:=DS[sp]; sp:=sp-1; a:=DS[sp];
      h:=n%2;
      for i:=0 step 1 until h-1 do begin
        tmp:=M[a+i]; M[a+i]:=M[a+n-1-i]; M[a+n-1-i]:=tmp
      end
    end;

    if op=23 then begin
      sp:=sp-1; c:=DS[sp]; sp:=sp-1; b:=DS[sp]; sp:=sp-1; a:=DS[sp];
      DS[sp]:=3*a+2*b-5*c; sp:=sp+1
    end;

    goto loop
  end;

  outinteger(1,steps); outstring(1,"\n");
  for i:=0 step 1 until 15 do begin
    outinteger(1,M[i]); outstring(1,"\n")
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
  integer array P[0:164], M[0:63], DS[0:4095], RS[0:4095];
  integer pc, sp, rp, steps, w, op, k, a, b, r, n, h, i, t, x, y, z, xm, ym, zm, s, c, v, tmp;
  Boolean halted;

  P[0]:=1007; P[1]:=10031; P[2]:=1000; P[3]:=10030; P[4]:=9030;
  P[5]:=1012; P[6]:=15000; P[7]:=14024; P[8]:=9031; P[9]:=1037;
  P[10]:=4000; P[11]:=1011; P[12]:=2000; P[13]:=1101; P[14]:=6000;
  P[15]:=10031; P[16]:=9030; P[17]:=9031; P[18]:=12000; P[19]:=9030;
  P[20]:=1001; P[21]:=2000; P[22]:=10030; P[23]:=13004; P[24]:=1000;
  P[25]:=10030; P[26]:=9030; P[27]:=1012; P[28]:=15000; P[29]:=14045;
  P[30]:=9030; P[31]:=1012; P[32]:=2000; P[33]:=9030; P[34]:=11000;
  P[35]:=1002; P[36]:=4000; P[37]:=9030; P[38]:=3000; P[39]:=12000;
  P[40]:=9030; P[41]:=1001; P[42]:=2000; P[43]:=10030; P[44]:=13026;
  P[45]:=1000; P[46]:=1012; P[47]:=1012; P[48]:=20000; P[49]:=16000;
  P[50]:=1000; P[51]:=1012; P[52]:=22000; P[53]:=1000; P[54]:=1012;
  P[55]:=1012; P[56]:=20000; P[57]:=16000; P[58]:=1000; P[59]:=11000;
  P[60]:=1011; P[61]:=11000; P[62]:=17142; P[63]:=16000; P[64]:=1005;
  P[65]:=11000; P[66]:=1006; P[67]:=11000; P[68]:=4000; P[69]:=1007;
  P[70]:=11000; P[71]:=1003; P[72]:=2000; P[73]:=17142; P[74]:=16000;
  P[75]:=1014; P[76]:=17152; P[77]:=16000; P[78]:=1009; P[79]:=17152;
  P[80]:=16000; P[81]:=1000; P[82]:=10040; P[83]:=1001; P[84]:=10030;
  P[85]:=9030; P[86]:=1010; P[87]:=15000; P[88]:=14116; P[89]:=1001;
  P[90]:=10041; P[91]:=9041; P[92]:=9030; P[93]:=1001; P[94]:=2000;
  P[95]:=15000; P[96]:=14111; P[97]:=9040; P[98]:=9030; P[99]:=9041;
  P[100]:=4000; P[101]:=9041; P[102]:=2000; P[103]:=1007; P[104]:=21000;
  P[105]:=10040; P[106]:=9041; P[107]:=1001; P[108]:=2000; P[109]:=10041;
  P[110]:=13091; P[111]:=9030; P[112]:=1001; P[113]:=2000; P[114]:=10030;
  P[115]:=13085; P[116]:=9040; P[117]:=16000; P[118]:=9040; P[119]:=9030;
  P[120]:=1003; P[121]:=11000; P[122]:=23000; P[123]:=16000; P[124]:=9040;
  P[125]:=1007; P[126]:=5000; P[127]:=16000; P[128]:=1000; P[129]:=9040;
  P[130]:=3000; P[131]:=1009; P[132]:=5000; P[133]:=16000; P[134]:=1003;
  P[135]:=1000; P[136]:=1002; P[137]:=3000; P[138]:=9040; P[139]:=23000;
  P[140]:=16000; P[141]:=19000; P[142]:=7000; P[143]:=14150; P[144]:=7000;
  P[145]:=10050; P[146]:=6000; P[147]:=9050; P[148]:=8000; P[149]:=13142;
  P[150]:=3000; P[151]:=18000; P[152]:=7000; P[153]:=14162; P[154]:=7000;
  P[155]:=7000; P[156]:=1001; P[157]:=3000; P[158]:=17152; P[159]:=8000;
  P[160]:=21000; P[161]:=18000; P[162]:=1001; P[163]:=2000; P[164]:=18000;

  pc:=0; sp:=0; rp:=0; steps:=0; halted:=false;
  for i:=0 step 1 until 63 do M[i]:=0;

loop: if !halted then begin
    w:=P[pc]; pc:=pc+1; steps:=steps+1;
    op:=w%1000; k:=w-1000*op;

    if op=1 then begin DS[sp]:=k; sp:=sp+1 end;

    if ((op>=2) & (op<=6)) | (op=15) then begin
      sp:=sp-1; b:=DS[sp]; sp:=sp-1; a:=DS[sp];
      if op=2 then r:=a+b;
      if op=3 then r:=a-b;
      if op=4 then r:=a*b;
      if op=5 then r:=a%b;
      if op=6 then begin r:=a-b*(a%b); if r<0 then r:=r+b end;
      if op=15 then begin r:=0; if a<b then r:=1 end;
      DS[sp]:=r; sp:=sp+1
    end;

    if op=7 then begin DS[sp]:=DS[sp-1]; sp:=sp+1 end;

    if op=8 then begin tmp:=DS[sp-1]; DS[sp-1]:=DS[sp-2]; DS[sp-2]:=tmp end;

    if op=9 then begin DS[sp]:=M[k]; sp:=sp+1 end;

    if op=10 then begin sp:=sp-1; M[k]:=DS[sp] end;

    if op=11 then DS[sp-1]:=M[DS[sp-1]];

    if op=12 then begin
      sp:=sp-1; v:=DS[sp]; sp:=sp-1; a:=DS[sp]; M[a]:=v
    end;

    if op=13 then pc:=k;

    if op=14 then begin sp:=sp-1; x:=DS[sp]; if x=0 then pc:=k end;

    if op=16 then begin sp:=sp-1; outinteger(1,DS[sp]); outstring(1,"\n") end;

    if op=17 then begin RS[rp]:=pc; rp:=rp+1; pc:=k end;

    if op=18 then begin rp:=rp-1; pc:=RS[rp] end;

    if op=19 then halted:=true;

    if op=20 then begin
      sp:=sp-1; n:=DS[sp]; sp:=sp-1; b:=DS[sp]; sp:=sp-1; a:=DS[sp];
      s:=0;
      for i:=0 step 1 until n-1 do s:=s+M[a+i]*M[b+i];
      DS[sp]:=s; sp:=sp+1
    end;

    if op=21 then begin
      sp:=sp-1; z:=DS[sp]; sp:=sp-1; y:=DS[sp]; sp:=sp-1; x:=DS[sp];
      xm:=x-10007*(x%10007); if xm<0 then xm:=xm+10007;
      ym:=y-10007*(y%10007); if ym<0 then ym:=ym+10007;
      zm:=z-10007*(z%10007); if zm<0 then zm:=zm+10007;
      t:=xm*ym+zm;
      r:=t-10007*(t%10007);
      DS[sp]:=r; sp:=sp+1
    end;

    if op=22 then begin
      sp:=sp-1; n:=DS[sp]; sp:=sp-1; a:=DS[sp];
      h:=n%2;
      for i:=0 step 1 until h-1 do begin
        tmp:=M[a+i]; M[a+i]:=M[a+n-1-i]; M[a+n-1-i]:=tmp
      end
    end;

    if op=23 then begin
      sp:=sp-1; c:=DS[sp]; sp:=sp-1; b:=DS[sp]; sp:=sp-1; a:=DS[sp];
      DS[sp]:=3*a+2*b-5*c; sp:=sp+1
    end;

    goto loop
  end;

  outinteger(1,steps); outstring(1,"\n");
  for i:=0 step 1 until 15 do begin
    outinteger(1,M[i]); outstring(1,"\n")
  end
end
```
````

</details>
