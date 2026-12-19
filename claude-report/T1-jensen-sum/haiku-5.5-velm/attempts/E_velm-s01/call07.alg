begin
real procedure sum ( k , lo , hi , term ) ;
value k , term ;
integer k , lo , hi ;
real term ;
begin
outinteger ( 1 , lo ) ; outinteger ( 1 , hi ) ; outstring ( 1 , "\n" ) ;
sum := 0.0
end ;
integer i ;
integer m ;
begin if 1 < 3 then for m := 1 , m + 1 while m < 3 do outinteger ( 1 , m ) end ;
outstring ( 1 , "\n" ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do outinteger ( 1 , i ) end ;
outstring ( 1 , "\n" ) ;
i := 2 ;
m := sum ( i , 1 , 3 , 1.0 * i ) ;
outstring ( 1 , "end\n" )
end
