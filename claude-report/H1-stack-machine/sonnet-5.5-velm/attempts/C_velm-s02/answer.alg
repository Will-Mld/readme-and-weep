begin
integer pc , sp , rp , w , op , k , a , b , c , i , n , t , r , s , steps , cnt , running ;
integer array p [ 0 : 164 ] , M [ 0 : 63 ] , st [ 0 : 4999 ] , rs [ 0 : 4999 ] ;

procedure d ( v ) ; value v ; integer v ;
begin
p [ cnt ] := v ;
cnt := cnt + 1
end ;

procedure push ( v ) ; value v ; integer v ;
begin
st [ sp ] := v ;
sp := sp + 1
end ;

procedure pop ( v ) ; integer v ;
begin
sp := sp - 1 ;
v := st [ sp ]
end ;

procedure out ( v ) ; value v ; integer v ;
begin
outinteger ( 1 , v ) ;
outstring ( 1 , "\n" )
end ;

cnt := 0 ;
d ( 1007 ) ; d ( 10031 ) ; d ( 1000 ) ; d ( 10030 ) ; d ( 9030 ) ; d ( 1012 ) ; d ( 15000 ) ; d ( 14024 ) ; d ( 9031 ) ; d ( 1037 ) ;
d ( 4000 ) ; d ( 1011 ) ; d ( 2000 ) ; d ( 1101 ) ; d ( 6000 ) ; d ( 10031 ) ; d ( 9030 ) ; d ( 9031 ) ; d ( 12000 ) ; d ( 9030 ) ;
d ( 1001 ) ; d ( 2000 ) ; d ( 10030 ) ; d ( 13004 ) ; d ( 1000 ) ; d ( 10030 ) ; d ( 9030 ) ; d ( 1012 ) ; d ( 15000 ) ; d ( 14045 ) ;
d ( 9030 ) ; d ( 1012 ) ; d ( 2000 ) ; d ( 9030 ) ; d ( 11000 ) ; d ( 1002 ) ; d ( 4000 ) ; d ( 9030 ) ; d ( 3000 ) ; d ( 12000 ) ;
d ( 9030 ) ; d ( 1001 ) ; d ( 2000 ) ; d ( 10030 ) ; d ( 13026 ) ; d ( 1000 ) ; d ( 1012 ) ; d ( 1012 ) ; d ( 20000 ) ; d ( 16000 ) ;
d ( 1000 ) ; d ( 1012 ) ; d ( 22000 ) ; d ( 1000 ) ; d ( 1012 ) ; d ( 1012 ) ; d ( 20000 ) ; d ( 16000 ) ; d ( 1000 ) ; d ( 11000 ) ;
d ( 1011 ) ; d ( 11000 ) ; d ( 17142 ) ; d ( 16000 ) ; d ( 1005 ) ; d ( 11000 ) ; d ( 1006 ) ; d ( 11000 ) ; d ( 4000 ) ; d ( 1007 ) ;
d ( 11000 ) ; d ( 1003 ) ; d ( 2000 ) ; d ( 17142 ) ; d ( 16000 ) ; d ( 1014 ) ; d ( 17152 ) ; d ( 16000 ) ; d ( 1009 ) ; d ( 17152 ) ;
d ( 16000 ) ; d ( 1000 ) ; d ( 10040 ) ; d ( 1001 ) ; d ( 10030 ) ; d ( 9030 ) ; d ( 1010 ) ; d ( 15000 ) ; d ( 14116 ) ; d ( 1001 ) ;
d ( 10041 ) ; d ( 9041 ) ; d ( 9030 ) ; d ( 1001 ) ; d ( 2000 ) ; d ( 15000 ) ; d ( 14111 ) ; d ( 9040 ) ; d ( 9030 ) ; d ( 9041 ) ;
d ( 4000 ) ; d ( 9041 ) ; d ( 2000 ) ; d ( 1007 ) ; d ( 21000 ) ; d ( 10040 ) ; d ( 9041 ) ; d ( 1001 ) ; d ( 2000 ) ; d ( 10041 ) ;
d ( 13091 ) ; d ( 9030 ) ; d ( 1001 ) ; d ( 2000 ) ; d ( 10030 ) ; d ( 13085 ) ; d ( 9040 ) ; d ( 16000 ) ; d ( 9040 ) ; d ( 9030 ) ;
d ( 1003 ) ; d ( 11000 ) ; d ( 23000 ) ; d ( 16000 ) ; d ( 9040 ) ; d ( 1007 ) ; d ( 5000 ) ; d ( 16000 ) ; d ( 1000 ) ; d ( 9040 ) ;
d ( 3000 ) ; d ( 1009 ) ; d ( 5000 ) ; d ( 16000 ) ; d ( 1003 ) ; d ( 1000 ) ; d ( 1002 ) ; d ( 3000 ) ; d ( 9040 ) ; d ( 23000 ) ;
d ( 16000 ) ; d ( 19000 ) ; d ( 7000 ) ; d ( 14150 ) ; d ( 7000 ) ; d ( 10050 ) ; d ( 6000 ) ; d ( 9050 ) ; d ( 8000 ) ; d ( 13142 ) ;
d ( 3000 ) ; d ( 18000 ) ; d ( 7000 ) ; d ( 14162 ) ; d ( 7000 ) ; d ( 7000 ) ; d ( 1001 ) ; d ( 3000 ) ; d ( 17152 ) ; d ( 8000 ) ;
d ( 21000 ) ; d ( 18000 ) ; d ( 1001 ) ; d ( 2000 ) ; d ( 18000 ) ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
pc := 0 ;
sp := 0 ;
rp := 0 ;
steps := 0 ;
running := 1 ;

next :
w := p [ pc ] ;
pc := pc + 1 ;
steps := steps + 1 ;
op := w % 1000 ;
k := w - ( 1000 * op ) ;

if op = 1 then push ( k )
else if op = 2 then
begin pop ( b ) ; pop ( a ) ; push ( a + b ) end
else if op = 3 then
begin pop ( b ) ; pop ( a ) ; push ( a - b ) end
else if op = 4 then
begin pop ( b ) ; pop ( a ) ; push ( a * b ) end
else if op = 5 then
begin pop ( b ) ; pop ( a ) ; t := a % b ; push ( t ) end
else if op = 6 then
begin
pop ( b ) ; pop ( a ) ;
t := a % b ;
r := a - ( b * t ) ;
if r < 0 then r := r + b ;
push ( r )
end
else if op = 7 then
begin pop ( a ) ; push ( a ) ; push ( a ) end
else if op = 8 then
begin pop ( b ) ; pop ( a ) ; push ( b ) ; push ( a ) end
else if op = 9 then push ( M [ k ] )
else if op = 10 then
begin pop ( a ) ; M [ k ] := a end
else if op = 11 then
begin pop ( a ) ; push ( M [ a ] ) end
else if op = 12 then
begin pop ( b ) ; pop ( a ) ; M [ a ] := b end
else if op = 13 then pc := k
else if op = 14 then
begin pop ( a ) ; if a = 0 then pc := k end
else if op = 15 then
begin
pop ( b ) ; pop ( a ) ;
if a < b then push ( 1 ) else push ( 0 )
end
else if op = 16 then
begin pop ( a ) ; out ( a ) end
else if op = 17 then
begin
rs [ rp ] := pc ;
rp := rp + 1 ;
pc := k
end
else if op = 18 then
begin
rp := rp - 1 ;
pc := rs [ rp ]
end
else if op = 19 then running := 0
else if op = 20 then
begin
pop ( n ) ; pop ( b ) ; pop ( a ) ;
s := 0 ;
begin if 0 < n then for i := 0 , i + 1 while i < n do s := s + ( M [ a + i ] * M [ b + i ] ) end ;
push ( s )
end
else if op = 21 then
begin
pop ( c ) ; pop ( b ) ; pop ( a ) ;
s := ( a * b ) + c ;
t := s % 10007 ;
r := s - ( 10007 * t ) ;
if r < 0 then r := r + 10007 ;
push ( r )
end
else if op = 22 then
begin
pop ( n ) ; pop ( a ) ;
begin if 0 < ( n % 2 ) then for i := 0 , i + 1 while i < ( n % 2 ) do
begin
t := M [ a + i ] ;
M [ a + i ] := M [ ( a + n ) - ( i + 1 ) ] ;
M [ ( a + n ) - ( i + 1 ) ] := t
end end
end
else if op = 23 then
begin
pop ( c ) ; pop ( b ) ; pop ( a ) ;
s := ( 3 * a ) + ( ( 2 * b ) - ( 5 * c ) ) ;
push ( s )
end ;

if running = 1 then goto next ;

out ( steps ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do out ( M [ i ] ) end
end
