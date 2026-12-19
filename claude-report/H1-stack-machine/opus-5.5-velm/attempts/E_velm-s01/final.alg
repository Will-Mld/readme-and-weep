begin
integer n , pc , sp , rp , w , op , k , a , b , c , i , t , steps ;
integer array p [ 0 : 199 ] , m [ 0 : 99 ] , s [ 0 : 1999 ] , r [ 0 : 1999 ] ;
procedure d ( x ) ; value x ; integer x ; begin p [ n ] := x ; n := n + 1 end ;
procedure push ( x ) ; value x ; integer x ; begin sp := sp + 1 ; s [ sp ] := x end ;
procedure popb ; begin b := s [ sp ] ; sp := sp - 1 end ;
procedure popa ; begin a := s [ sp ] ; sp := sp - 1 end ;
procedure popab ; begin popb ; popa end ;
procedure domod ; begin t := a % b ; t := a - ( t * b ) ; if t < 0 then t := t + b end ;
n := 0 ;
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
i := 0 ;
clr : m [ i ] := 0 ; i := i + 1 ; if i < 64 then goto clr ;
pc := 0 ; sp := 0 ; rp := 0 ; steps := 0 ;
next :
w := p [ pc ] ; pc := pc + 1 ; steps := steps + 1 ;
op := w % 1000 ; k := w - ( 1000 * op ) ;
if op = 1 then push ( k ) ;
if op = 2 then begin popab ; push ( a + b ) end ;
if op = 3 then begin popab ; push ( a - b ) end ;
if op = 4 then begin popab ; push ( a * b ) end ;
if op = 5 then begin popab ; push ( a % b ) end ;
if op = 6 then begin popab ; domod ; push ( t ) end ;
if op = 7 then begin popa ; push ( a ) ; push ( a ) end ;
if op = 8 then begin popab ; push ( b ) ; push ( a ) end ;
if op = 9 then push ( m [ k ] ) ;
if op = 10 then begin popa ; m [ k ] := a end ;
if op = 11 then begin popa ; push ( m [ a ] ) end ;
if op = 12 then begin popab ; m [ a ] := b end ;
if op = 13 then pc := k ;
if op = 14 then begin popa ; if a = 0 then pc := k end ;
if op = 15 then begin popab ; if a < b then push ( 1 ) else push ( 0 ) end ;
if op = 16 then begin popa ; outinteger ( 1 , a ) ; outstring ( 1 , "\n" ) end ;
if op = 17 then begin rp := rp + 1 ; r [ rp ] := pc ; pc := k end ;
if op = 18 then begin pc := r [ rp ] ; rp := rp - 1 end ;
if op = 19 then goto done ;
if op = 20 then begin
popb ; c := b ; popab ; t := 0 ; i := 0 ;
dl : if i < c then begin t := t + ( m [ a + i ] * m [ b + i ] ) ; i := i + 1 ; goto dl end ;
push ( t ) end ;
if op = 21 then begin
popb ; c := b ; popab ; a := ( a * b ) + c ; b := 10007 ; domod ; push ( t ) end ;
if op = 22 then begin
popab ; b := ( a + b ) - 1 ;
rl : if a < b then begin t := m [ a ] ; m [ a ] := m [ b ] ; m [ b ] := t ; a := a + 1 ; b := b - 1 ; goto rl end
end ;
if op = 23 then begin
popb ; c := b ; popab ; push ( ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) ) end ;
goto next ;
done :
outinteger ( 1 , steps ) ; outstring ( 1 , "\n" ) ;
i := 0 ;
out : outinteger ( 1 , m [ i ] ) ; outstring ( 1 , "\n" ) ; i := i + 1 ; if i < 16 then goto out
end
