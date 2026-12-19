begin
real n , count ;
procedure try ( row ) ; value row ;
real row ;
begin
outstring ( 1 , "row=" ) ;
outinteger ( 1 , row ) ;
outstring ( 1 , "\n" ) ;
if row > n then count := count + 1 else
begin
outstring ( 1 , "else\n" )
end
end ;
n := 1 ;
count := 0 ;
try ( 1 ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end
