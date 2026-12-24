W4EZH(STAM) ; [ 08.11.13 13:29 ] [ 22.04.13 15:45 ] [ 07.04.13 09:45 ]
 Q $$^W4GL("P1EZH")
 ;
KV(STAM) ;
 Q $$^W4GL("P1EZHK")
 ;
NP(CD) ;
 I $G(CD)="" Q ""
 Q $G(@$$^W4GL("P1EZH")@(CD))
 ;
NPKV(CD) ;
 I $G(CD)="" Q ""
 N SUG S SUG=$$SUG^W4P(CD) I SUG="" Q ""
 Q $G(@$$^W4GL("P1EZHK")@(SUG))
 ;
D(CD) ;
 N OK S OK=0
 I $G(CD)="" Q ""
 N GLH S GLH=$$^W4GL("P1EZH")_"(CD)"
 I $D(@GLH)>9 D  Q OK-$S($G(@GLH)="NO":.5,1:0)
 .I $$DH(GLH) S OK=1 Q
 .S OK=0
 N SUG S SUG=$$SUG^W4P(CD) I SUG="" Q 0
 S GLH=$$^W4GL("P1EZHK")_"(SUG)"
 I $D(@GLH)>9 D  Q OK-$S($G(@GLH)="NO":.5,1:0)
 .I $$DH(GLH) S OK=2 Q
 .S OK=0
 Q OK
 ;
DH(GLH) ;
 N OK S OK=0
 N N S N="" F  S N=$O(@GLH@(N)) Q:N=""  I $D(@$$^W4GL("P1CODH")@(N)) S OK=1 Q
 Q OK
 ;
MUST(CD) ;
 I '$$D(CD) Q 0
 I $G(@$$^W4GL("P1EZH")@(CD))="NO" Q 0
 I $G(@$$^W4GL("P1EZH")@(CD))'="NO",$$D(CD)=1 Q 1
 I $$D(CD)'=2 Q 0
 N SUG S SUG=$$SUG^W4P(CD) I SUG="" Q 0
 Q $$MUSTGR(SUG)
 ;
MUSTGR(SUG) ;
 I $G(SUG)="" Q 0
 I $D(@$$^W4GL("P1EZHK")@(SUG))<10 Q 0
 I $G(@$$^W4GL("P1EZHK")@(SUG))="NO" Q 0
 Q 2
