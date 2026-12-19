begin
integer n , w , pc , op , k , sp , rp , steps , a , b , c , i , t ;
integer array P [ 0 : 164 ] , M [ 0 : 63 ] , S [ 0 : 1000 ] , R [ 0 : 1000 ] ;
switch OPS := PUSH , ADD , SUB , MUL , DIV , MOD , DUP , SWAP , LOAD , STORE ,
LOADX , STOREX , JMP , JZ , LT , PRINT , CALL , RET , HALT , DOT , FMA , REV , MIX ;

procedure line ( x ) ; value x ; integer x ;
begin outinteger ( 1 , x ) ; outstring ( 1 , "\n" ) end ;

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
begin P [ n ] := w ; n := n + 1 end ;
if n != 165 then fault ( "bad program length" , n ) ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
pc := sp := rp := steps := 0 ;

NEXT :
w := P [ pc ] ; pc := pc + 1 ; steps := steps + 1 ;
op := w % 1000 ;
k := w - ( 1000 * op ) ;
goto OPS [ op ] ;
fault ( "bad opcode" , op ) ;

PUSH : sp := sp + 1 ; S [ sp ] := k ; goto NEXT ;
ADD : sp := sp - 1 ; S [ sp ] := S [ sp ] + S [ sp + 1 ] ; goto NEXT ;
SUB : sp := sp - 1 ; S [ sp ] := S [ sp ] - S [ sp + 1 ] ; goto NEXT ;
MUL : sp := sp - 1 ; S [ sp ] := S [ sp ] * S [ sp + 1 ] ; goto NEXT ;
DIV : sp := sp - 1 ; S [ sp ] := S [ sp ] % S [ sp + 1 ] ; goto NEXT ;
MOD : sp := sp - 1 ; a := S [ sp ] ; b := S [ sp + 1 ] ;
t := a - ( ( a % b ) * b ) ;
if t < 0 then t := t + b ;
S [ sp ] := t ; goto NEXT ;
DUP : sp := sp + 1 ; S [ sp ] := S [ sp - 1 ] ; goto NEXT ;
SWAP : t := S [ sp ] ; S [ sp ] := S [ sp - 1 ] ; S [ sp - 1 ] := t ; goto NEXT ;
LOAD : sp := sp + 1 ; S [ sp ] := M [ k ] ; goto NEXT ;
STORE : M [ k ] := S [ sp ] ; sp := sp - 1 ; goto NEXT ;
LOADX : a := S [ sp ] ; S [ sp ] := M [ a ] ; goto NEXT ;
STOREX : a := S [ sp - 1 ] ; M [ a ] := S [ sp ] ; sp := sp - 2 ; goto NEXT ;
JMP : pc := k ; goto NEXT ;
JZ : sp := sp - 1 ; if S [ sp + 1 ] = 0 then pc := k ; goto NEXT ;
LT : sp := sp - 1 ; S [ sp ] := if S [ sp ] < S [ sp + 1 ] then 1 else 0 ; goto NEXT ;
PRINT : line ( S [ sp ] ) ; sp := sp - 1 ; goto NEXT ;
CALL : rp := rp + 1 ; R [ rp ] := pc ; pc := k ; goto NEXT ;
RET : pc := R [ rp ] ; rp := rp - 1 ; goto NEXT ;
DOT : n := S [ sp ] ; b := S [ sp - 1 ] ; a := S [ sp - 2 ] ; sp := sp - 2 ;
t := 0 ;
begin if 0 < n then for i := 0 , i + 1 while i < n do t := t + ( M [ a + i ] * M [ b + i ] ) end ;
S [ sp ] := t ; goto NEXT ;
FMA : sp := sp - 2 ;
a := ( S [ sp ] * S [ sp + 1 ] ) + S [ sp + 2 ] ;
t := a - ( ( a % 10007 ) * 10007 ) ;
if t < 0 then t := t + 10007 ;
S [ sp ] := t ; goto NEXT ;
REV : n := S [ sp ] ; a := S [ sp - 1 ] ; sp := sp - 2 ;
begin if 0 < ( n % 2 ) then for i := 0 , i + 1 while i < ( n % 2 ) do
begin
b := a + ( ( n - 1 ) - i ) ;
t := M [ a + i ] ; M [ a + i ] := M [ b ] ; M [ b ] := t
end end ;
goto NEXT ;
MIX : sp := sp - 2 ;
a := S [ sp ] ; b := S [ sp + 1 ] ; c := S [ sp + 2 ] ;
S [ sp ] := ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) ; goto NEXT ;
HALT :
line ( steps ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do line ( M [ i ] ) end
end
