WBGDATA(GL,ZAPR) ; [ 26.05.15 13:46 ] [ 07.12.14 17:50 ] [
 N (JB,%ARG,%REM,GL,ZAPR) S VL=""
 S MYDVN=$$^W4MYDVN,UR=1
 ;
 F I=1:1 Q:'$D(@GL@(I))  D  Q:$L(VL)
 .S A=$G(^(I))
 .S TXT=$P(A,":",$L(A,":"))
 .S TXT=$$SPA^%L1FRM(TXT)
 .I $$SPA^%L1FRM(ZAPR)=TXT S VL=$$SPA^%L1FRM($P(A,":",1,$L(A,":")-1))
 Q VL
