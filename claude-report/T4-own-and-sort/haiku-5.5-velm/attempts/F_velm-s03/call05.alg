begin
integer t , s , q ;
s := 1 ;
t := 25173 * ( s + 13849 ) ;
outinteger ( 1 , t ) ; outstring ( 1 , "\n" ) ;
q := t % 65536 ;
outinteger ( 1 , q ) ; outstring ( 1 , "\n" ) ;
s := t - ( 65536 * ( t % 65536 ) ) ;
outinteger ( 1 , s ) ; outstring ( 1 , "\n" ) ;
s := 25173 * ( s + 13849 ) ;
outinteger ( 1 , s ) ; outstring ( 1 , "\n" )
end
