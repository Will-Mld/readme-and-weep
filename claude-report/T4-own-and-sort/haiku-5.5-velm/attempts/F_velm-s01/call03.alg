begin
integer procedure f ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then begin state := 1 ; f := 1 end
else begin t := 25173 * ( state + 13849 ) ; f := t end
end ;
integer r , u , w ;
r := f ( true ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
u := f ( false ) ; outinteger ( 1 , u ) ; outstring ( 1 , "\n" ) ;
w := f ( false ) ; outinteger ( 1 , w ) ; outstring ( 1 , "\n" ) ;
u := 39022 ; w := u % 65536 ; outinteger ( 1 , w ) ; outstring ( 1 , "\n" ) ;
w := u - ( ( u % 65536 ) * 65536 ) ; outinteger ( 1 , w ) ; outstring ( 1 , "\n" )
end
