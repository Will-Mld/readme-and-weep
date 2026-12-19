begin
integer array prog [ 0 : 164 ] , M [ 0 : 63 ] , st [ 0 : 1000 ] , rs [ 0 : 1000 ] ;
integer n , sp , rp , pc , w , op , k , a , b , c , i , t , steps ;
switch sw := o1 , o2 , o3 , o4 , o5 , o6 , o7 , o8 , o9 , o10 , o11 , o12 ,
o13 , o14 , o15 , o16 , o17 , o18 , o19 , o20 , o21 , o22 , o23 ;

procedure put ( v ) ; value v ; integer v ;
begin
prog [ n ] := v ;
n := n + 1
end ;

procedure load ( p , q , r , s , u ) ; value p , q , r , s , u ; integer p , q , r , s , u ;
begin
put ( p ) ; put ( q ) ; put ( r ) ; put ( s ) ; put ( u )
end ;

procedure push ( v ) ; value v ; integer v ;
begin
sp := sp + 1 ;
st [ sp ] := v
end ;

integer procedure pop ;
begin
pop := st [ sp ] ;
sp := sp - 1
end ;

integer procedure mod ( x , m ) ; value x , m ; integer x , m ;
begin
integer r ;
r := x - ( m * ( x % m ) ) ;
if r < 0 then r := r + m ;
mod := r
end ;

procedure print ( v ) ; value v ; integer v ;
begin
outinteger ( 1 , v ) ;
outstring ( 1 , "\n" )
end ;

n := 0 ;
load ( 1007 , 10031 , 1000 , 10030 , 9030 ) ;
load ( 1012 , 15000 , 14024 , 9031 , 1037 ) ;
load ( 4000 , 1011 , 2000 , 1101 , 6000 ) ;
load ( 10031 , 9030 , 9031 , 12000 , 9030 ) ;
load ( 1001 , 2000 , 10030 , 13004 , 1000 ) ;
load ( 10030 , 9030 , 1012 , 15000 , 14045 ) ;
load ( 9030 , 1012 , 2000 , 9030 , 11000 ) ;
load ( 1002 , 4000 , 9030 , 3000 , 12000 ) ;
load ( 9030 , 1001 , 2000 , 10030 , 13026 ) ;
load ( 1000 , 1012 , 1012 , 20000 , 16000 ) ;
load ( 1000 , 1012 , 22000 , 1000 , 1012 ) ;
load ( 1012 , 20000 , 16000 , 1000 , 11000 ) ;
load ( 1011 , 11000 , 17142 , 16000 , 1005 ) ;
load ( 11000 , 1006 , 11000 , 4000 , 1007 ) ;
load ( 11000 , 1003 , 2000 , 17142 , 16000 ) ;
load ( 1014 , 17152 , 16000 , 1009 , 17152 ) ;
load ( 16000 , 1000 , 10040 , 1001 , 10030 ) ;
load ( 9030 , 1010 , 15000 , 14116 , 1001 ) ;
load ( 10041 , 9041 , 9030 , 1001 , 2000 ) ;
load ( 15000 , 14111 , 9040 , 9030 , 9041 ) ;
load ( 4000 , 9041 , 2000 , 1007 , 21000 ) ;
load ( 10040 , 9041 , 1001 , 2000 , 10041 ) ;
load ( 13091 , 9030 , 1001 , 2000 , 10030 ) ;
load ( 13085 , 9040 , 16000 , 9040 , 9030 ) ;
load ( 1003 , 11000 , 23000 , 16000 , 9040 ) ;
load ( 1007 , 5000 , 16000 , 1000 , 9040 ) ;
load ( 3000 , 1009 , 5000 , 16000 , 1003 ) ;
load ( 1000 , 1002 , 3000 , 9040 , 23000 ) ;
load ( 16000 , 19000 , 7000 , 14150 , 7000 ) ;
load ( 10050 , 6000 , 9050 , 8000 , 13142 ) ;
load ( 3000 , 18000 , 7000 , 14162 , 7000 ) ;
load ( 7000 , 1001 , 3000 , 17152 , 8000 ) ;
load ( 21000 , 18000 , 1001 , 2000 , 18000 ) ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
sp := 0 ;
rp := 0 ;
pc := 0 ;
steps := 0 ;

next :
w := prog [ pc ] ;
pc := pc + 1 ;
steps := steps + 1 ;
op := w % 1000 ;
k := w - ( 1000 * op ) ;
goto sw [ op ] ;

o1 : push ( k ) ; goto next ;
o2 : b := pop ; a := pop ; push ( a + b ) ; goto next ;
o3 : b := pop ; a := pop ; push ( a - b ) ; goto next ;
o4 : b := pop ; a := pop ; push ( a * b ) ; goto next ;
o5 : b := pop ; a := pop ; push ( a % b ) ; goto next ;
o6 : b := pop ; a := pop ; push ( mod ( a , b ) ) ; goto next ;
o7 : a := st [ sp ] ; push ( a ) ; goto next ;
o8 : b := pop ; a := pop ; push ( b ) ; push ( a ) ; goto next ;
o9 : push ( M [ k ] ) ; goto next ;
o10 : a := pop ; M [ k ] := a ; goto next ;
o11 : a := pop ; push ( M [ a ] ) ; goto next ;
o12 : b := pop ; a := pop ; M [ a ] := b ; goto next ;
o13 : pc := k ; goto next ;
o14 : a := pop ; if a = 0 then pc := k ; goto next ;
o15 : b := pop ; a := pop ;
if a < b then push ( 1 ) else push ( 0 ) ;
goto next ;
o16 : a := pop ; print ( a ) ; goto next ;
o17 : rp := rp + 1 ; rs [ rp ] := pc ; pc := k ; goto next ;
o18 : pc := rs [ rp ] ; rp := rp - 1 ; goto next ;
o20 : c := pop ; b := pop ; a := pop ;
t := 0 ;
begin if 0 < c then for i := 0 , i + 1 while i < c do t := t + ( M [ a + i ] * M [ b + i ] ) end ;
push ( t ) ;
goto next ;
o21 : c := pop ; b := pop ; a := pop ;
push ( mod ( ( a * b ) + c , 10007 ) ) ;
goto next ;
o22 : b := pop ; a := pop ;
begin if 0 < ( b % 2 ) then for i := 0 , i + 1 while i < ( b % 2 ) do
begin
c := ( ( a + b ) - 1 ) - i ;
t := M [ a + i ] ;
M [ a + i ] := M [ c ] ;
M [ c ] := t
end end ;
goto next ;
o23 : c := pop ; b := pop ; a := pop ;
push ( ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) ) ;
goto next ;

o19 :
print ( steps ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do print ( M [ i ] ) end
end
