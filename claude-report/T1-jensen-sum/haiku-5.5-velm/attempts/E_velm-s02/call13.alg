begin
real procedure sumk ( k , lo , hi , term ) ; value k , lo , hi , term ;
integer k , lo , hi ;
real term ;
begin
real s ;
s := 0 ;
begin if lo < hi then for k := lo , k + 1 while k < hi do
begin outreal ( 1 , k ) ; outreal ( 1 , term ) ; outstring ( 1 , "|" ) ; s := s + term end end ;
sumk := s
end ;
integer i , j , g ;
g := 7 ;
i := 5 ;
outreal ( 1 , sumk ( i , 1 , 2 , g ) ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , sumk ( j , 1 , 2 , i + g ) ) ; outstring ( 1 , "\n" ) ;
outreal ( 1 , i ) ; outreal ( 1 , j ) ; outstring ( 1 , "\n" )
end
