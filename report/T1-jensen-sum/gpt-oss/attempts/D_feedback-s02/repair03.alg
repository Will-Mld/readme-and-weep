begin
   integer i, j, s1, total, inner;
   real s2, s4;
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];

   procedure sumInt(low, high, f); value low, high, f; integer low, high; integer procedure f;
   begin
      integer i, res;
      res := 0;
      for i := low step 1 until high do
         res := res + f(i);
      sumInt := res;
   end;

   procedure sumReal(low, high, f); value low, high, f; integer low, high; real procedure f;
   begin
      integer i; real res;
      res := 0.0;
      for i := low step 1 until high do
         res := res + f(i);
      sumReal := res;
   end;

   procedure sq(i); value i; integer sq;
   begin
      sq := i * i;
   end;

   procedure recip(k); value k; real recip;
   begin
      recip := 1.0 / k;
   end;

   procedure innerSum(j); value j; integer innerSum;
   begin
      innerSum := a[i,j] * b[j,i];
   end;

   procedure term(n); value n; real term;
   begin
      term := 1.0 / (n * (n + 1));
   end;

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
         a[i,j] := i + j;
   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
         b[j,i] := j - i;

   s1 := sumInt(1,10,sq);
   s2 := sumReal(1,100,recip);

   total := 0;
   for i := 1 step 1 until 3 do
   begin
      inner := sumInt(1,4,innerSum);
      total := total + inner;
   end;

   s4 := sumReal(1,50,term);

   outinteger(1,s1);
   outstring(1,"\n");
   outreal(1,s2);
   outstring(1,"\n");
   outinteger(1,total);
   outstring(1,"\n");
   outreal(1,s4);
   outstring(1,"\n");
end.
