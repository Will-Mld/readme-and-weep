begin
integer i ; Boolean b ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ;
begin if 5 > 1 then for i := 5 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ;
begin if 1 < 6 then for i := 1 , i + 2 while i < 6 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ;
begin if 3 < 3 then for i := 3 , i + 1 while i < 3 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ;
for i := 1 , i + 1 while i < 5 do outinteger ( 1 , i ) ;
outstring ( 1 , "\n" ) ;
b := true ;
if b then outstring ( 1 , "lej true\n" ) else outstring ( 1 , "lej false\n" ) ;
outinteger ( 1 , 7 - ( 2 - 1 ) ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 7 % 2 ) ;
if true & false then outstring ( 1 , "and?\n" ) else outstring ( 1 , "ok\n" ) ;
if 3 > 3 then outstring ( 1 , "gt?\n" ) else outstring ( 1 , "ok\n" )
end
