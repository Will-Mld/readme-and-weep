begin
  integer array w, fw[1:10, 1:10];
  integer array dist[1:10];
  integer n, r, u, v, k, total, pairs, inf;

  integer procedure rulea(b, p, q);
    value b, p, q; integer b, p, q;
    rulea := b;

  integer procedure ruleb(b, p, q);
    value b, p, q; integer b, p, q;
    ruleb := b * b + 3 * p + q;

  procedure print(i);
    value i; integer i;
  begin
    outinteger(1, i);
    outstring(1, "\n")
  end;

  procedure dijkstra(s, len, d);
    value s; integer s;
    integer procedure len;
    integer array d;
  begin
    integer array hk, hn[1:200];
    Boolean array done[1:10];
    integer size, x, y, key, cand;

    procedure push(newkey, node);
      value newkey, node; integer newkey, node;
    begin
      integer i, p;
      size := size + 1;
      i := size;
up:   if i > 1 then
      begin
        p := i % 2;
        if hk[p] > newkey then
        begin
          hk[i] := hk[p];
          hn[i] := hn[p];
          i := p;
          goto up
        end
      end;
      hk[i] := newkey;
      hn[i] := node
    end;

    procedure pop(topkey, topnode);
      integer topkey, topnode;
    begin
      integer i, c, lastkey, lastnode;
      topkey := hk[1];
      topnode := hn[1];
      lastkey := hk[size];
      lastnode := hn[size];
      size := size - 1;
      i := 1;
down: c := 2 * i;
      if c <= size then
      begin
        if c < size then
        begin
          if hk[c + 1] < hk[c] then c := c + 1
        end;
        if hk[c] < lastkey then
        begin
          hk[i] := hk[c];
          hn[i] := hn[c];
          i := c;
          goto down
        end
      end;
      hk[i] := lastkey;
      hn[i] := lastnode
    end;

    for y := 1 step 1 until n do
    begin
      d[y] := -1;
      done[y] := false
    end;
    size := 0;
    d[s] := 0;
    push(0, s);
next:
    if size > 0 then
    begin
      pop(key, x);
      if ! done[x] then
      begin
        done[x] := true;
        for y := 1 step 1 until n do
        begin
          if w[x, y] > 0 then
          begin
            cand := key + len(w[x, y], x, y);
            if d[y] < 0 | cand < d[y] then
            begin
              d[y] := cand;
              push(cand, y)
            end
          end
        end
      end;
      goto next
    end
  end;

  n := 10;
  inf := 100000000;
  r := 2024;
  for u := 1 step 1 until n do
    for v := 1 step 1 until n do
    begin
      w[u, v] := 0;
      if u != v then
      begin
        r := 75 * r + 74;
        r := r - (r % 65537) * 65537;
        if r - (r % 5) * 5 <= 1 then
          w[u, v] := r - (r % 17) * 17 + 1
      end
    end;

  dijkstra(1, rulea, dist);
  for v := 1 step 1 until n do print(dist[v]);
  dijkstra(1, ruleb, dist);
  for v := 1 step 1 until n do print(dist[v]);

  for u := 1 step 1 until n do
    for v := 1 step 1 until n do
    begin
      if u = v then fw[u, v] := 0
      else if w[u, v] > 0 then fw[u, v] := ruleb(w[u, v], u, v)
      else fw[u, v] := inf
    end;
  for k := 1 step 1 until n do
    for u := 1 step 1 until n do
      for v := 1 step 1 until n do
      begin
        if fw[u, k] < inf & fw[k, v] < inf then
        begin
          if fw[u, k] + fw[k, v] < fw[u, v] then
            fw[u, v] := fw[u, k] + fw[k, v]
        end
      end;

  pairs := 0;
  for u := 1 step 1 until n do
  begin
    total := 0;
    for v := 1 step 1 until n do
    begin
      if fw[u, v] < inf then
      begin
        total := total + fw[u, v];
        if u != v then pairs := pairs + 1
      end
    end;
    print(total)
  end;
  print(pairs)
end
