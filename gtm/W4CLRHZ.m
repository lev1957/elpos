W4CLRHZ(HZM) ; [ 16.02.16 05:20 ] [ 11.02.16 11:51 ] [
 N (JB,%ARG,HZM)
 I $$^W4CLOSE(HZM) Q
 N DTK S DTK=$$^%L1DC($$DATK^W4HZMST(HZM),3)
 I DTK<$$^W4DZ Q
 S N="" F  S N=$O(@$$^W4ORD@(HZM,N)) Q:N=""  I N D
 .S PAR=$P($G(^(N)),"\") Q:PAR=""
 .I PAR["%" Q
 .S N1="" F  S N1=$O(@$$^W4ORD@(HZM,N,N1)) Q:N1=""  I N1 D
 ..S ST=$G(^(N1))
 ..I '$$^W4ISLINK(PAR,N1) K @$$^W4ORD@(HZM,N,N1) Q
 ..S N2="" F  S N2=$O(@$$^W4ORD@(HZM,N,N1,N2)) Q:N2=""  I N2 D
 ...S ST=$G(^(N2)) Q:N2=""
 ....S CDT=$P(ST,"\")
 ....I $L(CDT) D  Q
 .....S PRDEL=0
 .....I '$$^W4ISLINK(PAR,CDT) D  Q
 ......K @$$^W4ORD@(HZM,N,N1,N2) S PRDEL=1
 ....I '$L(CDT),PRDEL K @$$^W4ORD@(HZM,N,N1,N2)
 ;
 D ^W4CALC(HZM)
 Q
 
 
 
 
 
