begin
integer pc , w , op , k , sp , rp , a , b , c , i , n , t , steps ;
integer array p [ 0 : 169 ] , M [ 0 : 63 ] , st [ 0 : 2000 ] , rs [ 0 : 2000 ] ;

procedure ld ( q1 , q2 , q3 , q4 , q5 ) ; value q1 , q2 , q3 , q4 , q5 ;
integer q1 , q2 , q3 , q4 , q5 ;
begin
p [ n ] := q1 ;
p [ n + 1 ] := q2 ;
p [ n + 2 ] := q3 ;
p [ n + 3 ] := q4 ;
p [ n + 4 ] := q5 ;
n := n + 5
end ;

procedure push ( v ) ; value v ;
integer v ;
begin
sp := sp + 1 ;
st [ sp ] := v
end ;

integer procedure pop ;
begin
pop := st [ sp ] ;
sp := sp - 1
end ;

integer procedure md ( x , y ) ; value x , y ;
integer x , y ;
begin
integer r ;
r := x - ( y * ( x % y ) ) ;
if r < 0 then r := r + y ;
md := r
end ;

procedure out ( x ) ; value x ;
integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

n := 0 ;
ld ( 1007 , 10031 , 1000 , 10030 , 9030 ) ;
ld ( 1012 , 15000 , 14024 , 9031 , 1037 ) ;
ld ( 4000 , 1011 , 2000 , 1101 , 6000 ) ;
ld ( 10031 , 9030 , 9031 , 12000 , 9030 ) ;
ld ( 1001 , 2000 , 10030 , 13004 , 1000 ) ;
ld ( 10030 , 9030 , 1012 , 15000 , 14045 ) ;
ld ( 9030 , 1012 , 2000 , 9030 , 11000 ) ;
ld ( 1002 , 4000 , 9030 , 3000 , 12000 ) ;
ld ( 9030 , 1001 , 2000 , 10030 , 13026 ) ;
ld ( 1000 , 1012 , 1012 , 20000 , 16000 ) ;
ld ( 1000 , 1012 , 22000 , 1000 , 1012 ) ;
ld ( 1012 , 20000 , 16000 , 1000 , 11000 ) ;
ld ( 1011 , 11000 , 17142 , 16000 , 1005 ) ;
ld ( 11000 , 1006 , 11000 , 4000 , 1007 ) ;
ld ( 11000 , 1003 , 2000 , 17142 , 16000 ) ;
ld ( 1014 , 17152 , 16000 , 1009 , 17152 ) ;
ld ( 16000 , 1000 , 10040 , 1001 , 10030 ) ;
ld ( 9030 , 1010 , 15000 , 14116 , 1001 ) ;
ld ( 10041 , 9041 , 9030 , 1001 , 2000 ) ;
ld ( 15000 , 14111 , 9040 , 9030 , 9041 ) ;
ld ( 4000 , 9041 , 2000 , 1007 , 21000 ) ;
ld ( 10040 , 9041 , 1001 , 2000 , 10041 ) ;
ld ( 13091 , 9030 , 1001 , 2000 , 10030 ) ;
ld ( 13085 , 9040 , 16000 , 9040 , 9030 ) ;
ld ( 1003 , 11000 , 23000 , 16000 , 9040 ) ;
ld ( 1007 , 5000 , 16000 , 1000 , 9040 ) ;
ld ( 3000 , 1009 , 5000 , 16000 , 1003 ) ;
ld ( 1000 , 1002 , 3000 , 9040 , 23000 ) ;
ld ( 16000 , 19000 , 7000 , 14150 , 7000 ) ;
ld ( 10050 , 6000 , 9050 , 8000 , 13142 ) ;
ld ( 3000 , 18000 , 7000 , 14162 , 7000 ) ;
ld ( 7000 , 1001 , 3000 , 17152 , 8000 ) ;
ld ( 21000 , 18000 , 1001 , 2000 , 18000 ) ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
pc := 0 ;
sp := 0 ;
rp := 0 ;
steps := 0 ;

next :
w := p [ pc ] ;
pc := pc + 1 ;
steps := steps + 1 ;
op := w % 1000 ;
k := w - ( 1000 * op ) ;

if op = 1 then push ( k )
else if op = 2 then begin b := pop ; a := pop ; push ( a + b ) end
else if op = 3 then begin b := pop ; a := pop ; push ( a - b ) end
else if op = 4 then begin b := pop ; a := pop ; push ( a * b ) end
else if op = 5 then begin b := pop ; a := pop ; push ( a % b ) end
else if op = 6 then begin b := pop ; a := pop ; push ( md ( a , b ) ) end
else if op = 7 then begin a := st [ sp ] ; push ( a ) end
else if op = 8 then begin b := pop ; a := pop ; push ( b ) ; push ( a ) end
else if op = 9 then push ( M [ k ] )
else if op = 10 then begin a := pop ; M [ k ] := a end
else if op = 11 then begin a := pop ; push ( M [ a ] ) end
else if op = 12 then begin b := pop ; a := pop ; M [ a ] := b end
else if op = 13 then pc := k
else if op = 14 then begin a := pop ; if a = 0 then pc := k end
else if op = 15 then
begin
b := pop ; a := pop ;
if a < b then push ( 1 ) else push ( 0 )
end
else if op = 16 then begin a := pop ; out ( a ) end
else if op = 17 then begin rp := rp + 1 ; rs [ rp ] := pc ; pc := k end
else if op = 18 then begin pc := rs [ rp ] ; rp := rp - 1 end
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
push ( md ( ( a * b ) + c , 10007 ) )
end
else if op = 22 then
begin
n := pop ; a := pop ;
begin if 0 < ( n % 2 ) then for i := 0 , i + 1 while i < ( n % 2 ) do
begin
t := M [ a + i ] ;
M [ a + i ] := M [ ( a + n ) - ( 1 + i ) ] ;
M [ ( a + n ) - ( 1 + i ) ] := t
end end
end
else if op = 23 then
begin
c := pop ; b := pop ; a := pop ;
push ( ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) )
end ;

if op != 19 then goto next ;

out ( steps ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do out ( M [ i ] ) end
end
