begin
    boolean array uc[1:10];
    integer total;
    procedure place(y, m);
        integer y, m;
        integer j;
        begin
            for j := 1 step 1 until m do
                if uc[j] then place(y+1, m)
        end;
    total := 0;
    place(1, 4)
end
