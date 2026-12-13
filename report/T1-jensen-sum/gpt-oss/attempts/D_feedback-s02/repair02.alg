begin
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];
   integer i, j;
   integer s1, total;
   real s2, s4;

   procedure sumInt(low, high, f); integer low, high; integer procedure f; integer result;
   begin
      result := 0;
      for i := low step 1 until high do
          result := result + f(i);
   end;
   procedure sumReal(low, high, f); integer low, high; real procedure f; real result;
   begin
      result := 0.0;
      for i := low step 1 until high do
          result := result + f(i);
   end;
   procedure sq(i); integer i; integer result;
   begin
      result := i * i;
   end;
   procedure recip(k); integer k; real result;
   begin
      result := 1.0 / k;
   end;
   procedure innerSum(j); integer j; integer result;
   begin
      result := a[i,j] * b[j,i];
   end;
   procedure term(n); integer n; real result;
   begin
      result := 1.0 / (n * (n + 1));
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
