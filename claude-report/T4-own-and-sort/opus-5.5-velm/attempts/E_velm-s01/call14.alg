begin integer i , s ; integer array a [ 1 : 3 ] ;
i := 7 ; s := i % 2 ; outinteger ( 1 , s ) ;
s := 39022 ; s := ( 25173 * s ) + 13849 ; outinteger ( 1 , s ) ;
s := s - ( ( s % 65536 ) * 65536 ) ; outinteger ( 1 , s ) ;
a [ 3 ] := 4 ; outinteger ( 1 , a [ 3 ] )
end
