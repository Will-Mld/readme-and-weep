begin
integer procedure g ( restart ) ; value restart ; Boolean restart ;
begin own integer c ; integer t ;
if restart then c := 10 else begin t := c + 1 ; c := t end ;
g := c
end ;
integer r ;
r := g ( true ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := g ( false ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := g ( false ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" )
end
