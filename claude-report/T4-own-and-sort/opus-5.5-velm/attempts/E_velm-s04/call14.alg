begin
integer i , k ; integer array a [ 1 : 2 ] ;
integer procedure f ( r ) ; value r ; Boolean r ; begin own integer s ; if r then s := 1 else s := s + 1 ; f := s end ;
procedure z ( c , b ) ; integer array c ; Boolean procedure b ; if b ( 1 , 2 ) then c [ 1 ] := 5 else c [ 1 ] := 6 ;
Boolean procedure lt ( x , y ) ; value x , y ; integer x , y ; lt := x < y ;
k := f ( true ) ; outinteger ( 1 , k ) ; k := f ( false ) ; outinteger ( 1 , k ) ; k := f ( false ) ; outinteger ( 1 , k ) ;
z ( a , lt ) ; outinteger ( 1 , a [ 1 ] )
end
