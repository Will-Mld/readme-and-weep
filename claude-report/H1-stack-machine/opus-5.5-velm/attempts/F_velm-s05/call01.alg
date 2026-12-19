begin
integer array P [ 0 : 164 ] , M [ 0 : 63 ] , S [ 0 : 1999 ] , R [ 0 : 1999 ] ;
integer n , pc , sp , rp , w , op , k , a , b , c , i , s , steps ;
switch OPS := L1 , L2 , L3 , L4 , L5 , L6 , L7 , L8 , L9 , L10 , L11 , L12 , L13 , L14 , L15 , L16 , L17 , L18 , L19 , L20 , L21 , L22 , L23 ;
procedure push ( x ) ; value x ; integer x ;
begin S [ sp ] := x ; sp := sp + 1 end ;
integer procedure pop ;
begin sp := sp - 1 ; pop := S [ sp ] end ;
integer procedure mod ( x , m ) ; value x , m ; integer x , m ;
begin integer r ;
r := x - ( m * ( x % m ) ) ;
if r < 0 then r := r + m ;
mod := r
end ;
procedure out ( x ) ; value x ; integer x ;
begin outinteger ( 1 , x ) ; outstring ( 1 , "\n" ) end ;
procedure p ( x ) ; value x ; integer x ;
begin P [ n ] := x ; n := n + 1 end ;
procedure q ( x1 , x2 , x3 , x4 , x5 ) ; value x1 , x2 , x3 , x4 , x5 ; integer x1 , x2 , x3 , x4 , x5 ;
begin p ( x1 ) ; p ( x2 ) ; p ( x3 ) ; p ( x4 ) ; p ( x5 ) end ;

n := 0 ;
q ( 1007 , 10031 , 1000 , 10030 , 9030 ) ;
q ( 1012 , 15000 , 14024 , 9031 , 1037 ) ;
q ( 4000 , 1011 , 2000 , 1101 , 6000 ) ;
q ( 10031 , 9030 , 9031 , 12000 , 9030 ) ;
q ( 1001 , 2000 , 10030 , 13004 , 1000 ) ;
q ( 10030 , 9030 , 1012 , 15000 , 14045 ) ;
q ( 9030 , 1012 , 2000 , 9030 , 11000 ) ;
q ( 1002 , 4000 , 9030 , 3000 , 12000 ) ;
q ( 9030 , 1001 , 2000 , 10030 , 13026 ) ;
q ( 1000 , 1012 , 1012 , 20000 , 16000 ) ;
q ( 1000 , 1012 , 22000 , 1000 , 1012 ) ;
q ( 1012 , 20000 , 16000 , 1000 , 11000 ) ;
q ( 1011 , 11000 , 17142 , 16000 , 1005 ) ;
q ( 11000 , 1006 , 11000 , 4000 , 1007 ) ;
q ( 11000 , 1003 , 2000 , 17142 , 16000 ) ;
q ( 1014 , 17152 , 16000 , 1009 , 17152 ) ;
q ( 16000 , 1000 , 10040 , 1001 , 10030 ) ;
q ( 9030 , 1010 , 15000 , 14116 , 1001 ) ;
q ( 10041 , 9041 , 9030 , 1001 , 2000 ) ;
q ( 15000 , 14111 , 9040 , 9030 , 9041 ) ;
q ( 4000 , 9041 , 2000 , 1007 , 21000 ) ;
q ( 10040 , 9041 , 1001 , 2000 , 10041 ) ;
q ( 13091 , 9030 , 1001 , 2000 , 10030 ) ;
q ( 13085 , 9040 , 16000 , 9040 , 9030 ) ;
q ( 1003 , 11000 , 23000 , 16000 , 9040 ) ;
q ( 1007 , 5000 , 16000 , 1000 , 9040 ) ;
q ( 3000 , 1009 , 5000 , 16000 , 1003 ) ;
q ( 1000 , 1002 , 3000 , 9040 , 23000 ) ;
q ( 16000 , 19000 , 7000 , 14150 , 7000 ) ;
q ( 10050 , 6000 , 9050 , 8000 , 13142 ) ;
q ( 3000 , 18000 , 7000 , 14162 , 7000 ) ;
q ( 7000 , 1001 , 3000 , 17152 , 8000 ) ;
q ( 21000 , 18000 , 1001 , 2000 , 18000 ) ;
if n != 165 then fault ( "bad length" , n ) ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
pc := sp := rp := steps := 0 ;

NEXT :
w := P [ pc ] ; pc := pc + 1 ; steps := steps + 1 ;
op := w % 1000 ; k := w - ( 1000 * op ) ;
goto OPS [ op ] ;
fault ( "bad op" , op ) ;

L1 : push ( k ) ; goto NEXT ;
L2 : b := pop ; a := pop ; push ( a + b ) ; goto NEXT ;
L3 : b := pop ; a := pop ; push ( a - b ) ; goto NEXT ;
L4 : b := pop ; a := pop ; push ( a * b ) ; goto NEXT ;
L5 : b := pop ; a := pop ; push ( a % b ) ; goto NEXT ;
L6 : b := pop ; a := pop ; push ( mod ( a , b ) ) ; goto NEXT ;
L7 : a := pop ; push ( a ) ; push ( a ) ; goto NEXT ;
L8 : b := pop ; a := pop ; push ( b ) ; push ( a ) ; goto NEXT ;
L9 : push ( M [ k ] ) ; goto NEXT ;
L10 : a := pop ; M [ k ] := a ; goto NEXT ;
L11 : a := pop ; push ( M [ a ] ) ; goto NEXT ;
L12 : b := pop ; a := pop ; M [ a ] := b ; goto NEXT ;
L13 : pc := k ; goto NEXT ;
L14 : a := pop ; if a = 0 then pc := k ; goto NEXT ;
L15 : b := pop ; a := pop ; if a < b then push ( 1 ) else push ( 0 ) ; goto NEXT ;
L16 : a := pop ; out ( a ) ; goto NEXT ;
L17 : R [ rp ] := pc ; rp := rp + 1 ; pc := k ; goto NEXT ;
L18 : rp := rp - 1 ; pc := R [ rp ] ; goto NEXT ;
L20 : c := pop ; b := pop ; a := pop ; s := 0 ;
begin if 0 < c then for i := 0 , i + 1 while i < c do s := s + ( M [ a + i ] * M [ b + i ] ) end ;
push ( s ) ; goto NEXT ;
L21 : c := pop ; b := pop ; a := pop ; push ( mod ( ( a * b ) + c , 10007 ) ) ; goto NEXT ;
L22 : c := pop ; a := pop ;
begin if 0 < ( c % 2 ) then for i := 0 , i + 1 while i < ( c % 2 ) do
begin s := M [ a + i ] ; b := a + ( c - ( 1 + i ) ) ; M [ a + i ] := M [ b ] ; M [ b ] := s end end ;
goto NEXT ;
L23 : c := pop ; b := pop ; a := pop ; push ( ( 3 * a ) + ( ( 2 * b ) - ( 5 * c ) ) ) ; goto NEXT ;
L19 :
out ( steps ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do out ( M [ i ] ) end
end
