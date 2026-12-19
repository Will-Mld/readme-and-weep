begin
integer array p [ 0 : 199 ] , M [ 0 : 99 ] , s [ 0 : 999 ] , r [ 0 : 999 ] ;
integer n , pc , sp , rp , op , k , w , a , b , c , i , j , t , steps ;
Boolean run ;

procedure q ( x ) ; integer x ;
begin p [ n ] := x ; n := n + 1 end ;

procedure push ( x ) ; integer x ;
begin sp := sp + 1 ; s [ sp ] := x end ;

integer procedure pop ;
begin pop := s [ sp ] ; sp := sp - 1 end ;

integer procedure md ( x , m ) ; integer x , m ;
begin integer z ;
z := x - ( ( x % m ) * m ) ;
if z < 0 then z := z + m ;
md := z
end ;

procedure out ( x ) ; integer x ;
begin outinteger ( 1 , x ) ; outstring ( 1 , "\n" ) end ;

n := 0 ;
q ( 1007 ) ; q ( 10031 ) ; q ( 1000 ) ; q ( 10030 ) ; q ( 9030 ) ; q ( 1012 ) ; q ( 15000 ) ; q ( 14024 ) ; q ( 9031 ) ; q ( 1037 ) ;
q ( 4000 ) ; q ( 1011 ) ; q ( 2000 ) ; q ( 1101 ) ; q ( 6000 ) ; q ( 10031 ) ; q ( 9030 ) ; q ( 9031 ) ; q ( 12000 ) ; q ( 9030 ) ;
q ( 1001 ) ; q ( 2000 ) ; q ( 10030 ) ; q ( 13004 ) ; q ( 1000 ) ; q ( 10030 ) ; q ( 9030 ) ; q ( 1012 ) ; q ( 15000 ) ; q ( 14045 ) ;
q ( 9030 ) ; q ( 1012 ) ; q ( 2000 ) ; q ( 9030 ) ; q ( 11000 ) ; q ( 1002 ) ; q ( 4000 ) ; q ( 9030 ) ; q ( 3000 ) ; q ( 12000 ) ;
q ( 9030 ) ; q ( 1001 ) ; q ( 2000 ) ; q ( 10030 ) ; q ( 13026 ) ; q ( 1000 ) ; q ( 1012 ) ; q ( 1012 ) ; q ( 20000 ) ; q ( 16000 ) ;
q ( 1000 ) ; q ( 1012 ) ; q ( 22000 ) ; q ( 1000 ) ; q ( 1012 ) ; q ( 1012 ) ; q ( 20000 ) ; q ( 16000 ) ; q ( 1000 ) ; q ( 11000 ) ;
q ( 1011 ) ; q ( 11000 ) ; q ( 17142 ) ; q ( 16000 ) ; q ( 1005 ) ; q ( 11000 ) ; q ( 1006 ) ; q ( 11000 ) ; q ( 4000 ) ; q ( 1007 ) ;
q ( 11000 ) ; q ( 1003 ) ; q ( 2000 ) ; q ( 17142 ) ; q ( 16000 ) ; q ( 1014 ) ; q ( 17152 ) ; q ( 16000 ) ; q ( 1009 ) ; q ( 17152 ) ;
q ( 16000 ) ; q ( 1000 ) ; q ( 10040 ) ; q ( 1001 ) ; q ( 10030 ) ; q ( 9030 ) ; q ( 1010 ) ; q ( 15000 ) ; q ( 14116 ) ; q ( 1001 ) ;
q ( 10041 ) ; q ( 9041 ) ; q ( 9030 ) ; q ( 1001 ) ; q ( 2000 ) ; q ( 15000 ) ; q ( 14111 ) ; q ( 9040 ) ; q ( 9030 ) ; q ( 9041 ) ;
q ( 4000 ) ; q ( 9041 ) ; q ( 2000 ) ; q ( 1007 ) ; q ( 21000 ) ; q ( 10040 ) ; q ( 9041 ) ; q ( 1001 ) ; q ( 2000 ) ; q ( 10041 ) ;
q ( 13091 ) ; q ( 9030 ) ; q ( 1001 ) ; q ( 2000 ) ; q ( 10030 ) ; q ( 13085 ) ; q ( 9040 ) ; q ( 16000 ) ; q ( 9040 ) ; q ( 9030 ) ;
q ( 1003 ) ; q ( 11000 ) ; q ( 23000 ) ; q ( 16000 ) ; q ( 9040 ) ; q ( 1007 ) ; q ( 5000 ) ; q ( 16000 ) ; q ( 1000 ) ; q ( 9040 ) ;
q ( 3000 ) ; q ( 1009 ) ; q ( 5000 ) ; q ( 16000 ) ; q ( 1003 ) ; q ( 1000 ) ; q ( 1002 ) ; q ( 3000 ) ; q ( 9040 ) ; q ( 23000 ) ;
q ( 16000 ) ; q ( 19000 ) ; q ( 7000 ) ; q ( 14150 ) ; q ( 7000 ) ; q ( 10050 ) ; q ( 6000 ) ; q ( 9050 ) ; q ( 8000 ) ; q ( 13142 ) ;
q ( 3000 ) ; q ( 18000 ) ; q ( 7000 ) ; q ( 14162 ) ; q ( 7000 ) ; q ( 7000 ) ; q ( 1001 ) ; q ( 3000 ) ; q ( 17152 ) ; q ( 8000 ) ;
q ( 21000 ) ; q ( 18000 ) ; q ( 1001 ) ; q ( 2000 ) ; q ( 18000 ) ;
if n != 165 then fault ( "count" , n ) ;

i := 0 ;
for j := 0 while i < 64 do begin M [ i ] := 0 ; i := i + 1 end ;
pc := 0 ; sp := 0 ; rp := 0 ; steps := 0 ; run := true ;

for j := 0 while run do
begin
w := p [ pc ] ; pc := pc + 1 ; steps := steps + 1 ;
op := w % 1000 ;
k := w - ( 1000 * op ) ;
if op = 1 then push ( k )
else if op = 2 then begin b := pop ; a := pop ; push ( a + b ) end
else if op = 3 then begin b := pop ; a := pop ; push ( a - b ) end
else if op = 4 then begin b := pop ; a := pop ; push ( a * b ) end
else if op = 5 then begin b := pop ; a := pop ; push ( a % b ) end
else if op = 6 then begin b := pop ; a := pop ; push ( md ( a , b ) ) end
else if op = 7 then begin a := s [ sp ] ; push ( a ) end
else if op = 8 then begin b := pop ; a := pop ; push ( b ) ; push ( a ) end
else if op = 9 then push ( M [ k ] )
else if op = 10 then begin a := pop ; M [ k ] := a end
else if op = 11 then begin a := pop ; push ( M [ a ] ) end
else if op = 12 then begin b := pop ; a := pop ; M [ a ] := b end
else if op = 13 then pc := k
else if op = 14 then begin a := pop ; if a = 0 then pc := k end
else if op = 15 then begin b := pop ; a := pop ; if a < b then push ( 1 ) else push ( 0 ) end
else if op = 16 then begin a := pop ; out ( a ) end
else if op = 17 then begin rp := rp + 1 ; r [ rp ] := pc ; pc := k end
else if op = 18 then begin pc := r [ rp ] ; rp := rp - 1 end
else if op = 19 then run := false
else if op = 20 then
begin
c := pop ; b := pop ; a := pop ; t := 0 ; i := 0 ;
for j := 0 while i < c do
begin t := t + ( M [ a + i ] * M [ b + i ] ) ; i := i + 1 end ;
push ( t )
end
else if op = 21 then
begin
c := pop ; b := pop ; a := pop ;
t := md ( a , 10007 ) * md ( b , 10007 ) ;
push ( md ( t + md ( c , 10007 ) , 10007 ) )
end
else if op = 22 then
begin
c := pop ; a := pop ; b := ( a + c ) - 1 ;
for j := 0 while a < b do
begin t := M [ a ] ; M [ a ] := M [ b ] ; M [ b ] := t ; a := a + 1 ; b := b - 1 end
end
else if op = 23 then
begin
c := pop ; b := pop ; a := pop ;
push ( ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) )
end
else fault ( "op" , op )
end ;
out ( steps ) ;
i := 0 ;
for j := 0 while i < 16 do begin out ( M [ i ] ) ; i := i + 1 end
end
