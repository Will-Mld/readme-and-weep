begin
    integer total;
    procedure p(m);
        integer m;
        integer j;
        begin
            for j := 1 step 1 until m do
                total := total + j
        end;
    total := 0;
    p(3)
end
