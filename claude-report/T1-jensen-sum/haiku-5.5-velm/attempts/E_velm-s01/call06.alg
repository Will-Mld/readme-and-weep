begin
real procedure sum ( k , lo , hi , term ) ;
value k , term ;
integer k , lo , hi ;
real term ;
begin
real s ;
s := 0.0 ;
begin if lo < hi then for k := lo , k + 1 while k < hi do
begin outinteger ( 1 , k ) ; outreal ( 1 , term ) ; outstring ( 1 , "\n" ) end end ;
sum := s
end ;
integer i ;
real r ;
r := sum ( i , 1 , 3 , 1.0 * ( i * i ) ) ;
outreal ( 1 , r ) ; outstring ( 1 , "\n" )
end
