begin integer i ;
procedure P ( k , t ) ; value k , t ; integer k ; integer t ;
begin outinteger ( 1 , t ) ; k := 5 ; outinteger ( 1 , t ) ; outinteger ( 1 , k ) ; outinteger ( 1 , i ) end ;
procedure Q ( k , t ) ; integer k ; integer t ;
begin outinteger ( 1 , t ) ; k := 5 ; outinteger ( 1 , t ) ; outinteger ( 1 , k ) ; outinteger ( 1 , i ) end ;
i := 2 ; P ( i , i * i ) ; outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
i := 2 ; Q ( i , i * i ) ; outinteger ( 1 , i )
end
