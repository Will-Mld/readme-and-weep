# T3 N-queens · Opus 5.5 · A_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_velm.txt) · [Reasoning summary](A_velm-s03.reasoning.md) · [Program files](A_velm-s03/)

**Result:** correct · time 31 s · 3,257 output tokens

Condition A-Velm: the Velm notes only (keywords listed, but not what they mean). Batch `velm`.

## Answer: correct

**Quick review.** *What it is:* 39 lines, 2 procedures; recursive place. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](A_velm-s03/answer.velm)

```velm
soru
  wob n, full, count;

  dov place(c, l, r, p);
    wob c, l, r, p;
  soru
    wob cc, ll, rr, pp;
    cc := c;
    ll := l;
    rr := r;
    pp := p;
    kiv cc = full - 1 dau count := count + 1;
    kiv cc < full - 1 & pp < full dau
    soru
      kiv entier(cc / pp) - 2 * entier(cc / (2 * pp)) = 0
        & entier(ll / pp) - 2 * entier(ll / (2 * pp)) = 0
        & entier(rr / pp) - 2 * entier(rr / (2 * pp)) = 0 dau
        place(cc + pp, (ll + pp) * 2, entier((rr + pp) / 2), 1);
      place(cc, ll, rr, pp * 2)
    nelo
  nelo;

  dov board;
  soru
    n := n + 1;
    full := full * 2;
    count := 0;
    place(0, 0, 0, 1);
    skn(1, entier(n));
    skn(1, entier(count));
    sks(1, "\n");
    kiv n < 10 dau board
  nelo;

  n := 0;
  full := 1;
  board
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real n , full , count ;

procedure place ( c , l , r , p ) ; value c , l , r , p ;
real c , l , r , p ;
begin
real cc , ll , rr , pp ;
cc := c ;
ll := l ;
rr := r ;
pp := p ;
if cc = ( full - 1 ) then count := count + 1 ;
if cc < ( full - 1 ) & pp < full then
begin
if ( entier ( cc / pp ) - ( 2 * entier ( cc / ( 2 * pp ) ) ) ) = 0
& ( entier ( ll / pp ) - ( 2 * entier ( ll / ( 2 * pp ) ) ) ) = 0
& ( entier ( rr / pp ) - ( 2 * entier ( rr / ( 2 * pp ) ) ) ) = 0 then
place ( cc + pp , ( ll + pp ) * 2 , entier ( ( rr + pp ) / 2 ) , 1 ) ;
place ( cc , ll , rr , pp * 2 )
end
end ;

procedure board ;
begin
n := n + 1 ;
full := full * 2 ;
count := 0 ;
place ( 0 , 0 , 0 , 1 ) ;
outinteger ( 1 , entier ( n ) ) ;
outinteger ( 1 , entier ( count ) ) ;
outstring ( 1 , "\n" ) ;
if n < 10 then board
end ;

n := 0 ;
full := 1 ;
board
end
```

</details>

Program output:

```
1 1 
2 0 
3 0 
4 2 
5 10 
6 4 
7 40 
8 92 
9 352 
10 724
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
The language report wasn't included in your message, so I had to infer what the keywords mean from the notes, and I haven't compiled or run the program. I inferred these from the order of the keyword list, which seems to follow ALGOL 60:
- `soru` / `nelo` = begin / end
- `kiv` / `dau` = if / then
- `wob` = integer
- `dov` = procedure

To limit the risk from a wrong guess, the program uses only these six words. It uses recursion instead of loops, and integers as bit sets instead of arrays.

```velm
soru
  wob n, full, count;

  dov place(c, l, r, p);
    wob c, l, r, p;
  soru
    wob cc, ll, rr, pp;
    cc := c;
    ll := l;
    rr := r;
    pp := p;
    kiv cc = full - 1 dau count := count + 1;
    kiv cc < full - 1 & pp < full dau
    soru
      kiv entier(cc / pp) - 2 * entier(cc / (2 * pp)) = 0
        & entier(ll / pp) - 2 * entier(ll / (2 * pp)) = 0
        & entier(rr / pp) - 2 * entier(rr / (2 * pp)) = 0 dau
        place(cc + pp, (ll + pp) * 2, entier((rr + pp) / 2), 1);
      place(cc, ll, rr, pp * 2)
    nelo
  nelo;

  dov board;
  soru
    n := n + 1;
    full := full * 2;
    count := 0;
    place(0, 0, 0, 1);
    skn(1, entier(n));
    skn(1, entier(count));
    sks(1, "\n");
    kiv n < 10 dau board
  nelo;

  n := 0;
  full := 1;
  board
nelo
```

`place` tries a queen in the current row at column bit `p`. It moves to the next row if the square is free, then also tries the remaining columns. `c`, `l` and `r` hold the occupied columns and the two sets of diagonals.

If it doesn't compile, send me the report's keyword list and I'll correct the words.
````

</details>
