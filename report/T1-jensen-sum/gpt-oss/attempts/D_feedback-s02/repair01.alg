begin
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];
   integer i, j;
   integer s1, total;
   real s2, s4;

   procedure sumInt(low, high, f); value sumInt;
      integer low, high;
      integer procedure f;
      integer procedure sumInt;
   begin
      sumInt := 0;
      for i := low step 1 until high do
         sumInt := sumInt + f(i);
   end;

   procedure sumReal(low, high, f); value sumReal;
      integer low, high;
      real procedure f;
      real procedure sumReal;
   begin
      sumReal := 0.0;
      for i := low step 1 until high do
         sumReal := sumReal + f(i);
   end;

   procedure sq(i); value sq;
      integer i;
      integer procedure sq;
   begin
      sq := i * i;
   end;

   procedure recip(k); value recip;
      integer k;
      real procedure recip;
   begin
      recip := 1.0 / k;
   end;

   procedure innerSum(j); value innerSum;
      integer j;
      integer procedure innerSum;
   begin
      innerSum := a[i,j] * b[j,i];
   end;

   procedure term(n); value term;
      integer n;
      real procedure term;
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
      total := total + sumInt(1,4,innerSum);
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
