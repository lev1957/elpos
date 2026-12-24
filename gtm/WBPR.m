WBPR(DAT,ORDPR) ; [ 12.09.23 18:19 ] [ 04.09.23 12:47 ] [ 30.08.23 19:09 ] 
 N (JB,%ARG,DAT,ORDPR) D ^%L1C
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(JB)="" W "JB NOT DEFINED !" Q
 I $G(DAT)="" S DAT=+$H
 ;
 S DT=$$^%L1DC(DAT,3)
 S GL=$$^W4GL("WBGP")
 S EL=""
 ;
 W "<pre style=""font-size:"_$$^W3FSZ(10)_""">",!
 S N="" F  S N=$O(@GL@(DT,N)) Q:N=""  D
 .S NOM="" F  S NOM=$O(@GL@(DT,N,NOM)) Q:NOM=""  D
 ..S A=$G(^(NOM))
 ..S ORD=$P(A,"\",2)
 ..S ORD=$$SPA^%L1FRM(ORD)
 ..I $G(ORDPR),ORD'=ORDPR Q
 ..W N_" "_NOM_" : "_A_EL,!
 ..S N1="" F  S N1=$O(@GL@(DT,N,NOM,N1)) Q:N1=""  D
 ...I $D(^(N1))#2 W N1_" = "_$G(^(N1))_EL,!
 ...S N2="" F  S N2=$O(@GL@(DT,N,NOM,N1,N2)) Q:N2=""  D
 ....I $D(^(N2))#2 W N1_" : "_N2_" = "_$G(^(N2))_EL,!
 ....S N3="" F  S N3=$O(@GL@(DT,N,NOM,N1,N2,N3)) Q:N3=""  D
 .....I $D(^(N3))#2 W N1_" "_N2_" : "_N3_" = "_$$RKV(^(N3))_EL,!
 W "</pre>",!
 Q
 ;
RKV(B) ; 
 S B=$$RPL^%L1FRM(B,"<","&lt;") 
 S B=$$RPL^%L1FRM(B,">","&gt;") 
 Q B
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
