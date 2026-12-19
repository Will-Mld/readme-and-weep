begin
integer i ; Boolean T , F ;
procedure p ( s , b ) ; Boolean b ; label s ; begin outstring ( 1 , s ) ; if b then outstring ( 1 , " T\n" ) else outstring ( 1 , " F\n" ) end ;
T := true ; F := false ;
p ( "T|T&F" , T | T & F ) ; p ( "F&T|T" , F & T | T ) ; p ( "F&F|T" , F & F | T ) ; p ( "!F&F" , ! F & F ) ; p ( "!T|T" , ! T | T ) ;
p ( "1<2" , 1 < 2 ) ; p ( "2<2" , 2 < 2 ) ; p ( "2<=2" , 2 <= 2 ) ; p ( "3>2" , 3 > 2 ) ; p ( "2>2" , 2 > 2 ) ; p ( "2=2" , 2 = 2 ) ; p ( "2>=2" , 2 >= 2 ) ;
p ( "2=2&3>2" , 2 = 2 & 3 > 2 ) ; p ( "2!=2" , 2 != 2 ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 3 > 1 then for i := 3 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 1 then for i := 1 , i + 1 while i < 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
for i := 1 , 2 , 5 do outinteger ( 1 , i )
end
