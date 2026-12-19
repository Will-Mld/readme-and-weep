begin
real n , k , i , count ;
real array col [ 1 : 9 ] , up [ 2 : 19 ] , dn [ - 9 : 8 ] ;

procedure place ;
begin
real c ;
if k > n then count := count + 1 ;
if k <= n then
begin
begin if 1 < n then for c := 1 , c + 1 while c < n do
begin
if ( col [ c ] + ( up [ k + c ] + dn [ k - c ] ) ) = 0 then
begin
col [ c ] := 1 ;
up [ k + c ] := 1 ;
dn [ k - c ] := 1 ;
k := k + 1 ;
place ;
k := k - 1 ;
col [ c ] := 0 ;
up [ k + c ] := 0 ;
dn [ k - c ] := 0
end
end end
end
end ;

begin if 1 < 10 then for i := 1 , i + 1 while i < 10 do col [ i ] := 0 end ;
begin if 2 < 20 then for i := 2 , i + 1 while i < 20 do up [ i ] := 0 end ;
begin if - 9 < 9 then for i := - 9 , i + 1 while i < 9 do dn [ i ] := 0 end ;

begin if 1 < 10 then for n := 1 , n + 1 while n < 10 do
begin
count := 0 ;
k := 1 ;
place ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
end
