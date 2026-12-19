begin
integer array code [ 0 : 164 ] , M [ 0 : 63 ] , st [ 0 : 999 ] , rs [ 0 : 999 ] ;
integer n , w , op , k , pc , sp , rp , steps , a , b , c , i , t ;
switch SW := L1 , L2 , L3 , L4 , L5 , L6 , L7 , L8 , L9 , L10 , L11 , L12 , L13 , L14 , L15 , L16 ,
L17 , L18 , L19 , L20 , L21 , L22 , L23 ;

procedure push ( x ) ; value x ; integer x ;
begin sp := sp + 1 ; st [ sp ] := x end ;

integer procedure pop ;
begin pop := st [ sp ] ; sp := sp - 1 end ;

integer procedure mod ( x , m ) ; value x , m ; integer x , m ;
begin integer r ;
r := x - ( ( x % m ) * m ) ;
if r < 0 then r := r + m ;
mod := r
end ;

n := 0 ;
for w := 1007 , 10031 , 1000 , 10030 , 9030 , 1012 , 15000 , 14024 , 9031 , 1037 ,
4000 , 1011 , 2000 , 1101 , 6000 , 10031 , 9030 , 9031 , 12000 , 9030 ,
1001 , 2000 , 10030 , 13004 , 1000 , 10030 , 9030 , 1012 , 15000 , 14045 ,
9030 , 1012 , 2000 , 9030 , 11000 , 1002 , 4000 , 9030 , 3000 , 12000 ,
9030 , 1001 , 2000 , 10030 , 13026 , 1000 , 1012 , 1012 , 20000 , 16000 ,
1000 , 1012 , 22000 , 1000 , 1012 , 1012 , 20000 , 16000 , 1000 , 11000 ,
1011 , 11000 , 17142 , 16000 , 1005 , 11000 , 1006 , 11000 , 4000 , 1007 ,
11000 , 1003 , 2000 , 17142 , 16000 , 1014 , 17152 , 16000 , 1009 , 17152 ,
16000 , 1000 , 10040 , 1001 , 10030 , 9030 , 1010 , 15000 , 14116 , 1001 ,
10041 , 9041 , 9030 , 1001 , 2000 , 15000 , 14111 , 9040 , 9030 , 9041 ,
4000 , 9041 , 2000 , 1007 , 21000 , 10040 , 9041 , 1001 , 2000 , 10041 ,
13091 , 9030 , 1001 , 2000 , 10030 , 13085 , 9040 , 16000 , 9040 , 9030 ,
1003 , 11000 , 23000 , 16000 , 9040 , 1007 , 5000 , 16000 , 1000 , 9040 ,
3000 , 1009 , 5000 , 16000 , 1003 , 1000 , 1002 , 3000 , 9040 , 23000 ,
16000 , 19000 , 7000 , 14150 , 7000 , 10050 , 6000 , 9050 , 8000 , 13142 ,
3000 , 18000 , 7000 , 14162 , 7000 , 7000 , 1001 , 3000 , 17152 , 8000 ,
21000 , 18000 , 1001 , 2000 , 18000 do
begin code [ n ] := w ; n := n + 1 end ;
if n != 165 then fault ( "bad program length" , n ) ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
pc := sp := rp := steps := 0 ;

next :
w := code [ pc ] ; pc := pc + 1 ; steps := steps + 1 ;
op := w % 1000 ; k := w - ( 1000 * op ) ;
goto SW [ op ] ;
fault ( "bad opcode" , op ) ;

L1 : push ( k ) ; goto next ;
L2 : b := pop ; a := pop ; push ( a + b ) ; goto next ;
L3 : b := pop ; a := pop ; push ( a - b ) ; goto next ;
L4 : b := pop ; a := pop ; push ( a * b ) ; goto next ;
L5 : b := pop ; a := pop ; push ( a % b ) ; goto next ;
L6 : b := pop ; a := pop ; push ( mod ( a , b ) ) ; goto next ;
L7 : a := st [ sp ] ; push ( a ) ; goto next ;
L8 : b := pop ; a := pop ; push ( b ) ; push ( a ) ; goto next ;
L9 : push ( M [ k ] ) ; goto next ;
L10 : a := pop ; M [ k ] := a ; goto next ;
L11 : a := pop ; push ( M [ a ] ) ; goto next ;
L12 : b := pop ; a := pop ; M [ a ] := b ; goto next ;
L13 : pc := k ; goto next ;
L14 : a := pop ; if a = 0 then pc := k ; goto next ;
L15 : b := pop ; a := pop ; if a < b then push ( 1 ) else push ( 0 ) ; goto next ;
L16 : a := pop ; outinteger ( 1 , a ) ; outstring ( 1 , "\n" ) ; goto next ;
L17 : rp := rp + 1 ; rs [ rp ] := pc ; pc := k ; goto next ;
L18 : pc := rs [ rp ] ; rp := rp - 1 ; goto next ;
L20 : c := pop ; b := pop ; a := pop ; t := 0 ;
begin if 0 < c then for i := 0 , i + 1 while i < c do t := t + ( M [ a + i ] * M [ b + i ] ) end ;
push ( t ) ; goto next ;
L21 : c := pop ; b := pop ; a := pop ; push ( mod ( ( a * b ) + c , 10007 ) ) ; goto next ;
L22 : b := pop ; a := pop ;
begin if 0 < ( b % 2 ) then for i := 0 , i + 1 while i < ( b % 2 ) do
begin
c := ( a + b ) - ( 1 + i ) ;
t := M [ a + i ] ; M [ a + i ] := M [ c ] ; M [ c ] := t
end end ;
goto next ;
L23 : c := pop ; b := pop ; a := pop ;
push ( ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) ) ; goto next ;

L19 :
outinteger ( 1 , steps ) ; outstring ( 1 , "\n" ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do begin outinteger ( 1 , M [ i ] ) ; outstring ( 1 , "\n" ) end end
end
