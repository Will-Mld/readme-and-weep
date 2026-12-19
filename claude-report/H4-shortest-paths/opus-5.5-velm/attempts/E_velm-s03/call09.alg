begin integer k ; integer array q [ 1 : 2 ] ;
procedure p ( x , f ) ; value x ; string x ; integer x ; integer procedure f ; begin x := x + 1 ; k := f ( x ) end ;
integer procedure g ( x ) ; value x ; string x ; integer x ; g := x * ( x + 1 ) ;
k := 3 ; p ( k , g ) ; outreal ( 1 , k ) ; q [ 2 ] := 7 ; outreal ( 1 , q [ 2 ] ) end
