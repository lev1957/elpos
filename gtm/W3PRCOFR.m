W3PRCOFR(HZ,GL) ; [ 26.01.17 12:00 ] [ 24.01.17 10:09 ] [ 31.08.13 17:05 ] 
 N JB,OK S JB=HZ
 N I,A,CD S OK=0
 I $G(GL)="T" S GL=$$^W3TMPORD G CYC
 I $G(GL)="" S GL=$$^W3ORD
 I '$D(@GL@(HZ)),$D(@$$^W3TMPORD@(HZ)) S GL=$$^W3TMPORD
CYC ;
 F I=1:1 Q:'$D(@GL@(HZ,I))  D  Q:OK
 .S A=$G(^(I)) Q:A=""
 .S CD=$P(A,"~",2) Q:CD=""
 .I CD=$$HZMH2^W3PRM S OK=2 Q
 .I CD=$$HZMH^W3PRM S OK=1
 Q OK
 ;
HZMH(JB) ;
 I $G(%ARG("HZMH")) Q 1
 Q $$W3PRCOFR(JB,"T")
 ;
INIT(JB) ;
 N CD S CD=$$HZMH^W3PRM Q:'CD
 S @$$^W3TMPORD@(JB,1)="0~"_CD_"~"_$$SHEM^W3P(CD)_"~0~1"
 Q
 ;
