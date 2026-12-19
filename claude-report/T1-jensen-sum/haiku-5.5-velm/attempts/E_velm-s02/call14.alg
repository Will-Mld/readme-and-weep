begin
real procedure sumk ( k , lo , hi , term ) ; value k , lo , hi , term ;
integer k , lo , hi ;
real term ;
begin
real s ;
s := 0 ;
begin if lo < hi then for k := lo , k + 1 while k < hi do
begin outreal ( 1 , k ) ; outreal ( 1 , hi ) ; outreal ( 1 , lo ) ; outstring ( 1 , "|" ) ; s := s + term end end ;
sumk := s
end ;
integer i , j , g ;
outreal ( 1 , sumk ( i , 1 , 4 , 1 ) ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , sumk ( j , 1 , 4 , 1 ) ) ; outstring ( 1 , "\n" )
end
