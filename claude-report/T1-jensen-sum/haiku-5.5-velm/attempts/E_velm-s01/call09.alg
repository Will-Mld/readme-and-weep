begin
real procedure setx ( x ) ; value x ;
real x ;
begin x := 5.0 end ;
integer i , m ;
i := 0 ;
begin if 1 < 5 then for m := 1 , m + 1 while m < 5 do outinteger ( 1 , m ) end ;
outstring ( 1 , "\n" ) ;
begin if 1 < 5 then for m := 1 , m + 1 while m < 5 do begin outinteger ( 1 , m ) end end ;
outstring ( 1 , "\n" ) ;
setx ( i ) ;
outinteger ( 1 , i ) ;
outstring ( 1 , "\n" )
end
