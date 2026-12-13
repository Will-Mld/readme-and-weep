begin integer i, j; **array** A[1:3, 1:4], B[1:4, 1:3];
**real procedure** Sum(lo, hi, v, f);
    **value** lo, hi; **integer** lo, hi, v; **real** f;
    **begin real** acc;
    acc := 0;
    **for** v := lo **step** 1 **until** hi **do** acc := acc + f;
    Sum := acc
**end** Sum;
**for** i := 1 **step** 1 **until** 3 **do** **for** j := 1 **step** 1 **until** 4 **do** A[i,j] := i+j;
**for** j := 1 **step** 1 **until** 4 **do** **for** i := 1 **step** 1 **until** 3 **do** B[j,i] := j-i;
outreal(1, Sum(1, 10, i, i*i)); outstring(1, "\n");
outreal(1, Sum(1, 100, i, 1/i)); outstring(1, "\n");
outreal(1, Sum(1, 3, i, Sum(1, 4, j, A[i,j]*B[j,i]))); outstring(1, "\n");
outreal(1, Sum(1, 50, i, 1/(i*(i+1)))); outstring(1, "\n")
end
