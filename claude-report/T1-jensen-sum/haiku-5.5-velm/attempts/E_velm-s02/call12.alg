begin
real procedure sumk ( k , lo , hi , term ) ; value k , lo , hi , term ;
integer k , lo , hi ;
real term ;
begin
real s ;
s := 0 ;
begin if lo < hi then for k := lo , k + 1 while k < hi do
begin outreal ( 1 , k ) ; outreal ( 1 , term ) ; outreal ( 1 , s ) ; outstring ( 1 , "|" ) ; s := s + term end end ;
sumk := s
end ;
integer i , j ;
outreal ( 1 , sumk ( i , 1 , 4 , i * i ) ) ; outstring ( 1 , "\n" )
end
