begin
integer kk , ii , jj , n1 , n3 ;
real x2 , x4 ;
integer array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;
real procedure Sum ( idx , lo , hi , f ) ; value lo , hi ; integer idx , lo , hi ; real f ;
begin real acc ; acc := 0 ; begin if lo < ( hi + 1 ) then for idx := lo , idx + 1 while idx < ( hi + 1 ) do acc := acc + f end ; Sum := acc end ;
begin if 1 < 4 then for ii := 1 , ii + 1 while ii < 4 do begin if 1 < 5 then for jj := 1 , jj + 1 while jj < 5 do begin a [ ii , jj ] := ii + jj ; b [ jj , ii ] := jj - ii end end end ;
n1 := Sum ( kk , 1 , 10 , kk * kk ) ;
outinteger ( 1 , n1 ) ; outstring ( 1 , "\n" ) ;
x2 := Sum ( kk , 1 , 100 , 1 / kk ) ;
outreal ( 1 , x2 ) ; outstring ( 1 , "\n" ) ;
n3 := Sum ( ii , 1 , 3 , Sum ( jj , 1 , 4 , a [ ii , jj ] * b [ jj , ii ] ) ) ;
outinteger ( 1 , n3 ) ; outstring ( 1 , "\n" ) ;
x4 := Sum ( kk , 1 , 50 , 1 / ( kk * ( kk + 1 ) ) ) ;
outreal ( 1 , x4 ) ; outstring ( 1 , "\n" )
end
