B1GDATA(GL,ZAPR) ; [ 26.05.15 13:45 ] [ 07.12.14 17:50 ] [
 N (GL,ZAPR) S VL=""
 S MYDVN=$$^%L3MYDVN,UR=1
 ;
 F I=1:1 Q:'$D(@GL@(I))  D  Q:$L(VL)
 .S A=$G(^(I))
 .S TXT=$P(A,":",$L(A,":"))
 .S TXT=$$SPA^%L1FRM(TXT)
 .I $$SPA^%L1FRM(ZAPR)=TXT S VL=$$SPA^%L1FRM($P(A,":",1,$L(A,":")-1))
 Q VL
