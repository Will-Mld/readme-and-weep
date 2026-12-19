begin
integer array a [ 1 : 2 , 1 : 3 ] ;
integer array c [ 1 : 4 ] ;
integer i , j ;
a [ 1 , 1 ] := 7 ;
outinteger ( 1 , a [ 1 , 1 ] ) ; outstring ( 1 , "\n" ) ;
i := 3 ; j := 4 ;
a [ i , j ] := 9 ;
outinteger ( 1 , a [ i , j ] ) ; outstring ( 1 , "\n" ) ;
c [ 2 ] := 5 ;
outinteger ( 1 , c [ 2 ] ) ; outstring ( 1 , "\n" )
end
