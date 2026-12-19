# T1 Jensen sum · Haiku 5.5 · C_velm · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s01.reasoning.md) · [Program files](C_velm-s01/)

**Result:** correct · time 54 s · 12,034 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 17 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s01/answer.velm)

```velm
soru
tek kk, ii, jj, n1, n3;
wob x2, x4;
tek hup a[1:4, 1:5], b[1:5, 1:4];
wob dov Sum (idx, lo, hi, f); vok idx, f; tek idx, lo, hi; wob f;
soru wob acc; acc:=0; rax idx:=lo jeb 1 gom hi+1 pul acc:=acc+f; Sum:=acc nelo;
rax ii:=1 jeb 1 gom 4 pul rax jj:=1 jeb 1 gom 5 pul soru a[ii,jj]:=ii+jj; b[jj,ii]:=jj-ii nelo;
n1:=Sum(kk,1,10,kk*kk);
skn(1,n1); sks(1,"\n");
x2:=Sum(kk,1,100,1/kk);
skr(1,x2); sks(1,"\n");
n3:=Sum(ii,1,3,Sum(jj,1,4,a[ii,jj]*b[jj,ii]));
skn(1,n3); sks(1,"\n");
x4:=Sum(kk,1,50,1/(kk*(kk+1)));
skr(1,x4); sks(1,"\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer kk , ii , jj , n1 , n3 ;
real x2 , x4 ;
integer array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;
real procedure Sum ( idx , lo , hi , f ) ; value lo , hi ; integer idx , lo , hi ; real f ;
begin real acc ; acc := 0 ; begin if lo < ( hi + 1 ) then for idx := lo , idx + 1 while idx < ( hi + 1 ) do acc := acc + f end ; Sum := acc end ;
begin if 1 < 4 then for ii := 1 , ii + 1 while ii < 4 do begin if 1 < 5 then for jj := 1 , jj + 1 while jj < 5 do begin a [ ii , jj ] := ii + jj ; b [ jj , ii ] := jj - ii end end end ;
n1 := Sum ( kk , 1 , 10 , kk * kk ) ;
outinteger ( 1 , n1 ) ; outstring ( 1 , "\n" ) ;
x2 := Sum ( kk , 1 , 100 , 1 / kk ) ;
outreal ( 1 , x2 ) ; outstring ( 1 , "\n" ) ;
n3 := Sum ( ii , 1 , 3 , Sum ( jj , 1 , 4 , a [ ii , jj ] * b [ jj , ii ] ) ) ;
outinteger ( 1 , n3 ) ; outstring ( 1 , "\n" ) ;
x4 := Sum ( kk , 1 , 50 , 1 / ( kk * ( kk + 1 ) ) ) ;
outreal ( 1 , x4 ) ; outstring ( 1 , "\n" )
end
```

</details>

Program output:

```
385 
5.18737751764 
34 
0.980392156863
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru
tek kk, ii, jj, n1, n3;
wob x2, x4;
tek hup a[1:4, 1:5], b[1:5, 1:4];
wob dov Sum (idx, lo, hi, f); vok idx, f; tek idx, lo, hi; wob f;
soru wob acc; acc:=0; rax idx:=lo jeb 1 gom hi+1 pul acc:=acc+f; Sum:=acc nelo;
rax ii:=1 jeb 1 gom 4 pul rax jj:=1 jeb 1 gom 5 pul soru a[ii,jj]:=ii+jj; b[jj,ii]:=jj-ii nelo;
n1:=Sum(kk,1,10,kk*kk);
skn(1,n1); sks(1,"\n");
x2:=Sum(kk,1,100,1/kk);
skr(1,x2); sks(1,"\n");
n3:=Sum(ii,1,3,Sum(jj,1,4,a[ii,jj]*b[jj,ii]));
skn(1,n3); sks(1,"\n");
x4:=Sum(kk,1,50,1/(kk*(kk+1)));
skr(1,x4); sks(1,"\n")
nelo
```
````

</details>
