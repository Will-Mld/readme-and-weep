begin
real procedure setx ( x ) ; value x ;
real x ;
begin x := 5.0 end ;
integer m ;
real r ;
r := 0.0 ;
begin if 1 < 6 then for m := 1 , m + 1 while m < 6 do outinteger ( 1 , m ) end ;
outstring ( 1 , "\n" ) ;
setx ( r ) ;
outreal ( 1 , r ) ;
outstring ( 1 , "\n" )
end
