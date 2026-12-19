begin integer i ; integer array q [ 1 : 2 ] , m [ 1 : 2 , 1 : 2 ] ;
q [ 1 ] := 1 ; q [ 2 ] := 2 ; q [ 3 ] := 3 ; m [ 3 , 3 ] := 9 ; m [ 1 , 3 ] := 4 ; m [ 2 , 1 ] := 5 ;
outinteger ( 1 , q [ 1 ] ) ; outinteger ( 1 , q [ 2 ] ) ; outinteger ( 1 , q [ 3 ] ) ; outinteger ( 1 , m [ 3 , 3 ] ) ; outinteger ( 1 , m [ 1 , 3 ] ) ; outinteger ( 1 , m [ 2 , 1 ] ) ;
i := 1 ; i := q [ i ] := 2 ; outinteger ( 1 , i ) ; outinteger ( 1 , q [ 1 ] ) ; outinteger ( 1 , q [ 2 ] )
end
