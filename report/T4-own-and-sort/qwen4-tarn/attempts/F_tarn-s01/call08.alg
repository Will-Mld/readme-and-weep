begin
integer a, b;
real x;
a:=17; b:=5;
outinteger(1, a%b); outinteger(1, a/b);
a:=65535; b:=7;
outinteger(1, a%b);
a:=1; b:=2; outinteger(1, a%b);
a:=3; b:=3; outinteger(1, a%b);
a:=100; b:=30; outinteger(1, a%b);
a:=30; b:=100; outinteger(1, a%b);
stop
end
