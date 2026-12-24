W3BDKADD(TXT) ; [ 09.01.08 11:47 ] [ 07.01.08 11:36 ] [ 19.07.07 08:32 ] [
 N OK,MAIN,MAX,OK,CODP,CMAIN
 N GL S GL="^[$$^W3MAIN]TMPORD(JB)"
 S OK=1,MAIN="",MAX=0,CMAIN=0
 ;
 I $P(TXT,"~")>0 D
 .N LAST S LAST=$O(@GL@(99999),-1)
 .N I F I=LAST:-1:1 Q:$P(@GL@(I),"~")=0
 .Q:'$D(@GL@(I))
 .I $P(@GL@(I),"~")=0 D
 ..S MAIN=$P(^(I),"~",2)
 ..S CMAIN=$P(^(I),"~",5)
 .Q:MAIN=""
 .S CODP=$P(TXT,"~",2)
 .K ^[$$^W3MAIN]TMPTSF(JB),^[$$^W3MAIN]TMPSET(JB)
 .
 .F I=LAST:-1:1 Q:'$D(@GL@(I))  Q:$P(@GL@(I),"~")=0  D
 ..N CD S CD=$P(@GL@(I),"~",2) Q:CD=""
 ..S ^[$$^W3MAIN]TMPTSF(JB,CD)=$G(^[$$^W3MAIN]TMPTSF(JB,CD))+1 ;$P(@GL@(I),"~",5)
 ..S ^[$$^W3MAIN]TMPSET(JB,$$SET(MAIN,CD))=$G(^[$$^W3MAIN]TMPSET(JB,$$SET(MAIN,CD)))+1 ;$P(@GL@(I),"~",5)
 .Q:'$D(@GL@(I))
 .
 .I $D(@$$^W4GL("P1EZA")@(MAIN)) D  Q
 ..N N S N="" F  S N=$O(@$$^W3GL@("P1EZA")@(MAIN,N)) Q:N=""  D  Q:MAX
 ...S SET=$E(N,2,5) Q:SET=""
 ...I $D(@$$^W4GL("P1SETA")@(SET,CODP)) S MAX=$P($G(@$$^W4GL("P1SETA")@(SET)),"\",2) S:'MAX MAX=1
 ..I $G(^[$$^W3MAIN]TMPSET(JB,$$SET(MAIN,CODP)))'<MAX S OK=0
 .
 .I $D(@$$^W4GL("P1EZT")@(MAIN)) D  Q
 ..S N="" F  S N=$O(@$$^W4GL("P1EZT")@(MAIN,N)) Q:N=""  D  Q:MAX
 ...S SET=$E(N,2,5) Q:SET=""
 ...I $D(@$$^W4GL("P1SETA")@(SET,CODP)) D
 ....N A S A=$G(@$$^W4GL("P1SETA")@(SET))
 ....S MAX=$P(A,"\",2)
 ..I $G(^[$$^W3MAIN]TMPTSF(JB,CODP))'<MAX S OK=0
 ..I $G(^[$$^W3MAIN]TMPSET(JB,$$SET(MAIN,CODP)))'<MAX S OK=0
 ;
 Q OK
 ;
 ;
SET(MAIN,CD) ;
 N OK S OK=0
 I $D(@$$^W4GL("P1EZA")@(MAIN)) D  Q OK
 .N N S N="" F  S N=$O(@$$^W4GL("P1EZA")@(MAIN,N)) Q:N=""  D
 ..N SET S SET=$E(N,2,5) Q:SET=""
 ..I $D(@$$^W4GL("P1SETA")@(SET,CD)) S OK=N
 ;
 I $D(@$$^W4GL("P1EZT")@(MAIN)) D  Q OK
 .N N S N="" F  S N=$O(@$$^W4GL("P1EZT")@(MAIN,N)) Q:N=""  D
 ..N SET S SET=$E(N,2,5) Q:SET=""
 ..I $D(@$$^W4GL("P1SETA")@(SET,CD)) S OK=N
 ;
 Q
