W4TRCPR(DAT) ; [ 04.01.26 13:43 ] [ 05.08.25 04:11 ] [ 03.07.25 14:37 ] 
 N (JB,%ARG,DAT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
 S GLPR="W4TRCKPR"
 S NMPR="TRCKRPROT"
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
 ;
 S GL=$$^W4GL(GLPR)
 ;
 S ORD=$G(%ARG("ORD"))
 ;
 I ORD D  G END
 .N N,OK,FIRST S OK=0,N="",FIRST=1
CYCORD .F  S N=$O(@GL@(DT,N)) Q:N=""  D  Q:OK
 ..N A S A=$G(@GL@(DT,N,"CMD")) Q:A=""  D
 ...S ORDG=$P($P(A,"fltrccmd",2),"-",3) I ORD=ORDG S OK=N
 .
 .I OK D
 ..N END S END=0
 ..S N=OK-2 I N<0 Q:'FIRST  S N=""
 ..F  S N=$O(@GL@(DT,N)) Q:N=""  D  Q:END
 ...S IND="" F  S IND=$O(@GL@(DT,N,IND)) Q:IND=""  D  Q:END
 ....I IND="SND",N>OK S END=1,FIRST=0 Q
 ....I $D(^(IND))#2 W IND_" = "_$G(^(IND))_"<br>",!
 ....W "<br>",!
 ....S N1="" F  S N1=$O(@GL@(DT,N,IND,N1)) Q:N1=""  D
 .....I $D(^(N1))#2 W IND_" : "_N1_" = "_$$RKV($G(^(N1)))_"<br>",!
 .
 .I OK,N'="" S OK=0 G CYCORD
 ;
 S N="" F  S N=$O(@GL@(DT,N)) Q:N=""  D
 .S IND="" F  S IND=$O(@GL@(DT,N,IND)) Q:IND=""  D
 ..I $D(^(IND))#2 W IND_" = "_$G(^(IND))_"<br>",!
 ..W "<br>",!
 ..S N1="" F  S N1=$O(@GL@(DT,N,IND,N1)) Q:N1=""  D
 ...I $D(^(N1))#2 W IND_" : "_N1_" = "_$$RKV($G(^(N1)))_"<br>",!
 ;
END W "</div>",!
 Q
 ;
 ;
RKV(VL) ; 
 N OK S OK=0
 N J F J=1:1:$L(VL) I $A(VL,J)>223 S OK=1 Q
 I OK D
 .N L,R
 .S L=$P(VL,":"),R=$P(VL,":",2,200)
 .S R=$$H2U^%L1FRM($$INVH^%L1FRM($TR(R,TS1,TS0)))  
 .S VL=L_":"_R
 Q VL 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
