W4NOPCBN(ORD) ; [ 27.02.24 10:16 ] [ 
 N OK S OK=1
 N CD,N,ST S N="" F  S N=$O(@$$^W4ORD@(ORD,N)) Q:N=""  I N D  Q:'OK
 .S ST=$G(^(N))
 .S CD=$P(ST,"\")
 .I CD,'$G(@$$^W4GL("W4NOQUE")@(CD)) S OK=0
 Q OK
