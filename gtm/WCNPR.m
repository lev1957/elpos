WCNPR(DAT) ; [ 12.09.23 18:17 ] [ 07.09.23 14:05 ] [ 30.08.23 19:09 ] 
 N (JB,%ARG,DAT,ORDPR)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(JB)="" W "JB NOT DEFINED !" Q
 I $G(DAT)="" S DAT=+$H
 ;
 S DT=$$^%L1DC(DAT,3)
 S GL=$$^W4GL("WCNPR")
 ;
 S EL=""
 W "<pre style=""font-size:"_$$^W3FSZ(10)_""">",!
 S N="" F  S N=$O(@GL@(DT,N)) Q:N=""  D
 .W "<br>",!
 .I $D(^(N))#2 W $$ST(N_" = "_$G(^(N))_EL),!
 .S N1="" F  S N1=$O(@GL@(DT,N,N1)) Q:N1=""  D
 ..I $D(^(N1))#2 W $$ST(N1_" = "_$G(^(N1))_EL),!
 ..S N2="" F  S N2=$O(@GL@(DT,N,N1,N2)) Q:N2=""  D
 ...I $D(^(N2))#2 W $$ST(N1_" : "_N2_" = "_$G(^(N2))_EL),!
 ...S N3="" F  S N3=$O(@GL@(DT,N,N1,N2,N3)) Q:N3=""  D
 ....I $D(^(N3))#2 W $$ST(N1_" "_N2_" : "_N3_" = "_$G(^(N3))_EL),!
 W "</pre>",!
 Q
 ;
 ; 
ST(TX) ; 
 N TXO
 S TXO=$$RPL^%L1FRM(TX,"<","&lt;") 
 S TXO=$$RPL^%L1FRM(TXO,">","&gt;") 
 Q TXO
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
