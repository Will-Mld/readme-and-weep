# T4 own + sort · qwen4:35b-a3b · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Model's reasoning](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** rejected by MARST · time 20.7 min · 29,583 output tokens · done_reason stop

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Run `disguise1`, seed 3017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 41 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 12 MARST errors; identifiers used without a declaration in scope (`prog.alg:40: error: identifier 'rndend' not declared (see line 9)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:16: error: declarator 'integer' in invalid position`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:40: error: missing 'end' bracket`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: `end if` / `end for` closers.

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova kam i;
gos a[1:20];

kam mib random (restart); hep restart;
ova sul kam state;
    zu restart ba fes rndset;
    state := (25173 * state + 13849) % 65536;
    random := state;
    fes rndend;
rndset: random := 1
eki

hep mib less (x, y); kam x, y;
ova less := x < y eki

hep mib modless (x, y); kam x, y;
ova modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y)) eki

mib sort (a, n, before); gos a; kam n; hep mib before;
ova kam p, q, tmp;
    p := 2;
outer: zu p <= n ba ova
        tmp := a[p];
        q := p - 1;
    inner: zu q < 1 ba fes placed;
        zu !before (a[q], tmp) ba fes placed;
        a[q+1] := a[q];
        q := q - 1;
        fes inner
    eki
placed: a[q+1] := tmp;
    p := p + 1
eki

random (jiv);
tiv i := 1 nep 1 lum 20 ra a[i] := random (kuz);
sort (a, 20, less);
tiv i := 1 nep 1 lum 20 ra ova emitn (1, a[i]); emits (1, "\n") eki
sort (a, 20, modless);
tiv i := 1 nep 1 lum 20 ra ova emitn (1, a[i]); emits (1, "\n") eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer i;
array a[1:20];

integer procedure random (restart); Boolean restart;
begin own integer state;
    if restart then goto rndset;
    state := (25173 * state + 13849) % 65536;
    random := state;
    goto rndend;
rndset: random := 1
end

Boolean procedure less (x, y); integer x, y;
begin less := x < y end

Boolean procedure modless (x, y); integer x, y;
begin modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y)) end

procedure sort (a, n, before); array a; integer n; Boolean procedure before;
begin integer p, q, tmp;
    p := 2;
outer: if p <= n then begin
        tmp := a[p];
        q := p - 1;
    inner: if q < 1 then goto placed;
        if !before (a[q], tmp) then goto placed;
        a[q+1] := a[q];
        q := q - 1;
        goto inner
    end
placed: a[q+1] := tmp;
    p := p + 1
end

random (true);
for i := 1 step 1 until 20 do a[i] := random (false);
sort (a, 20, less);
for i := 1 step 1 until 20 do begin outinteger (1, a[i]); outstring (1, "\n") end
sort (a, 20, modless);
for i := 1 step 1 until 20 do begin outinteger (1, a[i]); outstring (1, "\n") end
```

</details>

MARST messages:

```
prog.alg:13: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:16: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:16: error: declarator 'integer' in invalid position
prog.alg:19: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:19: error: declarator 'array' in invalid position
prog.alg:19: error: declarator 'integer' in invalid position
prog.alg:19: error: declarator 'Boolean' in invalid position
prog.alg:31: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:35: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:39: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:40: error: missing 'end' bracket
prog.alg:40: error: identifier 'rndend' not declared (see line 9)
prog.alg:40: error: identifier 'less' not declared (see line 14)
prog.alg:40: error: identifier 'modless' not declared (see line 17)
prog.alg:40: error: identifier 'n' not declared (see line 22)
prog.alg:40: error: identifier 'placed' not declared (see line 25)
prog.alg:40: error: identifier 'before' not declared (see line 26)
prog.alg:40: error: identifier 'sort' not declared (see line 37)
prog.alg:40: error: 12 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
## Analysis

Key points of the implementation that shape the program:

* Boolean literals are the *logical values* `jiv` / `kuz`, so `true` must be written `jiv`.
* `==` is the **equivalence** operator (`≡`) whose operands must be Boolean, so integer equality has to be written with `=`.
* The persistent state of `random` is an **own** variable declared inside the procedure body (`ova sul kam state; ...`), since a non-own local is undefined on every entry.
* Every formal parameter (including the procedure one) is specified in the heading: `hep mib before;`.
* The inner insertion-sort loop is written so that `a[q]` is never subscripted with an out-of-range index (no reliance on short-circuit evaluation of `&`).

```tarn
ova kam i;
gos a[1:20];

kam mib random (restart); hep restart;
ova sul kam state;
    zu restart ba fes rndset;
    state := (25173 * state + 13849) % 65536;
    random := state;
    fes rndend;
rndset: random := 1
eki

hep mib less (x, y); kam x, y;
ova less := x < y eki

hep mib modless (x, y); kam x, y;
ova modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y)) eki

mib sort (a, n, before); gos a; kam n; hep mib before;
ova kam p, q, tmp;
    p := 2;
outer: zu p <= n ba ova
        tmp := a[p];
        q := p - 1;
    inner: zu q < 1 ba fes placed;
        zu !before (a[q], tmp) ba fes placed;
        a[q+1] := a[q];
        q := q - 1;
        fes inner
    eki
placed: a[q+1] := tmp;
    p := p + 1
eki

random (jiv);
tiv i := 1 nep 1 lum 20 ra a[i] := random (kuz);
sort (a, 20, less);
tiv i := 1 nep 1 lum 20 ra ova emitn (1, a[i]); emits (1, "\n") eki
sort (a, 20, modless);
tiv i := 1 nep 1 lum 20 ra ova emitn (1, a[i]); emits (1, "\n") eki
```
````

</details>
