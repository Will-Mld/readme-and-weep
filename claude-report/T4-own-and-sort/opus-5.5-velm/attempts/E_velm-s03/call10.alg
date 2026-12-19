begin integer i ; Boolean p , q ;
integer procedure m ( x , y ) ; integer x , y ; m := x - ( ( x % y ) * y ) ;
procedure t ( b ) ; value b ; Boolean b ; if b then outstring ( 1 , "T " ) else outstring ( 1 , "F " ) ;
integer array a [ 1 : 2 ] ;
outinteger ( 1 , m ( 1234567 , 100 ) ) ;
t ( true | true & false ) ; t ( false & true | true ) ; t ( 1 < 2 & 3 < 4 ) ; t ( 1 = 1 | 1 = 2 & 1 = 2 ) ;
t ( 2 <= 2 ) ; t ( 2 >= 3 ) ; t ( 2 != 3 ) ; t ( ! false ) ;
i := 5 ; begin integer j ; j := i ; i := 6 ; outinteger ( 1 , j ) end ;
begin Boolean qxp1x2 ; Boolean procedure qxc1x2 ( c ) ; Boolean c ; begin qxp1x2 := false ; qxc1x2 := c end ; qxp1x2 := true ; for i := 1 , 2 , ( if qxp1x2 then 5 else i + 1 ) while qxc1x2 ( i < 8 ) do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
a [ 1 ] := 10 ; outinteger ( 1 , a [ 1 ] ) ; a [ 2 ] := 20 ; outinteger ( 1 , a [ 2 ] ) ; a [ 3 ] := 30 ; outinteger ( 1 , a [ 3 ] )
end
