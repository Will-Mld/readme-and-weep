begin
integer array P [ 0 : 164 ] , M [ 0 : 63 ] , S [ 0 : 99999 ] , R [ 0 : 99999 ] ;
integer pc , sp , rp , op , k , w , a , b , c , i , n , t , r , steps ;

procedure load ( j , c0 , c1 , c2 , c3 , c4 , c5 , c6 , c7 , c8 , c9 ) ; value j , c0 , c1 , c2 , c3 , c4 , c5 , c6 , c7 , c8 , c9 ;
integer j , c0 , c1 , c2 , c3 , c4 , c5 , c6 , c7 , c8 , c9 ;
begin
P [ j ] := c0 ; P [ j + 1 ] := c1 ; P [ j + 2 ] := c2 ; P [ j + 3 ] := c3 ; P [ j + 4 ] := c4 ;
P [ j + 5 ] := c5 ; P [ j + 6 ] := c6 ; P [ j + 7 ] := c7 ; P [ j + 8 ] := c8 ; P [ j + 9 ] := c9
end ;

procedure push ( v ) ; value v ; integer v ;
begin
S [ sp ] := v ;
sp := sp + 1
end ;

integer procedure pop ;
begin
sp := sp - 1 ;
pop := S [ sp ]
end ;

integer procedure md ( x , m ) ; value x , m ; integer x , m ;
begin
integer q ;
q := x - ( ( x % m ) * m ) ;
if q < 0 then q := q + m ;
md := q
end ;

load ( 0 , 1007 , 10031 , 1000 , 10030 , 9030 , 1012 , 15000 , 14024 , 9031 , 1037 ) ;
load ( 10 , 4000 , 1011 , 2000 , 1101 , 6000 , 10031 , 9030 , 9031 , 12000 , 9030 ) ;
load ( 20 , 1001 , 2000 , 10030 , 13004 , 1000 , 10030 , 9030 , 1012 , 15000 , 14045 ) ;
load ( 30 , 9030 , 1012 , 2000 , 9030 , 11000 , 1002 , 4000 , 9030 , 3000 , 12000 ) ;
load ( 40 , 9030 , 1001 , 2000 , 10030 , 13026 , 1000 , 1012 , 1012 , 20000 , 16000 ) ;
load ( 50 , 1000 , 1012 , 22000 , 1000 , 1012 , 1012 , 20000 , 16000 , 1000 , 11000 ) ;
load ( 60 , 1011 , 11000 , 17142 , 16000 , 1005 , 11000 , 1006 , 11000 , 4000 , 1007 ) ;
load ( 70 , 11000 , 1003 , 2000 , 17142 , 16000 , 1014 , 17152 , 16000 , 1009 , 17152 ) ;
load ( 80 , 16000 , 1000 , 10040 , 1001 , 10030 , 9030 , 1010 , 15000 , 14116 , 1001 ) ;
load ( 90 , 10041 , 9041 , 9030 , 1001 , 2000 , 15000 , 14111 , 9040 , 9030 , 9041 ) ;
load ( 100 , 4000 , 9041 , 2000 , 1007 , 21000 , 10040 , 9041 , 1001 , 2000 , 10041 ) ;
load ( 110 , 13091 , 9030 , 1001 , 2000 , 10030 , 13085 , 9040 , 16000 , 9040 , 9030 ) ;
load ( 120 , 1003 , 11000 , 23000 , 16000 , 9040 , 1007 , 5000 , 16000 , 1000 , 9040 ) ;
load ( 130 , 3000 , 1009 , 5000 , 16000 , 1003 , 1000 , 1002 , 3000 , 9040 , 23000 ) ;
load ( 140 , 16000 , 19000 , 7000 , 14150 , 7000 , 10050 , 6000 , 9050 , 8000 , 13142 ) ;
load ( 150 , 3000 , 18000 , 7000 , 14162 , 7000 , 7000 , 1001 , 3000 , 17152 , 8000 ) ;
P [ 160 ] := 21000 ; P [ 161 ] := 18000 ; P [ 162 ] := 1001 ; P [ 163 ] := 2000 ; P [ 164 ] := 18000 ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
pc := 0 ; sp := 0 ; rp := 0 ; steps := 0 ;

next :
w := P [ pc ] ;
pc := pc + 1 ;
steps := steps + 1 ;
op := w % 1000 ;
k := w - ( 1000 * op ) ;

if op = 1 then
begin push ( k ) end
else if op = 2 then
begin b := pop ; a := pop ; push ( a + b ) end
else if op = 3 then
begin b := pop ; a := pop ; push ( a - b ) end
else if op = 4 then
begin b := pop ; a := pop ; push ( a * b ) end
else if op = 5 then
begin b := pop ; a := pop ; push ( a % b ) end
else if op = 6 then
begin b := pop ; a := pop ; push ( md ( a , b ) ) end
else if op = 7 then
begin a := pop ; push ( a ) ; push ( a ) end
else if op = 8 then
begin b := pop ; a := pop ; push ( b ) ; push ( a ) end
else if op = 9 then
begin push ( M [ k ] ) end
else if op = 10 then
begin M [ k ] := pop end
else if op = 11 then
begin a := pop ; push ( M [ a ] ) end
else if op = 12 then
begin b := pop ; a := pop ; M [ a ] := b end
else if op = 13 then
begin pc := k end
else if op = 14 then
begin a := pop ; if a = 0 then pc := k end
else if op = 15 then
begin b := pop ; a := pop ; push ( if a < b then 1 else 0 ) end
else if op = 16 then
begin a := pop ; outinteger ( 1 , a ) ; outstring ( 1 , "\n" ) end
else if op = 17 then
begin R [ rp ] := pc ; rp := rp + 1 ; pc := k end
else if op = 18 then
begin rp := rp - 1 ; pc := R [ rp ] end
else if op = 19 then
begin goto done end
else if op = 20 then
begin
n := pop ; b := pop ; a := pop ;
t := 0 ;
begin if 0 < n then for i := 0 , i + 1 while i < n do t := t + ( M [ a + i ] * M [ b + i ] ) end ;
push ( t )
end
else if op = 21 then
begin
c := pop ; b := pop ; a := pop ;
t := ( md ( a , 10007 ) * md ( b , 10007 ) ) + md ( c , 10007 ) ;
push ( md ( t , 10007 ) )
end
else if op = 22 then
begin
n := pop ; a := pop ;
begin if 0 < ( n % 2 ) then for i := 0 , i + 1 while i < ( n % 2 ) do
begin
r := ( ( a + n ) - 1 ) - i ;
t := M [ a + i ] ;
M [ a + i ] := M [ r ] ;
M [ r ] := t
end end
end
else if op = 23 then
begin
c := pop ; b := pop ; a := pop ;
push ( ( 3 * a ) + ( ( 2 * b ) - ( 5 * c ) ) )
end ;
goto next ;

done :
outinteger ( 1 , steps ) ; outstring ( 1 , "\n" ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do
begin
outinteger ( 1 , M [ i ] ) ;
outstring ( 1 , "\n" )
end end
end
