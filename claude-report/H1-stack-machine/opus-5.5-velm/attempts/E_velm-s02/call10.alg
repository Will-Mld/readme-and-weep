begin
integer array a [ 0 : 4 ] ; integer i , j , m ;
Boolean t ;
i := - 7 ; m := 3 ;
j := i % m ; outinteger ( 1 , j ) ;
j := i - ( ( i % m ) * m ) ; outinteger ( 1 , j ) ;
i := 7 ; m := - 2 ; j := i % m ; outinteger ( 1 , j ) ;
i := - 9 ; m := - 2 ; j := i % m ; outinteger ( 1 , j ) ;
i := - 8 ; m := 3 ; j := i % m ; outinteger ( 1 , j ) ;
i := 0 ; if i = 0 then outstring ( 1 , "z" ) else outstring ( 1 , "n" ) ;
i := 3 ; if i < 3 then outstring ( 1 , "bad" ) else outstring ( 1 , "ok" ) ;
if i != 3 then outstring ( 1 , "bad" ) else outstring ( 1 , "ok" ) ;
t := true ; if t then outstring ( 1 , "T" ) else outstring ( 1 , "F" ) ;
t := false ; if t then outstring ( 1 , "T" ) else outstring ( 1 , "F" ) ;
i := 70000 ; j := i * 20000 ; outinteger ( 1 , j ) ;
i := 1999999999 ; j := i % 10 ; outinteger ( 1 , j ) ;
i := 5 ; j := i - 3 ; outinteger ( 1 , j ) ; j := i + 3 ; outinteger ( 1 , j )
end
