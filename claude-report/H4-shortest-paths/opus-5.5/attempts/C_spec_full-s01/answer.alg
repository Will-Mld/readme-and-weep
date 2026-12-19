begin
  integer array wt[1:10, 1:10], d[1:10, 1:10], dist[1:10];
  integer n, inf, r, u, v, k, s, count;

  integer procedure mod(a, b);
    value a, b; integer a, b;
    mod := a - (a % b) * b;

  integer procedure rulea(w, u, v);
    value w, u, v; integer w, u, v;
    rulea := w;

  integer procedure ruleb(w, u, v);
    value w, u, v; integer w, u, v;
    ruleb := w * w + 3 * u + v;

  procedure print(x);
    value x; integer x;
  begin
    outinteger(1, x);
    outstring(1, "\n")
  end;

  procedure dijkstra(src, len, dis);
    value src; integer src;
    integer procedure len;
    integer array dis;
  begin
    integer array hk, hn[1:200];
    integer size, i, key, node, nd;

    procedure swap(a, b);
      value a, b; integer a, b;
    begin
      integer t;
      t := hk[a]; hk[a] := hk[b]; hk[b] := t;
      t := hn[a]; hn[a] := hn[b]; hn[b] := t
    end;

    procedure push(ky, nod);
      value ky, nod; integer ky, nod;
    begin
      integer c, p;
      size := size + 1;
      hk[size] := ky;
      hn[size] := nod;
      c := size;
    up:
      if c > 1 then
      begin
        p := c % 2;
        if hk[p] > hk[c] then
        begin
          swap(p, c);
          c := p;
          goto up
        end
      end
    end;

    procedure pop;
    begin
      integer p, c;
      key := hk[1];
      node := hn[1];
      hk[1] := hk[size];
      hn[1] := hn[size];
      size := size - 1;
      p := 1;
    down:
      c := 2 * p;
      if c <= size then
      begin
        if c < size then
        begin
          if hk[c + 1] < hk[c] then c := c + 1
        end;
        if hk[c] < hk[p] then
        begin
          swap(p, c);
          p := c;
          goto down
        end
      end
    end;

    for i := 1 step 1 until n do dis[i] := inf;
    size := 0;
    dis[src] := 0;
    push(0, src);
  next:
    if size > 0 then
    begin
      pop;
      if key = dis[node] then
      begin
        for i := 1 step 1 until n do
        begin
          if wt[node, i] > 0 then
          begin
            nd := key + len(wt[node, i], node, i);
            if nd < dis[i] then
            begin
              dis[i] := nd;
              push(nd, i)
            end
          end
        end
      end;
      goto next
    end
  end;

  procedure show;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      if dist[i] = inf then print(-1) else print(dist[i])
    end
  end;

  n := 10;
  inf := 100000000;
  r := 2024;
  for u := 1 step 1 until n do
    for v := 1 step 1 until n do
    begin
      wt[u, v] := 0;
      d[u, v] := inf;
      if u = v then d[u, v] := 0
      else
      begin
        r := mod(75 * r + 74, 65537);
        if mod(r, 5) <= 1 then
        begin
          wt[u, v] := mod(r, 17) + 1;
          d[u, v] := ruleb(wt[u, v], u, v)
        end
      end
    end;

  dijkstra(1, rulea, dist);
  show;
  dijkstra(1, ruleb, dist);
  show;

  for k := 1 step 1 until n do
    for u := 1 step 1 until n do
      for v := 1 step 1 until n do
      begin
        if d[u, k] < inf & d[k, v] < inf then
        begin
          if d[u, k] + d[k, v] < d[u, v] then
            d[u, v] := d[u, k] + d[k, v]
        end
      end;

  count := 0;
  for u := 1 step 1 until n do
  begin
    s := 0;
    for v := 1 step 1 until n do
    begin
      if d[u, v] < inf then
      begin
        s := s + d[u, v];
        if u != v then count := count + 1
      end
    end;
    print(s)
  end;
  print(count)
end
