begin
integer pc , sp , rp , w , op , k , a , b , c , n , s , i , steps , pn ;
integer array p [ 0 : 164 ] , M [ 0 : 63 ] , st [ 0 : 2000 ] , rs [ 0 : 2000 ] ;
switch sw := L1 , L2 , L3 , L4 , L5 , L6 , L7 , L8 , L9 , L10 , L11 , L12 ,
L13 , L14 , L15 , L16 , L17 , L18 , L19 , L20 , L21 , L22 , L23 ;

procedure five ( v1 , v2 , v3 , v4 , v5 ) ; value v1 , v2 , v3 , v4 , v5 ; integer v1 , v2 , v3 , v4 , v5 ;
begin
p [ pn ] := v1 ;
p [ pn + 1 ] := v2 ;
p [ pn + 2 ] := v3 ;
p [ pn + 3 ] := v4 ;
p [ pn + 4 ] := v5 ;
pn := pn + 5
end ;

integer procedure md ( x , m ) ; value x , m ; integer x , m ;
begin
integer r ;
r := x - ( ( x % m ) * m ) ;
if r < 0 then r := r + m ;
md := r
end ;

procedure push ( x ) ; value x ; integer x ;
begin
sp := sp + 1 ;
st [ sp ] := x
end ;

procedure poptwo ;
begin
b := st [ sp ] ;
a := st [ sp - 1 ] ;
sp := sp - 2
end ;

procedure line ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

pn := 0 ;
five ( 1007 , 10031 , 1000 , 10030 , 9030 ) ;
five ( 1012 , 15000 , 14024 , 9031 , 1037 ) ;
five ( 4000 , 1011 , 2000 , 1101 , 6000 ) ;
five ( 10031 , 9030 , 9031 , 12000 , 9030 ) ;
five ( 1001 , 2000 , 10030 , 13004 , 1000 ) ;
five ( 10030 , 9030 , 1012 , 15000 , 14045 ) ;
five ( 9030 , 1012 , 2000 , 9030 , 11000 ) ;
five ( 1002 , 4000 , 9030 , 3000 , 12000 ) ;
five ( 9030 , 1001 , 2000 , 10030 , 13026 ) ;
five ( 1000 , 1012 , 1012 , 20000 , 16000 ) ;
five ( 1000 , 1012 , 22000 , 1000 , 1012 ) ;
five ( 1012 , 20000 , 16000 , 1000 , 11000 ) ;
five ( 1011 , 11000 , 17142 , 16000 , 1005 ) ;
five ( 11000 , 1006 , 11000 , 4000 , 1007 ) ;
five ( 11000 , 1003 , 2000 , 17142 , 16000 ) ;
five ( 1014 , 17152 , 16000 , 1009 , 17152 ) ;
five ( 16000 , 1000 , 10040 , 1001 , 10030 ) ;
five ( 9030 , 1010 , 15000 , 14116 , 1001 ) ;
five ( 10041 , 9041 , 9030 , 1001 , 2000 ) ;
five ( 15000 , 14111 , 9040 , 9030 , 9041 ) ;
five ( 4000 , 9041 , 2000 , 1007 , 21000 ) ;
five ( 10040 , 9041 , 1001 , 2000 , 10041 ) ;
five ( 13091 , 9030 , 1001 , 2000 , 10030 ) ;
five ( 13085 , 9040 , 16000 , 9040 , 9030 ) ;
five ( 1003 , 11000 , 23000 , 16000 , 9040 ) ;
five ( 1007 , 5000 , 16000 , 1000 , 9040 ) ;
five ( 3000 , 1009 , 5000 , 16000 , 1003 ) ;
five ( 1000 , 1002 , 3000 , 9040 , 23000 ) ;
five ( 16000 , 19000 , 7000 , 14150 , 7000 ) ;
five ( 10050 , 6000 , 9050 , 8000 , 13142 ) ;
five ( 3000 , 18000 , 7000 , 14162 , 7000 ) ;
five ( 7000 , 1001 , 3000 , 17152 , 8000 ) ;
five ( 21000 , 18000 , 1001 , 2000 , 18000 ) ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
begin if 0 < 2001 then for i := 0 , i + 1 while i < 2001 do begin st [ i ] := 0 ; rs [ i ] := 0 end end ;
pc := 0 ; sp := 0 ; rp := 0 ; steps := 0 ;

next :
w := p [ pc ] ;
pc := pc + 1 ;
steps := steps + 1 ;
op := w % 1000 ;
k := w - ( 1000 * op ) ;
goto sw [ op ] ;

L1 : push ( k ) ; goto next ;
L2 : poptwo ; push ( a + b ) ; goto next ;
L3 : poptwo ; push ( a - b ) ; goto next ;
L4 : poptwo ; push ( a * b ) ; goto next ;
L5 : poptwo ; push ( a % b ) ; goto next ;
L6 : poptwo ; push ( md ( a , b ) ) ; goto next ;
L7 : a := st [ sp ] ; push ( a ) ; goto next ;
L8 : poptwo ; push ( b ) ; push ( a ) ; goto next ;
L9 : push ( M [ k ] ) ; goto next ;
L10 : M [ k ] := st [ sp ] ; sp := sp - 1 ; goto next ;
L11 : a := st [ sp ] ; st [ sp ] := M [ a ] ; goto next ;
L12 : poptwo ; M [ a ] := b ; goto next ;
L13 : pc := k ; goto next ;
L14 : a := st [ sp ] ; sp := sp - 1 ;
if a = 0 then pc := k ;
goto next ;
L15 : poptwo ;
if a < b then push ( 1 ) else push ( 0 ) ;
goto next ;
L16 : a := st [ sp ] ; sp := sp - 1 ; line ( a ) ; goto next ;
L17 : rp := rp + 1 ; rs [ rp ] := pc ; pc := k ; goto next ;
L18 : pc := rs [ rp ] ; rp := rp - 1 ; goto next ;
L20 : n := st [ sp ] ; sp := sp - 1 ; poptwo ;
s := 0 ;
begin if 0 < n then for i := 0 , i + 1 while i < n do s := s + ( M [ a + i ] * M [ b + i ] ) end ;
push ( s ) ; goto next ;
L21 : c := st [ sp ] ; sp := sp - 1 ; poptwo ;
a := md ( a , 10007 ) ;
b := md ( b , 10007 ) ;
c := md ( c , 10007 ) ;
s := ( a * b ) + c ;
push ( md ( s , 10007 ) ) ; goto next ;
L22 : n := st [ sp ] ; a := st [ sp - 1 ] ; sp := sp - 2 ;
b := ( a + n ) - 1 ;
begin if 0 < ( n % 2 ) then for i := 0 , i + 1 while i < ( n % 2 ) do
begin
s := M [ a + i ] ;
M [ a + i ] := M [ b - i ] ;
M [ b - i ] := s
end end ;
goto next ;
L23 : c := st [ sp ] ; sp := sp - 1 ; poptwo ;
s := ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) ;
push ( s ) ; goto next ;

L19 :
line ( steps ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do line ( M [ i ] ) end
end
