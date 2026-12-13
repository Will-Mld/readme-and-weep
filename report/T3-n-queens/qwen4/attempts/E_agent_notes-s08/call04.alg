begin
    procedure p(x);
        integer x;
        begin
            integer j;
            if x > 0 then
                begin
                    j := x;
                    p(x-1)
                end
        end;
    p(3)
end
