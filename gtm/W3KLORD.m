W3KLORD ; [ 09.01.13 19:20 ] [ 24.09.08 10:17 ] [ 07.01.08 12:40 ]
 N
 S N="" F  S N=$O(@$$^W3ORD(N)@(N)) Q:N=""  D
 .S A=$G(^[$$^W3MAIN]W3LINK(N)) I A'="" D
 ..S MSD=$P(A,"~"),CODE=$P(A,"~",2)
 ..I CODE,MSD K ^[$$^W3MAIN]W3LINKI(CODE,MSD,N),^[$$^W3MAIN]W3LINKR(MSD,N)
 .K ^[$$^W3MAIN]W3LINK(N)
 .K @$$^W3ORD(N)@(N)
