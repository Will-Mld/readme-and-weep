begin integer a , b , i ; real x ; integer array w [ 0 : 8 ] ;
integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
begin integer q ; q := a - ( ( a % b ) * b ) ; if q < 0 then q := q + b ; mod := q end ;
a := 7 ; b := 2 ; outinteger ( 1 , a % b ) ; outinteger ( 1 , mod ( 0 - 7 , 5 ) ) ; outinteger ( 1 , mod ( 7 , 5 ) ) ; outinteger ( 1 , mod ( 10 , 5 ) ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 8 then for a := 1 , a + 1 while a < 8 do w [ a ] := a * a end ;
begin if 1 < 8 then for a := 1 , a + 1 while a < 8 do outinteger ( 1 , w [ a ] ) end ;
begin if 1 < 8 then for a := 1 , a + 2 while a < 8 do outinteger ( 1 , a ) end ;
begin if 1 < 3 then for a := 1 , a + 1 while a < 3 do begin outinteger ( 1 , a ) ; outinteger ( 1 , a ) end end ;
if 1 = 2 then outinteger ( 1 , 5 ) ; outinteger ( 1 , 6 ) ;
if 3 < 3 then outinteger ( 1 , 1 ) ; if 3 <= 3 then outinteger ( 1 , 2 ) ; if 3 > 3 then outinteger ( 1 , 3 ) ; if 4 > 3 then outinteger ( 1 , 4 )
end
