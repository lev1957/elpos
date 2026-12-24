W4PWRPR(DAT,ORDPR,GLPR,NMPR) ; [ 05.08.25 02:54 ] [ 04.08.25 14:35 ] [ 19.09.24 12:24 ] 
 N (JB,%ARG,DAT,ORDPR,GLPR,NMPR)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(GLPR)="" S GLPR="W4PWRCMD"
 I $G(NMPR)="" S NMPR="PWRLNKPROT"
 ;
 I $G(%ARG("SHOW"))=0 Q
 I $G(JB)="" W "JB NOT DEFINED !" Q
 I $G(DAT)="" S DAT=+$H
 ;
 W "<div dir=""LTR"" style=""font-family:Sans-Serif"">",! 
 S DT=$$^%L1DC(DAT,3)
 W "<p dir="""_$$^%W1DIR_""" style=""text-align:center;font-size:"_$$^W3FSZ(16)_""" >",!
  W $$^%W1DICT(NMPR,$ZD(DT,"DD.MM.YY"))
 W "</p>",! 
 
 S GL=$$^W4GL(GLPR)
 S N="" F  S N=$O(@GL@(DT,N)) Q:N=""  D
 .S A=$G(^(N))
 .I A'="" W "<br>"_A_"<br>",!
 .S N1="" F  S N1=$O(@GL@(DT,N,N1)) Q:N1=""  D
 ..S A=$G(^(N1))
 ..I A'="" W N1_" = "_$$RKV(A)_"<br>",!
 ..W "<br>",!
 ..S N2="" F  S N2=$O(@GL@(DT,N,N1,N2)) Q:N2=""  D
 ...S A=$G(^(N2)) 
 ...I $D(^(N2))#2 W N1_" : "_N2_" = "_$$RKV(A)_"<br>",!
 ...S N3="" F  S N3=$O(@GL@(DT,N,N1,N2,N3)) Q:N3=""  D
 ....S A1=$G(^(N3))
 ....I $D(^(N3))#2 W N1_","_N2_" : "_N3_" = "_$$RKV(N3)_"<br>",!
 W "</div>",!
 Q
 ;
 ;
RKV(VL) ; 
 S VL=$$U2D^%L1CNV(VL)
 N L,R S L=$P(VL,":"),R=$P(VL,":",2,20)
 I L["City"!(L["Address")!(L["Koma") D
 .S VL=L_":"_$$H2U^%L1FRM($$INVH^%L1FRM(R))
 Q VL 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
