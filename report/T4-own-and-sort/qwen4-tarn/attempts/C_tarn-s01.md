# T4 own + sort · qwen4:35b-a3b · C_tarn · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Model's reasoning](C_tarn-s01.reasoning.md) · [Program files](C_tarn-s01/)

**Result:** rejected by MARST · time 19.8 min · 27,559 output tokens · done_reason stop

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Run `disguise1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 37 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 1 MARST error; identifiers used without a declaration in scope (`prog.alg:36: error: identifier 'q' not declared (see line 28)`).

File: [answer.tarn](C_tarn-s01/answer.tarn)

```tarn
ova kam gos A[1:20];
kam junk;

kam mib random(restart); hep restart;
    ova sul kam st;
    st:=zu restart ba 1 ko (25173*st+13849)%65536;
    random:=st
eki;

hep mib Less(x,y); hep x,y; Less:=x<y;

hep mib ModLess(x,y); kam x,y;
    ModLess:=(x%100<y%100) | ((x%100==y%100) & (x>y));

mib Sort(arr,sz,ord); kam gos arr; kam sz; mib ord;
    ova kam i,j,v,t;
    tiv i:=2 nep 1 lum sz ra ova
        v:=arr[i];
        j:=i;
        tiv t:=0 dap j>1 & ord(v,arr[j-1]) ra ova arr[j]:=arr[j-1]; j:=j-1
        eki;
        arr[j]:=v
    eki
eki;

junk:=random(jiv);

tiv q:=1 nep 1 lum 20 ra A[q]:=random(kuz);

Sort(A,20,Less);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki;

Sort(A,20,ModLess);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki

eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer array A[1:20];
integer junk;

integer procedure random(restart); Boolean restart;
    begin own integer st;
    st:=if restart then 1 else (25173*st+13849)%65536;
    random:=st
end;

Boolean procedure Less(x,y); Boolean x,y; Less:=x<y;

Boolean procedure ModLess(x,y); integer x,y;
    ModLess:=(x%100<y%100) | ((x%100==y%100) & (x>y));

procedure Sort(arr,sz,ord); integer array arr; integer sz; procedure ord;
    begin integer i,j,v,t;
    for i:=2 step 1 until sz do begin
        v:=arr[i];
        j:=i;
        for t:=0 while j>1 & ord(v,arr[j-1]) do begin arr[j]:=arr[j-1]; j:=j-1
        end;
        arr[j]:=v
    end
end;

junk:=random(true);

for q:=1 step 1 until 20 do A[q]:=random(false);

Sort(A,20,Less);
for q:=1 step 1 until 20 do begin outinteger(1,A[q]); outstring(1,"\n") end;

Sort(A,20,ModLess);
for q:=1 step 1 until 20 do begin outinteger(1,A[q]); outstring(1,"\n") end

end
```

</details>

MARST messages:

```
prog.alg:36: error: identifier 'q' not declared (see line 28)
prog.alg:36: error: one error detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```tarn
ova kam gos A[1:20];
kam junk;

kam mib random(restart); hep restart;
    ova sul kam st;
    st:=zu restart ba 1 ko (25173*st+13849)%65536;
    random:=st
eki;

hep mib Less(x,y); hep x,y; Less:=x<y;

hep mib ModLess(x,y); kam x,y;
    ModLess:=(x%100<y%100) | ((x%100==y%100) & (x>y));

mib Sort(arr,sz,ord); kam gos arr; kam sz; mib ord;
    ova kam i,j,v,t;
    tiv i:=2 nep 1 lum sz ra ova
        v:=arr[i];
        j:=i;
        tiv t:=0 dap j>1 & ord(v,arr[j-1]) ra ova arr[j]:=arr[j-1]; j:=j-1
        eki;
        arr[j]:=v
    eki
eki;

junk:=random(jiv);

tiv q:=1 nep 1 lum 20 ra A[q]:=random(kuz);

Sort(A,20,Less);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki;

Sort(A,20,ModLess);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki

eki
```
````

</details>
