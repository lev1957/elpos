W4RSTGPW(DAT,GLPR,NMPR) ; [ 27.04.26 19:35 ] [ 05.08.25 04:22 ] [ 15.06.25 15:28 ] 
 N (JB,%ARG,DAT,GLPR,NMPR)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
 I $G(GLPR)="" S GLPR="W4RSTGPW"
 I $G(NMPR)="" S NMPR="RSTGPW"
 ;
 I $G(%ARG("SHOW"))=0 Q
 I $G(JB)="" W "JB NOT DEFINED !" Q
 I $G(DAT)="" S DAT=+$H
 ;
 W "<div dir=""LTR"" style=""font-family:Sans-Serif"">",! 
 S DT=$$^%L1DC(DAT,3)
 W "<p style=""text-align:center;font-size:"_$$^W3FSZ(16)_""" >",!
  W $$^%W1DICT(NMPR,$ZD(DT,"DD.MM.YY"))
 W "</p>",! 
 
 S GL=$$^W4GL(GLPR)
 S N="" F  S N=$O(@GL@(DT,N)) Q:N=""  D
 .S PRB=0
 .S A=$G(^(N)),A1=$P(A,"\"),A2=$P(A,"\",2)
 .I A["""number""" D
 ..W "<br><br>"_$TR($J("",40)," ","-")_"<br>",! ;;_$$NBSP^%L1FRM(5)_$ZD(A2,"DD.MM.YY 24:60")_"<br>",!
 .I $E(A,1,3)="CMD" W "<br>",!
 .I $E(A,1,4)="TIME" W "<hr><b>",! S PRB=1
 .
 .W $$RKV(A1) W:PRB "</b><br>" W "<br>",!
 W "</div>",!
 Q
 ;
 ; 
RKV(VL) ; 
 N OK S OK=0
 D
 .I VL[$C(215) S OK=1 Q
 .N J F J=1:1:$L(VL) I $A(VL,J)>223 S OK=2
 ;
 N L0 S L0=""
 I VL?1U.U1" "1":".E S L0=$P(VL,":"),VL=$P(VL,":",2,200)
 ;
 I OK=1 D
 .N L,R
 .S L=$P(VL,":"),R=$P(VL,":",2,200)
 .S R=$P(R,"\")
 .;;S R=$$INVH^%L1FRM($TR(R,TS1,TS0))  
 .;;S R=$$H2U^%L1FRM(R)
 .S R=$$H2U^%L1FRM($$INVH^%L1FRM($$U2D^%L1CNV(R)))
 .S VL=L_":"_R
 ;
 I OK=2 D
 .N L,R
 .S L=$P(VL,":"),R=$P(VL,":",2,200)
 .S R=$P(R,"\")
 .S R=$$INVH^%L1FRM($TR(R,TS1,TS0))  
 .S R=$$H2U^%L1FRM(R)
 .S VL=L_":"_R
 ;
 I $L(L0) S VL=L0_" : "_VL
 Q VL 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
