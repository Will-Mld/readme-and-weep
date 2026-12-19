begin
integer array P [ 0 : 169 ] , M [ 0 : 63 ] , S [ 0 : 99999 ] , R [ 0 : 99999 ] ;
integer pc , sp , rp , n , w , op , k , a , b , c , i , t , sum , steps ;
switch sw := Lpush , Ladd , Lsub , Lmul , Ldiv , Lmod , Ldup , Lswap ,
Lload , Lstore , Lloadx , Lstorex , Ljmp , Ljz , Llt , Lprint ,
Lcall , Lret , Lhalt , Ldot , Lfma , Lrev , Lmix ;

procedure q ( c0 , c1 , c2 , c3 , c4 , c5 , c6 , c7 , c8 , c9 ) ; value c0 , c1 , c2 , c3 , c4 , c5 , c6 , c7 , c8 , c9 ;
integer c0 , c1 , c2 , c3 , c4 , c5 , c6 , c7 , c8 , c9 ;
begin
P [ n ] := c0 ; P [ n + 1 ] := c1 ; P [ n + 2 ] := c2 ; P [ n + 3 ] := c3 ; P [ n + 4 ] := c4 ;
P [ n + 5 ] := c5 ; P [ n + 6 ] := c6 ; P [ n + 7 ] := c7 ; P [ n + 8 ] := c8 ; P [ n + 9 ] := c9 ;
n := n + 10
end ;

procedure out ( v ) ; value v ; integer v ;
begin
outinteger ( 1 , v ) ; outstring ( 1 , "\n" )
end ;

n := 0 ;
q ( 1007 , 10031 , 1000 , 10030 , 9030 , 1012 , 15000 , 14024 , 9031 , 1037 ) ;
q ( 4000 , 1011 , 2000 , 1101 , 6000 , 10031 , 9030 , 9031 , 12000 , 9030 ) ;
q ( 1001 , 2000 , 10030 , 13004 , 1000 , 10030 , 9030 , 1012 , 15000 , 14045 ) ;
q ( 9030 , 1012 , 2000 , 9030 , 11000 , 1002 , 4000 , 9030 , 3000 , 12000 ) ;
q ( 9030 , 1001 , 2000 , 10030 , 13026 , 1000 , 1012 , 1012 , 20000 , 16000 ) ;
q ( 1000 , 1012 , 22000 , 1000 , 1012 , 1012 , 20000 , 16000 , 1000 , 11000 ) ;
q ( 1011 , 11000 , 17142 , 16000 , 1005 , 11000 , 1006 , 11000 , 4000 , 1007 ) ;
q ( 11000 , 1003 , 2000 , 17142 , 16000 , 1014 , 17152 , 16000 , 1009 , 17152 ) ;
q ( 16000 , 1000 , 10040 , 1001 , 10030 , 9030 , 1010 , 15000 , 14116 , 1001 ) ;
q ( 10041 , 9041 , 9030 , 1001 , 2000 , 15000 , 14111 , 9040 , 9030 , 9041 ) ;
q ( 4000 , 9041 , 2000 , 1007 , 21000 , 10040 , 9041 , 1001 , 2000 , 10041 ) ;
q ( 13091 , 9030 , 1001 , 2000 , 10030 , 13085 , 9040 , 16000 , 9040 , 9030 ) ;
q ( 1003 , 11000 , 23000 , 16000 , 9040 , 1007 , 5000 , 16000 , 1000 , 9040 ) ;
q ( 3000 , 1009 , 5000 , 16000 , 1003 , 1000 , 1002 , 3000 , 9040 , 23000 ) ;
q ( 16000 , 19000 , 7000 , 14150 , 7000 , 10050 , 6000 , 9050 , 8000 , 13142 ) ;
q ( 3000 , 18000 , 7000 , 14162 , 7000 , 7000 , 1001 , 3000 , 17152 , 8000 ) ;
q ( 21000 , 18000 , 1001 , 2000 , 18000 , 0 , 0 , 0 , 0 , 0 ) ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
pc := 0 ; sp := 0 ; rp := 0 ; steps := 0 ;

next :
w := P [ pc ] ;
pc := pc + 1 ;
steps := steps + 1 ;
op := w % 1000 ;
k := w - ( 1000 * op ) ;
goto sw [ op ] ;

Lpush :
S [ sp ] := k ; sp := sp + 1 ; goto next ;
Ladd :
sp := sp - 1 ; S [ sp - 1 ] := S [ sp - 1 ] + S [ sp ] ; goto next ;
Lsub :
sp := sp - 1 ; S [ sp - 1 ] := S [ sp - 1 ] - S [ sp ] ; goto next ;
Lmul :
sp := sp - 1 ; S [ sp - 1 ] := S [ sp - 1 ] * S [ sp ] ; goto next ;
Ldiv :
sp := sp - 1 ; S [ sp - 1 ] := S [ sp - 1 ] % S [ sp ] ; goto next ;
Lmod :
sp := sp - 1 ; a := S [ sp - 1 ] ; b := S [ sp ] ;
t := a - ( ( a % b ) * b ) ;
if t < 0 then t := t + b ;
S [ sp - 1 ] := t ; goto next ;
Ldup :
S [ sp ] := S [ sp - 1 ] ; sp := sp + 1 ; goto next ;
Lswap :
t := S [ sp - 1 ] ; S [ sp - 1 ] := S [ sp - 2 ] ; S [ sp - 2 ] := t ; goto next ;
Lload :
S [ sp ] := M [ k ] ; sp := sp + 1 ; goto next ;
Lstore :
sp := sp - 1 ; M [ k ] := S [ sp ] ; goto next ;
Lloadx :
a := S [ sp - 1 ] ; S [ sp - 1 ] := M [ a ] ; goto next ;
Lstorex :
sp := sp - 2 ; a := S [ sp ] ; M [ a ] := S [ sp + 1 ] ; goto next ;
Ljmp :
pc := k ; goto next ;
Ljz :
sp := sp - 1 ;
if S [ sp ] = 0 then pc := k ;
goto next ;
Llt :
sp := sp - 1 ;
S [ sp - 1 ] := if S [ sp - 1 ] < S [ sp ] then 1 else 0 ;
goto next ;
Lprint :
sp := sp - 1 ; out ( S [ sp ] ) ; goto next ;
Lcall :
R [ rp ] := pc ; rp := rp + 1 ; pc := k ; goto next ;
Lret :
rp := rp - 1 ; pc := R [ rp ] ; goto next ;
Ldot :
sp := sp - 2 ;
c := S [ sp + 1 ] ; b := S [ sp ] ; a := S [ sp - 1 ] ;
sum := 0 ;
begin if 0 < c then for i := 0 , i + 1 while i < c do sum := sum + ( M [ a + i ] * M [ b + i ] ) end ;
S [ sp - 1 ] := sum ;
goto next ;
Lfma :
sp := sp - 2 ;
t := ( S [ sp - 1 ] * S [ sp ] ) + S [ sp + 1 ] ;
t := t - ( ( t % 10007 ) * 10007 ) ;
if t < 0 then t := t + 10007 ;
S [ sp - 1 ] := t ;
goto next ;
Lrev :
sp := sp - 2 ;
a := S [ sp ] ; b := S [ sp + 1 ] ;
begin if 0 < ( b % 2 ) then for i := 0 , i + 1 while i < ( b % 2 ) do
begin
c := ( ( a + b ) - 1 ) - i ;
t := M [ a + i ] ;
M [ a + i ] := M [ c ] ;
M [ c ] := t
end end ;
goto next ;
Lmix :
sp := sp - 2 ;
a := S [ sp - 1 ] ; b := S [ sp ] ; c := S [ sp + 1 ] ;
S [ sp - 1 ] := ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) ;
goto next ;

Lhalt :
out ( steps ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do out ( M [ i ] ) end
end
