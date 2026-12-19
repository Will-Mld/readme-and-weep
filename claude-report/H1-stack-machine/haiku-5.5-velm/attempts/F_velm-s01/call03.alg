begin
integer pc , sp , rsp , w , op , k , a , b , c , x , y , z , i , q , n , hf , t , top , r , steps ;
real s , u ;
integer array pg [ 0 : 164 ] , mem [ 0 : 63 ] , st [ 0 : 4095 ] , rs [ 0 : 4095 ] ;
procedure Push ( pv ) ; value pv ; integer pv ;
begin st [ sp ] := pv ; sp := sp + 1 end ;
integer procedure Pop ;
begin sp := sp - 1 ; Pop := st [ sp ] end ;
pg [ 0 ] := 1007 ; pg [ 1 ] := 10031 ; pg [ 2 ] := 1000 ; pg [ 3 ] := 10030 ; pg [ 4 ] := 9030 ; pg [ 5 ] := 1012 ; pg [ 6 ] := 15000 ; pg [ 7 ] := 14024 ; pg [ 8 ] := 9031 ; pg [ 9 ] := 1037 ;
pg [ 10 ] := 4000 ; pg [ 11 ] := 1011 ; pg [ 12 ] := 2000 ; pg [ 13 ] := 1101 ; pg [ 14 ] := 6000 ; pg [ 15 ] := 10031 ; pg [ 16 ] := 9030 ; pg [ 17 ] := 9031 ; pg [ 18 ] := 12000 ; pg [ 19 ] := 9030 ;
pg [ 20 ] := 1001 ; pg [ 21 ] := 2000 ; pg [ 22 ] := 10030 ; pg [ 23 ] := 13004 ; pg [ 24 ] := 1000 ; pg [ 25 ] := 10030 ; pg [ 26 ] := 9030 ; pg [ 27 ] := 1012 ; pg [ 28 ] := 15000 ; pg [ 29 ] := 14045 ;
pg [ 30 ] := 9030 ; pg [ 31 ] := 1012 ; pg [ 32 ] := 2000 ; pg [ 33 ] := 9030 ; pg [ 34 ] := 11000 ; pg [ 35 ] := 1002 ; pg [ 36 ] := 4000 ; pg [ 37 ] := 9030 ; pg [ 38 ] := 3000 ; pg [ 39 ] := 12000 ;
pg [ 40 ] := 9030 ; pg [ 41 ] := 1001 ; pg [ 42 ] := 2000 ; pg [ 43 ] := 10030 ; pg [ 44 ] := 13026 ; pg [ 45 ] := 1000 ; pg [ 46 ] := 1012 ; pg [ 47 ] := 1012 ; pg [ 48 ] := 20000 ; pg [ 49 ] := 16000 ;
pg [ 50 ] := 1000 ; pg [ 51 ] := 1012 ; pg [ 52 ] := 22000 ; pg [ 53 ] := 1000 ; pg [ 54 ] := 1012 ; pg [ 55 ] := 1012 ; pg [ 56 ] := 20000 ; pg [ 57 ] := 16000 ; pg [ 58 ] := 1000 ; pg [ 59 ] := 11000 ;
pg [ 60 ] := 1011 ; pg [ 61 ] := 11000 ; pg [ 62 ] := 17142 ; pg [ 63 ] := 16000 ; pg [ 64 ] := 1005 ; pg [ 65 ] := 11000 ; pg [ 66 ] := 1006 ; pg [ 67 ] := 11000 ; pg [ 68 ] := 4000 ; pg [ 69 ] := 1007 ;
pg [ 70 ] := 11000 ; pg [ 71 ] := 1003 ; pg [ 72 ] := 2000 ; pg [ 73 ] := 17142 ; pg [ 74 ] := 16000 ; pg [ 75 ] := 1014 ; pg [ 76 ] := 17152 ; pg [ 77 ] := 16000 ; pg [ 78 ] := 1009 ; pg [ 79 ] := 17152 ;
pg [ 80 ] := 16000 ; pg [ 81 ] := 1000 ; pg [ 82 ] := 10040 ; pg [ 83 ] := 1001 ; pg [ 84 ] := 10030 ; pg [ 85 ] := 9030 ; pg [ 86 ] := 1010 ; pg [ 87 ] := 15000 ; pg [ 88 ] := 14116 ; pg [ 89 ] := 1001 ;
pg [ 90 ] := 10041 ; pg [ 91 ] := 9041 ; pg [ 92 ] := 9030 ; pg [ 93 ] := 1001 ; pg [ 94 ] := 2000 ; pg [ 95 ] := 15000 ; pg [ 96 ] := 14111 ; pg [ 97 ] := 9040 ; pg [ 98 ] := 9030 ; pg [ 99 ] := 9041 ;
pg [ 100 ] := 4000 ; pg [ 101 ] := 9041 ; pg [ 102 ] := 2000 ; pg [ 103 ] := 1007 ; pg [ 104 ] := 21000 ; pg [ 105 ] := 10040 ; pg [ 106 ] := 9041 ; pg [ 107 ] := 1001 ; pg [ 108 ] := 2000 ; pg [ 109 ] := 10041 ;
pg [ 110 ] := 13091 ; pg [ 111 ] := 9030 ; pg [ 112 ] := 1001 ; pg [ 113 ] := 2000 ; pg [ 114 ] := 10030 ; pg [ 115 ] := 13085 ; pg [ 116 ] := 9040 ; pg [ 117 ] := 16000 ; pg [ 118 ] := 9040 ; pg [ 119 ] := 9030 ;
pg [ 120 ] := 1003 ; pg [ 121 ] := 11000 ; pg [ 122 ] := 23000 ; pg [ 123 ] := 16000 ; pg [ 124 ] := 9040 ; pg [ 125 ] := 1007 ; pg [ 126 ] := 5000 ; pg [ 127 ] := 16000 ; pg [ 128 ] := 1000 ; pg [ 129 ] := 9040 ;
pg [ 130 ] := 3000 ; pg [ 131 ] := 1009 ; pg [ 132 ] := 5000 ; pg [ 133 ] := 16000 ; pg [ 134 ] := 1003 ; pg [ 135 ] := 1000 ; pg [ 136 ] := 1002 ; pg [ 137 ] := 3000 ; pg [ 138 ] := 9040 ; pg [ 139 ] := 23000 ;
pg [ 140 ] := 16000 ; pg [ 141 ] := 19000 ; pg [ 142 ] := 7000 ; pg [ 143 ] := 14150 ; pg [ 144 ] := 7000 ; pg [ 145 ] := 10050 ; pg [ 146 ] := 6000 ; pg [ 147 ] := 9050 ; pg [ 148 ] := 8000 ; pg [ 149 ] := 13142 ;
pg [ 150 ] := 3000 ; pg [ 151 ] := 18000 ; pg [ 152 ] := 7000 ; pg [ 153 ] := 14162 ; pg [ 154 ] := 7000 ; pg [ 155 ] := 7000 ; pg [ 156 ] := 1001 ; pg [ 157 ] := 3000 ; pg [ 158 ] := 17152 ; pg [ 159 ] := 8000 ;
pg [ 160 ] := 21000 ; pg [ 161 ] := 18000 ; pg [ 162 ] := 1001 ; pg [ 163 ] := 2000 ; pg [ 164 ] := 18000 ;
steps := 0 ; pc := 0 ; sp := 0 ; rsp := 0 ;
begin if 0 < 63 then for i := 0 , i + 1 while i < 63 do mem [ i ] := 0 end ;
Loop : w := pg [ pc ] ; pc := pc + 1 ; steps := steps + 1 ; op := w % 1000 ; k := w - ( 1000 * op ) ;
if op = 1 then begin Push ( k ) end
else if op = 2 then begin b := Pop ; a := Pop ; Push ( a + b ) end
else if op = 3 then begin b := Pop ; a := Pop ; Push ( a - b ) end
else if op = 4 then begin b := Pop ; a := Pop ; Push ( a * b ) end
else if op = 5 then begin b := Pop ; a := Pop ; Push ( a % b ) end
else if op = 6 then begin b := Pop ; a := Pop ; q := a % b ; r := a - ( q * b ) ; if ( r < 0 ) & ( b > 0 ) then r := r + b ; Push ( r ) end
else if op = 7 then begin x := Pop ; Push ( x ) ; Push ( x ) end
else if op = 8 then begin b := Pop ; a := Pop ; Push ( b ) ; Push ( a ) end
else if op = 9 then begin Push ( mem [ k ] ) end
else if op = 10 then begin x := Pop ; mem [ k ] := x end
else if op = 11 then begin a := Pop ; Push ( mem [ a ] ) end
else if op = 12 then begin x := Pop ; a := Pop ; mem [ a ] := x end
else if op = 13 then begin pc := k end
else if op = 14 then begin x := Pop ; if x = 0 then pc := k end
else if op = 15 then begin b := Pop ; a := Pop ; if a < b then Push ( 1 ) else Push ( 0 ) end
else if op = 16 then begin x := Pop ; outstring ( 1 , "P " ) ; outinteger ( 1 , x ) ; outstring ( 1 , "\n" ) end
else if op = 17 then begin rs [ rsp ] := pc ; rsp := rsp + 1 ; pc := k end
else if op = 18 then begin rsp := rsp - 1 ; pc := rs [ rsp ] end
else if op = 19 then begin goto Done end
else if op = 20 then begin n := Pop ; b := Pop ; a := Pop ; s := 0 ;
begin if 0 < ( n - 1 ) then for i := 0 , i + 1 while i < ( n - 1 ) do s := s + ( mem [ a + i ] * ( 1.0 * mem [ b + i ] ) ) end ;
x := s ; Push ( x ) end
else if op = 21 then begin z := Pop ; y := Pop ; x := Pop ; u := ( x * ( 1.0 * y ) ) + z ; u := u - ( 10007 * entier ( u / 10007.0 ) ) ; x := u ; Push ( x ) end
else if op = 22 then begin n := Pop ; a := Pop ; hf := n % 2 ;
begin if 0 < ( hf - 1 ) then for q := 0 , q + 1 while q < ( hf - 1 ) do begin top := a + ( n - 1 ) ; t := mem [ a + q ] ; mem [ a + q ] := mem [ top - q ] ; mem [ top - q ] := t end end
end
else if op = 23 then begin c := Pop ; b := Pop ; a := Pop ; u := ( 3 * ( 1.0 * a ) ) + ( ( 2 * ( 1.0 * b ) ) - ( 5 * ( 1.0 * c ) ) ) ; x := u ; Push ( x ) end ;
goto Loop ;
Done : outstring ( 1 , "STEPS " ) ; outinteger ( 1 , steps ) ; outstring ( 1 , "\n" ) ; outstring ( 1 , "MEM " ) ;
begin if 0 < 15 then for q := 0 , q + 1 while q < 15 do begin outinteger ( 1 , mem [ q ] ) ; outstring ( 1 , "|" ) end end ;
outstring ( 1 , "\n" )
end
