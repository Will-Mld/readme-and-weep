begin
integer procedure g ( restart ) ; value restart ; Boolean restart ;
begin own integer c ; integer t ;
if restart then c := 1 else begin t := 25173 * ( c + 13849 ) ; c := t end ;
g := c
end ;
integer r , u ;
r := g ( true ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := g ( false ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
u := 25173 * ( 1 + 13849 ) ; outinteger ( 1 , u ) ; outstring ( 1 , "\n" )
end
