begin
integer array P [ 0 : 164 ] , M [ 0 : 63 ] , S [ 0 : 1999 ] , R [ 0 : 1999 ] ;
integer n , sp , rp , pc , w , op , k , a , b , c , i , j , t , steps ;
procedure put ( x ) ; value x ; integer x ;
begin P [ n ] := x ; n := n + 1 end ;
procedure push ( x ) ; value x ; integer x ;
begin S [ sp ] := x ; sp := sp + 1 end ;
integer procedure pop ;
begin sp := sp - 1 ; pop := S [ sp ] end ;
switch sw := opush , oadd , osub , omul , odiv , omod , odup , oswap , oload , ostore ,
oloadx , ostorex , ojmp , ojz , olt , oprint , ocall , oret , ohalt , odot ,
ofma , orev , omix ;

n := 0 ;
put ( 1007 ) ; put ( 10031 ) ; put ( 1000 ) ; put ( 10030 ) ; put ( 9030 ) ; put ( 1012 ) ; put ( 15000 ) ; put ( 14024 ) ; put ( 9031 ) ; put ( 1037 ) ;
put ( 4000 ) ; put ( 1011 ) ; put ( 2000 ) ; put ( 1101 ) ; put ( 6000 ) ; put ( 10031 ) ; put ( 9030 ) ; put ( 9031 ) ; put ( 12000 ) ; put ( 9030 ) ;
put ( 1001 ) ; put ( 2000 ) ; put ( 10030 ) ; put ( 13004 ) ; put ( 1000 ) ; put ( 10030 ) ; put ( 9030 ) ; put ( 1012 ) ; put ( 15000 ) ; put ( 14045 ) ;
put ( 9030 ) ; put ( 1012 ) ; put ( 2000 ) ; put ( 9030 ) ; put ( 11000 ) ; put ( 1002 ) ; put ( 4000 ) ; put ( 9030 ) ; put ( 3000 ) ; put ( 12000 ) ;
put ( 9030 ) ; put ( 1001 ) ; put ( 2000 ) ; put ( 10030 ) ; put ( 13026 ) ; put ( 1000 ) ; put ( 1012 ) ; put ( 1012 ) ; put ( 20000 ) ; put ( 16000 ) ;
put ( 1000 ) ; put ( 1012 ) ; put ( 22000 ) ; put ( 1000 ) ; put ( 1012 ) ; put ( 1012 ) ; put ( 20000 ) ; put ( 16000 ) ; put ( 1000 ) ; put ( 11000 ) ;
put ( 1011 ) ; put ( 11000 ) ; put ( 17142 ) ; put ( 16000 ) ; put ( 1005 ) ; put ( 11000 ) ; put ( 1006 ) ; put ( 11000 ) ; put ( 4000 ) ; put ( 1007 ) ;
put ( 11000 ) ; put ( 1003 ) ; put ( 2000 ) ; put ( 17142 ) ; put ( 16000 ) ; put ( 1014 ) ; put ( 17152 ) ; put ( 16000 ) ; put ( 1009 ) ; put ( 17152 ) ;
put ( 16000 ) ; put ( 1000 ) ; put ( 10040 ) ; put ( 1001 ) ; put ( 10030 ) ; put ( 9030 ) ; put ( 1010 ) ; put ( 15000 ) ; put ( 14116 ) ; put ( 1001 ) ;
put ( 10041 ) ; put ( 9041 ) ; put ( 9030 ) ; put ( 1001 ) ; put ( 2000 ) ; put ( 15000 ) ; put ( 14111 ) ; put ( 9040 ) ; put ( 9030 ) ; put ( 9041 ) ;
put ( 4000 ) ; put ( 9041 ) ; put ( 2000 ) ; put ( 1007 ) ; put ( 21000 ) ; put ( 10040 ) ; put ( 9041 ) ; put ( 1001 ) ; put ( 2000 ) ; put ( 10041 ) ;
put ( 13091 ) ; put ( 9030 ) ; put ( 1001 ) ; put ( 2000 ) ; put ( 10030 ) ; put ( 13085 ) ; put ( 9040 ) ; put ( 16000 ) ; put ( 9040 ) ; put ( 9030 ) ;
put ( 1003 ) ; put ( 11000 ) ; put ( 23000 ) ; put ( 16000 ) ; put ( 9040 ) ; put ( 1007 ) ; put ( 5000 ) ; put ( 16000 ) ; put ( 1000 ) ; put ( 9040 ) ;
put ( 3000 ) ; put ( 1009 ) ; put ( 5000 ) ; put ( 16000 ) ; put ( 1003 ) ; put ( 1000 ) ; put ( 1002 ) ; put ( 3000 ) ; put ( 9040 ) ; put ( 23000 ) ;
put ( 16000 ) ; put ( 19000 ) ; put ( 7000 ) ; put ( 14150 ) ; put ( 7000 ) ; put ( 10050 ) ; put ( 6000 ) ; put ( 9050 ) ; put ( 8000 ) ; put ( 13142 ) ;
put ( 3000 ) ; put ( 18000 ) ; put ( 7000 ) ; put ( 14162 ) ; put ( 7000 ) ; put ( 7000 ) ; put ( 1001 ) ; put ( 3000 ) ; put ( 17152 ) ; put ( 8000 ) ;
put ( 21000 ) ; put ( 18000 ) ; put ( 1001 ) ; put ( 2000 ) ; put ( 18000 ) ;
if n != 165 then fault ( "count" , n ) ;

begin if 0 < 64 then for i := 0 , i + 1 while i < 64 do M [ i ] := 0 end ;
sp := 0 ; rp := 0 ; pc := 0 ; steps := 0 ;

next :
w := P [ pc ] ; pc := pc + 1 ; steps := steps + 1 ;
op := w % 1000 ; k := w - ( 1000 * op ) ;
goto sw [ op ] ;
fault ( "bad op" , op ) ;

opush : push ( k ) ; goto next ;
oadd : b := pop ; a := pop ; push ( a + b ) ; goto next ;
osub : b := pop ; a := pop ; push ( a - b ) ; goto next ;
omul : b := pop ; a := pop ; push ( a * b ) ; goto next ;
odiv : b := pop ; a := pop ; push ( a % b ) ; goto next ;
omod : b := pop ; a := pop ; t := a - ( b * ( a % b ) ) ;
if t < 0 then t := t + b ;
push ( t ) ; goto next ;
odup : a := pop ; push ( a ) ; push ( a ) ; goto next ;
oswap : b := pop ; a := pop ; push ( b ) ; push ( a ) ; goto next ;
oload : push ( M [ k ] ) ; goto next ;
ostore : M [ k ] := pop ; goto next ;
oloadx : a := pop ; push ( M [ a ] ) ; goto next ;
ostorex : b := pop ; a := pop ; M [ a ] := b ; goto next ;
ojmp : pc := k ; goto next ;
ojz : a := pop ; if a = 0 then pc := k ; goto next ;
olt : b := pop ; a := pop ; if a < b then push ( 1 ) else push ( 0 ) ; goto next ;
oprint : a := pop ; outinteger ( 1 , a ) ; outstring ( 1 , "\n" ) ; goto next ;
ocall : R [ rp ] := pc ; rp := rp + 1 ; pc := k ; goto next ;
oret : rp := rp - 1 ; pc := R [ rp ] ; goto next ;
odot : c := pop ; b := pop ; a := pop ; t := 0 ;
begin if 0 < c then for i := 0 , i + 1 while i < c do t := t + ( M [ a + i ] * M [ b + i ] ) end ;
push ( t ) ; goto next ;
ofma : c := pop ; b := pop ; a := pop ;
t := ( a * b ) + c ;
t := t - ( 10007 * ( t % 10007 ) ) ;
if t < 0 then t := t + 10007 ;
push ( t ) ; goto next ;
orev : c := pop ; a := pop ;
i := a ; j := ( a + c ) - 1 ;
swap : if i < j then
begin t := M [ i ] ; M [ i ] := M [ j ] ; M [ j ] := t ; i := i + 1 ; j := j - 1 ; goto swap end ;
goto next ;
omix : c := pop ; b := pop ; a := pop ;
push ( ( ( 3 * a ) + ( 2 * b ) ) - ( 5 * c ) ) ; goto next ;

ohalt :
outinteger ( 1 , steps ) ; outstring ( 1 , "\n" ) ;
begin if 0 < 16 then for i := 0 , i + 1 while i < 16 do begin outinteger ( 1 , M [ i ] ) ; outstring ( 1 , "\n" ) end end
end
