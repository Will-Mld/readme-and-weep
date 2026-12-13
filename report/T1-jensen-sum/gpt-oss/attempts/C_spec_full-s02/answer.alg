begin
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];
   real s1, s2, total, s4, inner;
   integer i, j;

   procedure sum(low, high, sumproc, res);
      integer low, high;
      real procedure sumproc;
      real res;
   begin
      res := 0;
      for i := low step 1 until high do
         res := res + sumproc(i);
   end;

   procedure sq(i); value sq;
      integer i;
      real sq;
   begin
      sq := i * i;
   end;

   procedure recip(k); value recip;
      integer k;
      real recip;
   begin
      recip := 1.0 / k;
   end;

   procedure innerSum(j); value innerSum;
      integer j;
      real innerSum;
   begin
      innerSum := a[i,j] * b[j,i];
   end;

   procedure term(n); value term;
      integer n;
      real term;
   begin
      term := 1.0 / (n * (n + 1));
   end;

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
         a[i,j] := i + j;

   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
         b[j,i] := j - i;

   sum(1,10,sq,s1);
   sum(1,100,recip,s2);

   total := 0;
   for i := 1 step 1 until 3 do
      begin
         inner := 0;
         sum(1,4,innerSum,inner);
         total := total + inner;
      end;

   sum(1,50,term,s4);

   outinteger(1,s1);
   outstring(1,"\n");
   outreal(1,s2);
   outstring(1,"\n");
   outinteger(1,total);
   outstring(1,"\n");
   outreal(1,s4);
   outstring(1,"\n");
end.
