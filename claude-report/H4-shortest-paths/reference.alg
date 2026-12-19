begin
   comment H4: shortest paths with a heap and a cost procedure;
   integer hn, topk, topv, inf, n, u, v, r, cnt, s, k;
   integer array wt[1:10, 1:10], fw[1:10, 1:10], d1[1:10], d2[1:10], hk[1:200], hv[1:200];

   integer procedure md(x, q); value x, q; integer x, q;
   begin
      x := x - x % q * q;
      if x < 0 then x := x + q;
      md := x
   end md;

   procedure emit(z); value z; integer z;
   begin outinteger(1, z); outstring(1, "\n") end emit;

   integer procedure cost1(w, a, b); value w, a, b; integer w, a, b;
      cost1 := w;

   integer procedure cost2(w, a, b); value w, a, b; integer w, a, b;
      cost2 := w * w + 3 * a + b;

   procedure swap(i, j); value i, j; integer i, j;
   begin
      integer t;
      t := hk[i]; hk[i] := hk[j]; hk[j] := t;
      t := hv[i]; hv[i] := hv[j]; hv[j] := t
   end swap;

   procedure siftup(i); value i; integer i;
      if i > 1 then
         if hk[i] < hk[i % 2] then
         begin swap(i, i % 2); siftup(i % 2) end;

   procedure siftdown(i); value i; integer i;
   begin
      integer l, rr, sm, e;
      Boolean more;
      more := true;
      for e := 1 while more do
      begin
         l := 2 * i; rr := 2 * i + 1; sm := i;
         if l <= hn then if hk[l] < hk[sm] then sm := l;
         if rr <= hn then if hk[rr] < hk[sm] then sm := rr;
         if sm = i then more := false
         else begin swap(i, sm); i := sm end
      end
   end siftdown;

   procedure hpush(key, nd); value key, nd; integer key, nd;
   begin
      hn := hn + 1; hk[hn] := key; hv[hn] := nd;
      siftup(hn)
   end hpush;

   procedure hpop;
   begin
      topk := hk[1]; topv := hv[1];
      hk[1] := hk[hn]; hv[1] := hv[hn]; hn := hn - 1;
      if hn > 1 then siftdown(1)
   end hpop;

   procedure dijk(src, cost, dist); value src; integer src; integer procedure cost; integer array dist;
   begin
      integer a, b, nd, e;
      for a := 1 step 1 until 10 do dist[a] := inf;
      hn := 0; dist[src] := 0; hpush(0, src);
      for e := 1 while hn > 0 do
      begin
         hpop;
         a := topv;
         if topk = dist[a] then
            for b := 1 step 1 until 10 do
               if wt[a, b] > 0 then
               begin
                  nd := topk + cost(wt[a, b], a, b);
                  if nd < dist[b] then begin dist[b] := nd; hpush(nd, b) end
               end
      end
   end dijk;

   procedure floyd(cost); integer procedure cost;
   begin
      integer a, b, c;
      for a := 1 step 1 until 10 do
         for b := 1 step 1 until 10 do
            if a = b then fw[a, b] := 0
            else if wt[a, b] > 0 then fw[a, b] := cost(wt[a, b], a, b)
            else fw[a, b] := inf;
      for c := 1 step 1 until 10 do
         for a := 1 step 1 until 10 do
            for b := 1 step 1 until 10 do
               if fw[a, c] + fw[c, b] < fw[a, b] then fw[a, b] := fw[a, c] + fw[c, b]
   end floyd;

   inf := 100000; r := 2024;
   for u := 1 step 1 until 10 do
      for v := 1 step 1 until 10 do
      begin
         wt[u, v] := 0;
         if u != v then
         begin
            r := md(75 * r + 74, 65537);
            if md(r, 5) < 2 then wt[u, v] := md(r, 17) + 1
         end
      end;
   dijk(1, cost1, d1);
   dijk(1, cost2, d2);
   for v := 1 step 1 until 10 do emit(if d1[v] = inf then -1 else d1[v]);
   for v := 1 step 1 until 10 do emit(if d2[v] = inf then -1 else d2[v]);
   floyd(cost2);
   cnt := 0;
   for u := 1 step 1 until 10 do
   begin
      s := 0;
      for v := 1 step 1 until 10 do
         if fw[u, v] < inf then
         begin s := s + fw[u, v]; if u != v then cnt := cnt + 1 end;
      emit(s)
   end;
   emit(cnt)
end
