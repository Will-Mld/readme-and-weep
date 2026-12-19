begin
integer pc , sp , rp , w , op , k , a , b , c , i , j , n , t , steps , pos ;
Boolean run ;
integer array P [ 0 : 164 ] , M [ 0 : 63 ] , S [ 0 : 1999 ] , R [ 0 : 1999 ] ;

procedure put ( x1 , x2 , x3 , x4 , x5 ) ; value x1 , x2 , x3 , x4 , x5 ;
integer x1 , x2 , x3 , x4 , x5 ;
begin
P [ pos ] := x1 ;
P [ pos + 1 ] := x2 ;
P [ pos + 2 ] := x3 ;
P [ pos + 3 ] := x4 ;
P [ pos + 4 ] := x5 ;
pos := pos + 5
end ;

procedure push ( x ) ; value x ;
integer x ;
begin
S [ sp ] := x ;
sp := sp + 1
end ;

integer procedure pop ;
begin
sp := sp - 1 ;
pop := S [ sp ]
end ;

integer procedure modu ( x , y ) ; value x , y ;
integer x , y ;
begin
integer q , r ;
q := x % y ;
r := x - ( y * q ) ;
if r < 0 then r := r + y ;
modu := r
end ;

procedure line ( x ) ; value x ;
integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

pos := 0 ;
put ( 1007 , 10031 , 1000 , 10030 , 9030 ) ;
put ( 1012 , 15000 , 14024 , 9031 , 1037 ) ;
put ( 4000 , 1011 , 2000 , 1101 , 6000 ) ;
put ( 10031 , 9030 , 9031 , 12000 , 9030 ) ;
put ( 1001 , 2000 , 10030 , 13004 , 1000 ) ;
put ( 10030 , 9030 , 1012 , 15000 , 14045 ) ;
put ( 9030 , 1012 , 2000 , 9030 , 11000 ) ;
put ( 1002 , 4000 , 9030 , 3000 , 12000 ) ;
put ( 9030 , 1001 , 2000 , 10030 , 13026 ) ;
put ( 1000 , 1012 , 1012 , 20000 , 16000 ) ;
put ( 1000 , 1012 , 22000 , 1000 , 1012 ) ;
put ( 1012 , 20000 , 16000 , 1000 , 11000 ) ;
put ( 1011 , 11000 , 17142 , 16000 , 1005 ) ;
put ( 11000 , 1006 , 11000 , 4000 , 1007 ) ;
put ( 11000 , 1003 , 2000 , 17142 , 16000 ) ;
put ( 1014 , 17152 , 16000 , 1009 , 17152 ) ;
put ( 16000 , 1000 , 10040 , 1001 , 10030 ) ;
put ( 9030 , 1010 , 15000 , 14116 , 1001 ) ;
put ( 10041 , 9041 , 9030 , 1001 , 2000 ) ;
put ( 15000 , 14111 , 9040 , 9030 , 9041 ) ;
put ( 4000 , 9041 , 2000 , 1007 , 21000 ) ;
put ( 10040 , 9041 , 1001 , 2000 , 10041 ) ;
put ( 13091 , 9030 , 1001 , 2000 , 10030 ) ;
put ( 13085 , 9040 , 16000 , 9040 , 9030 ) ;
put ( 1003 , 11000 , 23000 , 16000 , 9040 ) ;
put ( 1007 , 5000 , 16000 , 1000 , 9040 ) ;
put ( 3000 , 1009 , 5000 , 16000 , 1003 ) ;
put ( 1000 , 1002 , 3000 , 9040 , 23000 ) ;
put ( 16000 , 19000 , 7000 , 14150 , 7000 ) ;
put ( 10050 , 6000 , 9050 , 8000 , 13142 ) ;
put ( 3000 , 18000 , 7000 , 14162 , 7000 ) ;
put ( 7000 , 1001 , 3000 , 17152 , 8000 ) ;
put ( 21000 , 18000 , 1001 , 2000 , 18000 ) ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
pc := 0 ;
sp := 0 ;
rp := 0 ;
steps := 0 ;
run := true ;

next :
w := P [ pc ] ;
pc := pc + 1 ;
steps := steps + 1 ;
op := w % 1000 ;
k := w - ( 1000 * op ) ;

if op = 1 then push ( k )
else if op = 2 then begin b := pop ; a := pop ; push ( a + b ) end
else if op = 3 then begin b := pop ; a := pop ; push ( a - b ) end
else if op = 4 then begin b := pop ; a := pop ; push ( a * b ) end
else if op = 5 then begin b := pop ; a := pop ; t := a % b ; push ( t ) end
else if op = 6 then begin b := pop ; a := pop ; t := modu ( a , b ) ; push ( t ) end
else if op = 7 then begin a := pop ; push ( a ) ; push ( a ) end
else if op = 8 then begin b := pop ; a := pop ; push ( b ) ; push ( a ) end
else if op = 9 then begin t := M [ k ] ; push ( t ) end
else if op = 10 then begin a := pop ; M [ k ] := a end
else if op = 11 then begin a := pop ; t := M [ a ] ; push ( t ) end
else if op = 12 then begin b := pop ; a := pop ; M [ a ] := b end
else if op = 13 then pc := k
else if op = 14 then begin a := pop ; if a = 0 then pc := k end
else if op = 15 then
begin
b := pop ; a := pop ;
if a < b then t := 1 else t := 0 ;
push ( t )
end
else if op = 16 then begin a := pop ; line ( a ) end
else if op = 17 then begin R [ rp ] := pc ; rp := rp + 1 ; pc := k end
else if op = 18 then begin rp := rp - 1 ; pc := R [ rp ] end
else if op = 19 then run := false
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
a := modu ( a , 10007 ) ;
b := modu ( b , 10007 ) ;
c := modu ( c , 10007 ) ;
t := ( a * b ) + c ;
t := modu ( t , 10007 ) ;
push ( t )
end
else if op = 22 then
begin
n := pop ; a := pop ;
begin if 0 < ( n % 2 ) then for i := 0 , i + 1 while i < ( n % 2 ) do
begin
j := a + ( n - ( 1 + i ) ) ;
t := M [ a + i ] ;
M [ a + i ] := M [ j ] ;
M [ j ] := t
end end
end
else if op = 23 then
begin
c := pop ; b := pop ; a := pop ;
t := ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) ;
push ( t )
end ;

if run then goto next ;

line ( steps ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do line ( M [ i ] ) end
end
