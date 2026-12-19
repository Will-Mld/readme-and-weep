begin integer k ; integer array q [ 1 : 2 ] ; Boolean b ;
procedure p ( x , f ) ; integer x ; integer procedure f ; begin x := x + 1 ; k := f ( x ) end ;
integer procedure g ( x ) ; integer x ; g := x * ( x + 1 ) ;
k := 3 ; p ( k , g ) ; outreal ( 1 , k ) ; q [ 2 ] := 7 ; outreal ( 1 , q [ 2 ] ) ; b := 1 < 2 & ! ( 2 < 1 ) ; if b then outreal ( 1 , 8 ) ;
b := 1 < 2 | 2 < 1 ; if b then outreal ( 1 , 9 ) end
