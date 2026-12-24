W4MZSMPR(DAT) ; [ 19.08.25 02:15 ] [ 05.08.25 03:53 ] [ 04.08.25 15:00 ] 
 N (JB,%ARG,DAT,ORDPR,GLPR,NMPR)
 D ^%L1TS
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S GLPR="W4MZSM"
 S NMPR="MZSMPROT"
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
 .W "<br><br><b>Time : "_$ZD(DT_","_N,"24:60")_"</b>",!
 .W "<br>",!
 .S N1="" F  S N1=$O(@GL@(DT,N,N1)) Q:N1=""  D
 ..I $D(^(N1))#2 W N1_" = "_$$RKV($G(^(N1)))_"<br>",!
 ..S N2="" F  S N2=$O(@GL@(DT,N,N1,N2)) Q:N2=""  D
 ...N A S A=$G(^(N2))
 ...I $D(^(N2))#2 W N1_" : "_N2_" = "_$$RKV(A)_"<br>",!
 ...I N2="order_id" D
 .... N ORD,DV
 .... I A["~" S DV=$P(A,"~",3),MLZ=$P(A,"~",4),ODEF=$P(A,"~",5),TIP=$P(A,"~",6),NOM=$P(A,"~",7),HZM=$P(A,"~")
 .... I HZM>1 W " ----- order : "_HZM_"<br>",!
 .... W " ----- device : "_DV_"<br>",!
 .... W " ----- worker : "_$P(MLZ,";",2)_"<br>",!
 .... W " ----- change : "_ODEF_"<br>" 
 ...
 ...S N3="" F  S N3=$O(@GL@(DT,N,N1,N2,N3)) Q:N3=""  D
 ....I $D(^(N3))#2 W N1_" "_N2_" : "_N3_" = "_$$RKV($G(^(N3)))_"<br>",!
 W "</div>",!
 Q
 ;
 ;
RKV(VL) ; 
 N L,R  
 S L=$P(VL,":") 
 S R=$P(VL,":",2,200) 
 D
 .I L["name",R'[$C(215) S VL=L_":"_$$H2U^%L1FRM($$INVH^%L1FRM($TR(R,TSS,TS0))) Q
 .I R[$C(215) S VL=L_":"_$$H2U^%L1FRM($$INVH^%L1FRM($$U2D^%L1CNV(R))) Q
 .I R["\u" D
 ..N I,VL1 S VL1="" F I=1:1:$L(VL,"""") D
 ...N W S W=$P(VL,"""",I)
 ...I W["\u" S W=$$H2U^%L1FRM($$U2H^%L1CNV(W))
 ...S VL1=VL1_$S(W="":"",'(I#2):W,1:""""_W_"""")
 ..S VL=VL1
 ;
 Q VL  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
