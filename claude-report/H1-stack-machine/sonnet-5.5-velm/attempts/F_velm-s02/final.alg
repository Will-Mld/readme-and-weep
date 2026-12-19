begin
integer array P [ 0 : 164 ] , M [ 0 : 63 ] , S [ 0 : 1999 ] , R [ 0 : 1999 ] ;
integer n , pc , sp , rp , w , op , k , a , b , c , i , j , t , steps ;

procedure q ( v ) ; value v ; integer v ;
begin P [ n ] := v ; n := n + 1 end ;

procedure push ( v ) ; value v ; integer v ;
begin S [ sp ] := v ; sp := sp + 1 end ;

integer procedure pop ;
begin sp := sp - 1 ; pop := S [ sp ] end ;

procedure out ( v ) ; value v ; integer v ;
begin outinteger ( 1 , v ) ; outstring ( 1 , "\n" ) end ;

n := 0 ;
q ( 1007 ) ; q ( 10031 ) ; q ( 1000 ) ; q ( 10030 ) ; q ( 9030 ) ; q ( 1012 ) ; q ( 15000 ) ; q ( 14024 ) ; q ( 9031 ) ; q ( 1037 ) ; q ( 4000 ) ; q ( 1011 ) ; q ( 2000 ) ; q ( 1101 ) ; q ( 6000 ) ; q ( 10031 ) ; q ( 9030 ) ; q ( 9031 ) ; q ( 12000 ) ; q ( 9030 ) ;
q ( 1001 ) ; q ( 2000 ) ; q ( 10030 ) ; q ( 13004 ) ; q ( 1000 ) ; q ( 10030 ) ; q ( 9030 ) ; q ( 1012 ) ; q ( 15000 ) ; q ( 14045 ) ; q ( 9030 ) ; q ( 1012 ) ; q ( 2000 ) ; q ( 9030 ) ; q ( 11000 ) ; q ( 1002 ) ; q ( 4000 ) ; q ( 9030 ) ; q ( 3000 ) ; q ( 12000 ) ;
q ( 9030 ) ; q ( 1001 ) ; q ( 2000 ) ; q ( 10030 ) ; q ( 13026 ) ; q ( 1000 ) ; q ( 1012 ) ; q ( 1012 ) ; q ( 20000 ) ; q ( 16000 ) ; q ( 1000 ) ; q ( 1012 ) ; q ( 22000 ) ; q ( 1000 ) ; q ( 1012 ) ; q ( 1012 ) ; q ( 20000 ) ; q ( 16000 ) ; q ( 1000 ) ; q ( 11000 ) ;
q ( 1011 ) ; q ( 11000 ) ; q ( 17142 ) ; q ( 16000 ) ; q ( 1005 ) ; q ( 11000 ) ; q ( 1006 ) ; q ( 11000 ) ; q ( 4000 ) ; q ( 1007 ) ; q ( 11000 ) ; q ( 1003 ) ; q ( 2000 ) ; q ( 17142 ) ; q ( 16000 ) ; q ( 1014 ) ; q ( 17152 ) ; q ( 16000 ) ; q ( 1009 ) ; q ( 17152 ) ;
q ( 16000 ) ; q ( 1000 ) ; q ( 10040 ) ; q ( 1001 ) ; q ( 10030 ) ; q ( 9030 ) ; q ( 1010 ) ; q ( 15000 ) ; q ( 14116 ) ; q ( 1001 ) ; q ( 10041 ) ; q ( 9041 ) ; q ( 9030 ) ; q ( 1001 ) ; q ( 2000 ) ; q ( 15000 ) ; q ( 14111 ) ; q ( 9040 ) ; q ( 9030 ) ; q ( 9041 ) ;
q ( 4000 ) ; q ( 9041 ) ; q ( 2000 ) ; q ( 1007 ) ; q ( 21000 ) ; q ( 10040 ) ; q ( 9041 ) ; q ( 1001 ) ; q ( 2000 ) ; q ( 10041 ) ; q ( 13091 ) ; q ( 9030 ) ; q ( 1001 ) ; q ( 2000 ) ; q ( 10030 ) ; q ( 13085 ) ; q ( 9040 ) ; q ( 16000 ) ; q ( 9040 ) ; q ( 9030 ) ;
q ( 1003 ) ; q ( 11000 ) ; q ( 23000 ) ; q ( 16000 ) ; q ( 9040 ) ; q ( 1007 ) ; q ( 5000 ) ; q ( 16000 ) ; q ( 1000 ) ; q ( 9040 ) ; q ( 3000 ) ; q ( 1009 ) ; q ( 5000 ) ; q ( 16000 ) ; q ( 1003 ) ; q ( 1000 ) ; q ( 1002 ) ; q ( 3000 ) ; q ( 9040 ) ; q ( 23000 ) ;
q ( 16000 ) ; q ( 19000 ) ; q ( 7000 ) ; q ( 14150 ) ; q ( 7000 ) ; q ( 10050 ) ; q ( 6000 ) ; q ( 9050 ) ; q ( 8000 ) ; q ( 13142 ) ; q ( 3000 ) ; q ( 18000 ) ; q ( 7000 ) ; q ( 14162 ) ; q ( 7000 ) ; q ( 7000 ) ; q ( 1001 ) ; q ( 3000 ) ; q ( 17152 ) ; q ( 8000 ) ;
q ( 21000 ) ; q ( 18000 ) ; q ( 1001 ) ; q ( 2000 ) ; q ( 18000 ) ;
if n != 165 then fault ( "count" , n ) ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
pc := 0 ; sp := 0 ; rp := 0 ; steps := 0 ;

next :
w := P [ pc ] ; pc := pc + 1 ; steps := steps + 1 ;
op := w % 1000 ; k := w - ( 1000 * op ) ;
if op = 1 then push ( k )
else if op >= 2 & op <= 6 then
begin b := pop ; a := pop ;
if op = 2 then push ( a + b )
else if op = 3 then push ( a - b )
else if op = 4 then push ( a * b )
else if op = 5 then push ( a % b )
else begin t := a - ( ( a % b ) * b ) ;
if t < 0 then t := t + b ;
push ( t ) end
end
else if op = 7 then begin a := pop ; push ( a ) ; push ( a ) end
else if op = 8 then begin b := pop ; a := pop ; push ( b ) ; push ( a ) end
else if op = 9 then push ( M [ k ] )
else if op = 10 then M [ k ] := pop
else if op = 11 then begin a := pop ; push ( M [ a ] ) end
else if op = 12 then begin b := pop ; a := pop ; M [ a ] := b end
else if op = 13 then pc := k
else if op = 14 then begin a := pop ; if a = 0 then pc := k end
else if op = 15 then begin b := pop ; a := pop ; push ( if a < b then 1 else 0 ) end
else if op = 16 then begin a := pop ; out ( a ) end
else if op = 17 then begin R [ rp ] := pc ; rp := rp + 1 ; pc := k end
else if op = 18 then begin rp := rp - 1 ; pc := R [ rp ] end
else if op = 19 then goto done
else if op = 20 then
begin c := pop ; b := pop ; a := pop ; t := 0 ;
begin if 0 < c then for i := 0 , i + 1 while i < c do t := t + ( M [ a + i ] * M [ b + i ] ) end ;
push ( t )
end
else if op = 21 then
begin c := pop ; b := pop ; a := pop ;
t := ( a * b ) + c ;
t := t - ( ( t % 10007 ) * 10007 ) ;
if t < 0 then t := t + 10007 ;
push ( t )
end
else if op = 22 then
begin b := pop ; a := pop ;
i := a ; j := ( a + b ) - 1 ;
for t := 0 while i < j do
begin c := M [ i ] ; M [ i ] := M [ j ] ; M [ j ] := c ; i := i + 1 ; j := j - 1 end
end
else if op = 23 then
begin c := pop ; b := pop ; a := pop ;
push ( ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) )
end
else fault ( "op" , op ) ;
goto next ;

done :
out ( steps ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do out ( M [ i ] ) end
end
