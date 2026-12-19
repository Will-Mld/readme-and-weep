begin
integer array W [ 0 : 163 ] , M [ 0 : 62 ] , S [ 0 : 999 ] , R [ 0 : 999 ] ;
integer sp , rp , pc , steps , w , op , k , i , a , b , c , t ;
switch ins := I1 , I2 , I3 , I4 , I5 , I6 , I7 , I8 , I9 , I10 , I11 , I12 , I13 , I14 ,
I15 , I16 , I17 , I18 , I19 , I20 , I21 , I22 , I23 ;

integer procedure mod ( x , m ) ; value x , m ; integer x , m ;
begin
integer r , q ;
q := m ; r := x ;
r := r - ( ( r % q ) * q ) ;
if r < 0 then r := r + q ;
mod := r
end ;

procedure line ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ; outstring ( 1 , "\n" )
end ;

i := 0 ;
for w := 1007 , 10031 , 1000 , 10030 , 9030 , 1012 , 15000 , 14024 , 9031 , 1037 ,
4000 , 1011 , 2000 , 1101 , 6000 , 10031 , 9030 , 9031 , 12000 , 9030 , 1001 , 2000 ,
10030 , 13004 , 1000 , 10030 , 9030 , 1012 , 15000 , 14045 , 9030 , 1012 , 2000 ,
9030 , 11000 , 1002 , 4000 , 9030 , 3000 , 12000 , 9030 , 1001 , 2000 , 10030 ,
13026 , 1000 , 1012 , 1012 , 20000 , 16000 , 1000 , 1012 , 22000 , 1000 , 1012 ,
1012 , 20000 , 16000 , 1000 , 11000 , 1011 , 11000 , 17142 , 16000 , 1005 , 11000 ,
1006 , 11000 , 4000 , 1007 , 11000 , 1003 , 2000 , 17142 , 16000 , 1014 , 17152 ,
16000 , 1009 , 17152 , 16000 , 1000 , 10040 , 1001 , 10030 , 9030 , 1010 , 15000 ,
14116 , 1001 , 10041 , 9041 , 9030 , 1001 , 2000 , 15000 , 14111 , 9040 , 9030 ,
9041 , 4000 , 9041 , 2000 , 1007 , 21000 , 10040 , 9041 , 1001 , 2000 , 10041 ,
13091 , 9030 , 1001 , 2000 , 10030 , 13085 , 9040 , 16000 , 9040 , 9030 , 1003 ,
11000 , 23000 , 16000 , 9040 , 1007 , 5000 , 16000 , 1000 , 9040 , 3000 , 1009 ,
5000 , 16000 , 1003 , 1000 , 1002 , 3000 , 9040 , 23000 , 16000 , 19000 , 7000 ,
14150 , 7000 , 10050 , 6000 , 9050 , 8000 , 13142 , 3000 , 18000 , 7000 , 14162 ,
7000 , 7000 , 1001 , 3000 , 17152 , 8000 , 21000 , 18000 , 1001 , 2000 , 18000 do
begin W [ i ] := w ; i := i + 1 end ;
if i != 165 then fault ( "count" , i ) ;
begin if 0 < 63 then for i := 0 , i + 1 while i < 63 do M [ i ] := 0 end ;
sp := rp := pc := steps := 0 ;

NEXT :
w := W [ pc ] ;
pc := pc + 1 ;
steps := steps + 1 ;
op := w % 1000 ;
k := w - ( 1000 * op ) ;
goto ins [ op ] ;

I1 : sp := sp + 1 ; S [ sp ] := k ; goto NEXT ;
I2 : sp := sp - 1 ; S [ sp ] := S [ sp ] + S [ sp + 1 ] ; goto NEXT ;
I3 : sp := sp - 1 ; S [ sp ] := S [ sp ] - S [ sp + 1 ] ; goto NEXT ;
I4 : sp := sp - 1 ; S [ sp ] := S [ sp ] * S [ sp + 1 ] ; goto NEXT ;
I5 : sp := sp - 1 ; a := S [ sp ] ; b := S [ sp + 1 ] ;
t := iabs ( a ) % iabs ( b ) ;
if ( sign ( a ) * sign ( b ) ) < 0 then t := - t ;
S [ sp ] := t ; goto NEXT ;
I6 : sp := sp - 1 ; a := S [ sp ] ; b := S [ sp + 1 ] ; S [ sp ] := mod ( a , b ) ; goto NEXT ;
I7 : sp := sp + 1 ; S [ sp ] := S [ sp - 1 ] ; goto NEXT ;
I8 : t := S [ sp ] ; S [ sp ] := S [ sp - 1 ] ; S [ sp - 1 ] := t ; goto NEXT ;
I9 : sp := sp + 1 ; S [ sp ] := M [ k ] ; goto NEXT ;
I10 : M [ k ] := S [ sp ] ; sp := sp - 1 ; goto NEXT ;
I11 : a := S [ sp ] ; S [ sp ] := M [ a ] ; goto NEXT ;
I12 : a := S [ sp - 1 ] ; M [ a ] := S [ sp ] ; sp := sp - 2 ; goto NEXT ;
I13 : pc := k ; goto NEXT ;
I14 : if S [ sp ] = 0 then pc := k ; sp := sp - 1 ; goto NEXT ;
I15 : sp := sp - 1 ; t := 0 ;
if S [ sp ] < S [ sp + 1 ] then t := 1 ;
S [ sp ] := t ; goto NEXT ;
I16 : t := S [ sp ] ; sp := sp - 1 ; line ( t ) ; goto NEXT ;
I17 : rp := rp + 1 ; R [ rp ] := pc ; pc := k ; goto NEXT ;
I18 : pc := R [ rp ] ; rp := rp - 1 ; goto NEXT ;
I20 : c := S [ sp ] ; b := S [ sp - 1 ] ; a := S [ sp - 2 ] ; sp := sp - 2 ; t := 0 ;
begin if 0 < ( c - 1 ) then for i := 0 , i + 1 while i < ( c - 1 ) do t := t + ( M [ a + i ] * M [ b + i ] ) end ;
S [ sp ] := t ; goto NEXT ;
I21 : c := mod ( S [ sp ] , 10007 ) ; b := mod ( S [ sp - 1 ] , 10007 ) ;
a := mod ( S [ sp - 2 ] , 10007 ) ; sp := sp - 2 ;
S [ sp ] := mod ( a * ( b + c ) , 10007 ) ; goto NEXT ;
I22 : b := S [ sp ] ; a := S [ sp - 1 ] ; sp := sp - 2 ;
begin if 0 < ( b % ( 2 - 1 ) ) then for i := 0 , i + 1 while i < ( b % ( 2 - 1 ) ) do
begin
t := M [ a + i ] ; M [ a + i ] := M [ a + ( b - ( 1 - i ) ) ] ; M [ a + ( b - ( 1 - i ) ) ] := t
end end ;
goto NEXT ;
I23 : c := S [ sp ] ; b := S [ sp - 1 ] ; a := S [ sp - 2 ] ; sp := sp - 2 ;
S [ sp ] := 3 * ( a + ( 2 * ( b - ( 5 * c ) ) ) ) ; goto NEXT ;
I19 :
line ( steps ) ;
begin if 0 < 15 then for i := 0 , i + 1 while i < 15 do line ( M [ i ] ) end
end
