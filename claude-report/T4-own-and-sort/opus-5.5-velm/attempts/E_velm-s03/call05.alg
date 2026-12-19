begin
real procedure f ( b ) ; integer b ;
begin own real s ; if b then s := 1 else s := s + 1 ; f := s end ;
outinteger ( 1 , f ( true ) ) ; outinteger ( 1 , f ( false ) ) ; outinteger ( 1 , f ( false ) )
end
