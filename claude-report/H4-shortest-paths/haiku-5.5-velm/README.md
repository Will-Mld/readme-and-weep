# H4 Shortest paths × Haiku 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: mixed** (C-Velm 1/3 · F-Velm 2/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 1/3 |  | rejected by the translator 2 | 143 s | [C_velm.txt](prompts/C_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 2/3 |  | wrong output 1 | 113 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s01](attempts/C_velm-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 87 lines, 5 procedures.

*Automatic checks:* none found by the automatic checks.

```velm
soru
tek hs, pk, pn, rv, tmp, m, u, v, k, s, t, tot, cnt;
tek hup hk[1:200], hn[1:200];
tek hup wt[1:11,1:11], fw[1:11,1:11];
tek hup dd[1:11], dA[1:11], dB[1:11], vis[1:11];
tek dov lenA (ua, va); tek ua, va; lenA := wt[ua,va];
tek dov lenB (ua, va); tek ua, va; lenB := ((wt[ua,va]*wt[ua,va])+(3*ua))+va;
dov hpush (kk, nn); tek kk, nn;
soru tek ci, cp, tk, tn;
   hs := hs+1; hk[hs] := kk; hn[hs] := nn;
   ci := hs;
   sup: kiv ci>1 dau soru
      cp := (ci%2);
      kiv hk[cp]>hk[ci] dau soru
         tk := hk[cp]; hk[cp] := hk[ci]; hk[ci] := tk;
         tn := hn[cp]; hn[cp] := hn[ci]; hn[ci] := tn;
         ci := cp;
         zaq sup
      nelo
   nelo
nelo;
dov hpop;
soru tek ci, cc, tk, tn;
   pk := hk[1]; pn := hn[1];
   hk[1] := hk[hs]; hn[1] := hn[hs];
   hs := hs-1;
   ci := 1;
   sdn: cc := 2*ci;
   kiv cc<=hs dau soru
      kiv cc+1<=hs dau soru kiv hk[cc+1]<hk[cc] dau cc := cc+1 nelo;
      kiv hk[cc]<hk[ci] dau soru
         tk := hk[cc]; hk[cc] := hk[ci]; hk[ci] := tk;
         tn := hn[cc]; hn[cc] := hn[ci]; hn[ci] := tn;
         ci := cc;
         zaq sdn
      nelo
   nelo
nelo;
dov dijk (lf); tek dov lf;
soru tek ci, cu, cv, cd, cnd;
   rax ci := 1 jeb 1 gom 11 pul soru dd[ci] := 100000000; vis[ci] := 0 nelo;
   dd[1] := 0;
   hs := 0;
   hpush(0, 1);
   ml: kiv hs>0 dau soru
      hpop;
      cu := pn; cd := pk;
      kiv vis[cu]=0 dau soru
         vis[cu] := 1;
         rax cv := 1 jeb 1 gom 11 pul kiv wt[cu,cv]>0 dau soru
            cnd := cd+lf(cu,cv);
            kiv cnd<dd[cv] dau soru dd[cv] := cnd; hpush(cnd, cv) nelo
         nelo
      nelo;
      zaq ml
   nelo
nelo;
rv := 2024;
rax u:=1 jeb 1 gom 11 pul rax v:=1 jeb 1 gom 11 pul wt[u,v] := 0;
rax u:=1 jeb 1 gom 11 pul
   rax v:=1 jeb 1 gom 11 pul
      kiv u!=v dau soru
         tmp := (75*rv)+74;
         rv := tmp-(65537*(tmp%65537));
         m := rv-(5*(rv%5));
         kiv m<=1 dau wt[u,v] := (rv-(17*(rv%17)))+1
      nelo;
dijk(lenA);
rax u:=1 jeb 1 gom 11 pul kiv dd[u]>=100000000 dau dA[u] := -1 mez dA[u] := dd[u];
dijk(lenB);
rax u:=1 jeb 1 gom 11 pul kiv dd[u]>=100000000 dau dB[u] := -1 mez dB[u] := dd[u];
rax u:=1 jeb 1 gom 11 pul rax v:=1 jeb 1 gom 11 pul
   kiv u=v dau fw[u,v] := 0 mez kiv wt[u,v]>0 dau fw[u,v] := lenB(u,v) mez fw[u,v] := 100000000;
rax k:=1 jeb 1 gom 11 pul rax u:=1 jeb 1 gom 11 pul rax v:=1 jeb 1 gom 11 pul
   kiv fw[u,k]+fw[k,v]<fw[u,v] dau fw[u,v] := fw[u,k]+fw[k,v];
rax u:=1 jeb 1 gom 11 pul skn(1,dA[u]);
sks(1,"\n");
rax u:=1 jeb 1 gom 11 pul skn(1,dB[u]);
sks(1,"\n");
rax s:=1 jeb 1 gom 11 pul soru tot:=0; rax t:=1 jeb 1 gom 11 pul kiv fw[s,t]<100000000 dau tot:=tot+fw[s,t]; skn(1,tot) nelo;
sks(1,"\n");
cnt := 0;
rax s:=1 jeb 1 gom 11 pul rax t:=1 jeb 1 gom 11 pul kiv (s!=t)&(fw[s,t]<100000000) dau cnt:=cnt+1;
skn(1,cnt);
sks(1,"\n");
nelo
```

Output:

```
0 10 14 15 25 13 12 19 16 14 
0 105 150 164 293 126 122 215 172 157 
1504 615 957 0 492 811 913 1293 1467 1697 
81
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 87 lines, 5 procedures | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | rejected by the translator | tr | 72 lines | rejected by the Velm translator: `line 11: unexpected text after the end of the program: 'dov'` | output-limit: reply cut by output-token cap; only continuation extracted ('unexpected text after end of program: dov'); join attempt still has a gap at the seam (lenA body lost) so not proven |
| [C_velm-s03](attempts/C_velm-s03.md) | rejected by the translator | tr | 19 lines | rejected by the Velm translator: `line 2: unexpected text after the end of the program: 'Dij'` | output-limit: reply cut at the output limit; only the last part (18 lines) was taken as the program |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | tr → ok → final ok | 109 lines, 5 procedures | 4 ALGOL word(s) written from memory instead of Velm (go) |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | tr → ok → final ok | 102 lines, 5 procedures | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | wrong output | ran → final wrong | 113 lines, 6 procedures | printed 31 numbers, 4 of 31 right; first wrong: #2 is 9, expected 10 | unclear: 4 of 31 values right; compiled and ran, submitted without checking the values; not traced |
