W4QHMK(D1,D2) ; [ 18.07.21 13:27 ] [ 12.04.19 14:02 ] [ 18.09.17 12:50 ] 
 I '$D(D2) S D2=D1
 I $L(D1)>5 S D1=$$^%L1DC(D1,3)
 I $L(D2)>5 S D2=$$^%L1DC(D2,3)
 ;
 N N,DT,I S I=0
 F DT=D1:1:D2 D
 .S N="" F  S N=$O(@$$^W4GL("P1HBI")@(DT,N)) Q:N=""  D
 ..N A S A=$G(@$$^W4GL("P1HB")@(N))
 ..N HZ S HZ=$P(A,"\")
 ..I $G(P1X("SHUL")),$$NMB^W4HZMST(HZ)'=P1X("SHUL") Q
 ..I $G(P1X("PART")),$$POS^W4HZMST(HZ)'=P1X("PART") Q
 ..I N>0,HZ>0,$$TSHL^W4HZMST(HZ) S I=I+1
 Q I
 
 
 
 
