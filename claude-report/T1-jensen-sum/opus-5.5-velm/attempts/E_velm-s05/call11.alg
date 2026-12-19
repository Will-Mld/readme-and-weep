begin real i ;
procedure p ( x ) ; value x ; real x ; begin i := 5 ; outreal ( 1 , x ) end ;
procedure q ( x ) ; value x ; label x ; real x ; begin i := 5 ; outreal ( 1 , x ) end ;
i := 1 ; p ( i * 2 ) ; i := 1 ; q ( i * 2 ) end
