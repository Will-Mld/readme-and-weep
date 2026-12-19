begin
integer i , n ;
real procedure sum ( k , lo , hi , term ) ; value k , lo , hi , term ;

integer k , lo , hi ;
real term ;
begin
real s ;
s := 0 ;
begin if lo < hi then for k := lo , k + 1 while k < hi do
begin
outinteger ( 1 , k ) ; outreal ( 1 , term ) ; outstring ( 1 , "\n" ) ;
s := s + term
end end ;
sum := s
end ;
outreal ( 1 , sum ( i , 1 , 3 , i * i ) ) ;
outstring ( 1 , "\n" ) ;
end
