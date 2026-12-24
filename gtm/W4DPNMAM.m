W4DPNMAM(STAM) ; [ 06.10.21 12:56 ] [ 
 N (JB)
 S OK=0
 S N="" F  S N=$O(@$$^W4GL("DEP")@(N)) Q:N=""  D  Q:OK
 .I $P($G(^(N,1)),"\")=0 S OK=1
 Q OK
