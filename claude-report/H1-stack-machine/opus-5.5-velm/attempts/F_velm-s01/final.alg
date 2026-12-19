begin
integer array P [ 0 : 164 ] , M [ 0 : 63 ] , DS [ 0 : 2000 ] , RS [ 0 : 2000 ] ;
integer pc , sp , rp , steps , w , op , k , a , b , c , i , n , t ;
switch OPS := o1 , o2 , o3 , o4 , o5 , o6 , o7 , o8 , o9 , o10 , o11 , o12 , o13 , o14 , o15 , o16 ,
o17 , o18 , o19 , o20 , o21 , o22 , o23 ;
procedure push ( x ) ; value x ; integer x ;
begin sp := sp + 1 ; DS [ sp ] := x end ;
integer procedure pop ;
begin pop := DS [ sp ] ; sp := sp - 1 end ;
procedure out ( x ) ; value x ; integer x ;
begin outinteger ( 1 , x ) ; outstring ( 1 , "\n" ) end ;

n := 0 ;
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
begin P [ n ] := w ; n := n + 1 end ;
if n != 165 then fault ( "bad program length" , n ) ;
begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
pc := sp := rp := steps := 0 ;

next :
w := P [ pc ] ; pc := pc + 1 ; steps := steps + 1 ;
op := w % 1000 ; k := w - ( 1000 * op ) ;
goto OPS [ op ] ;
fault ( "bad op" , op ) ;
o1 : push ( k ) ; goto next ;
o2 : b := pop ; a := pop ; push ( a + b ) ; goto next ;
o3 : b := pop ; a := pop ; push ( a - b ) ; goto next ;
o4 : b := pop ; a := pop ; push ( a * b ) ; goto next ;
o5 : b := pop ; a := pop ; push ( a % b ) ; goto next ;
o6 : b := pop ; a := pop ; t := a - ( b * ( a % b ) ) ;
if t < 0 then t := t + b ;
push ( t ) ; goto next ;
o7 : a := DS [ sp ] ; push ( a ) ; goto next ;
o8 : b := pop ; a := pop ; push ( b ) ; push ( a ) ; goto next ;
o9 : push ( M [ k ] ) ; goto next ;
o10 : a := pop ; M [ k ] := a ; goto next ;
o11 : a := pop ; push ( M [ a ] ) ; goto next ;
o12 : b := pop ; a := pop ; M [ a ] := b ; goto next ;
o13 : pc := k ; goto next ;
o14 : a := pop ; if a = 0 then pc := k ; goto next ;
o15 : b := pop ; a := pop ; if a < b then push ( 1 ) else push ( 0 ) ; goto next ;
o16 : a := pop ; out ( a ) ; goto next ;
o17 : rp := rp + 1 ; RS [ rp ] := pc ; pc := k ; goto next ;
o18 : pc := RS [ rp ] ; rp := rp - 1 ; goto next ;
o20 : n := pop ; b := pop ; a := pop ; t := 0 ;
begin if 0 < n then for i := 0 , i + 1 while i < n do t := t + ( M [ a + i ] * M [ b + i ] ) end ;
push ( t ) ; goto next ;
o21 : c := pop ; b := pop ; a := pop ; t := ( a * b ) + c ;
t := t - ( 10007 * ( t % 10007 ) ) ;
if t < 0 then t := t + 10007 ;
push ( t ) ; goto next ;
o22 : n := pop ; a := pop ;
begin if 0 < ( n % 2 ) then for i := 0 , i + 1 while i < ( n % 2 ) do begin
b := a + ( n - ( i + 1 ) ) ;
t := M [ a + i ] ; M [ a + i ] := M [ b ] ; M [ b ] := t
end end ;
goto next ;
o23 : c := pop ; b := pop ; a := pop ;
push ( ( 3 * a ) + ( ( 2 * b ) - ( 5 * c ) ) ) ; goto next ;
o19 :
out ( steps ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do out ( M [ i ] ) end
end
