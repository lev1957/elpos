W4ZICPR(DAT,ORDPR,GLPR,NMPR) ; [ 16.09.26 09:16 ] [ 06.09.26 12:35 ] [ 10.08.26 16:29 ] 
 N (JB,%ARG,DAT,ORDPR,GLPR,NMPR)
 D ^%L1TS
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(GLPR)="" S GLPR="W4ZICPR"
 I $G(NMPR)="" S NMPR="ZICPROT"
 ;
 I $G(%ARG("SHOW"))=0 Q
 I $G(JB)="" W "JB NOT DEFINED !" Q
 I $G(DAT)="" S DAT=+$H
 ;
 W "<div dir=""LTR"" style=""font-family:Sans-Serif"">",! 
 S DT=$$^%L1DC(DAT,3)
 W "<p dir="""_$$^%W1DIR_""" style=""text-align:center;font-size:"_$$^W3FSZ(16)_""" >",!
  ;;S ^AA("W4ZICPR","NMPR")=NMPR
  W $$^%W1DICT(NMPR,$ZD(DT,"DD.MM.YY"))
 W "</p>",! 
 S IND0=""
 S GL=$$^W4GL(GLPR)
 S N="" F  S N=$O(@GL@(DT,N)) Q:N=""  I N D
 .S IND="" F  S IND=$O(@GL@(DT,N,IND)) Q:IND=""  D
 ..I $G(ORDPR),$$PRORD($G(^(IND)))'=ORDPR Q
 ..I IND'=IND0 S IND0=IND W "<br>",!
 ..I $D(@GL@(DT,N,IND))#2 W IND_" = "_$$RKV(^(IND))_"<br>",!
 ..S N1="" F  S N1=$O(@GL@(DT,N,IND,N1)) Q:N1=""  D
 ...I $D(^(N1))#2 W N1_" = "_$$RKV($G(^(N1)))_"<br>",!
 ...S N2="" F  S N2=$O(@GL@(DT,N,IND,N1,N2)) Q:N2=""  D
 ....I $D(^(N2))#2 W N1_" : "_N2_" = "_$$RKV($G(^(N2)))_"<br>",!
 W "</div>",!
 Q
 ;
 ;
RKV(VL) ; 
 N L,R  
 I VL["<>" S VL=$P(VL,"<>")
 S L=$P(VL,":") 
 S R=$P(VL,":",2,200) 
 D
 .;;I L["reason",R'[$C(215) S VL=L_":"_$$H2U^%L1FRM($$INVH^%L1FRM($TR(R,TSS,TS0))) Q
 .I R[$C(215) S VL=L_":"_$$H2U^%L1FRM($$U2D^%L1CNV(R)) Q
 .I R["\u" D
 ..N I,VL1 S VL1="" F I=1:1:$L(VL,"""") D
 ...N W S W=$P(VL,"""",I)
 ...I W["\u" S W=$$H2U^%L1FRM($$U2H^%L1CNV(W))
 ...S VL1=VL1_$S(W="":"",'(I#2):W,1:""""_W_"""")
 ..S VL=VL1
 ;
 Q VL  
 ;
 ;
PRORD(ST) ;
 Q $P(ST,"<>",2) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
