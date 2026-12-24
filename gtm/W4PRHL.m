W4PRHL(%REPN) ; [ 08.06.26 16:34 ] [ 02.06.22 14:19 ] [ 06.03.22 16:35 ] 
 N (JB,%ARG,%REM,%REPN)
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 D ^W4IN K %L1PC S SHL=""
 ;
 K %L1PC
 S %REPN("HZSCR")=HZSCR
 S %REPN("MISHL")=MISHL
 I $D(SHL) S %REPN("SHL")=SHL
 S %REPN("TRH","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 S @$$^%W1GLREP@("MIUN","PROG")="TRH^W4PRHL"
 D PUT^%W1PRM("HRFREP","w4prhl.jsp?JB="_JB_"&REPN="_%REPN)
 Q
 ;
 ;
TRH
 S PRASR=$$GET^%W1PRM("PRASR")
 D ^%W1PCVRM K @VRM
 S MEDATH=$$^%L1DC(METRH,3)
 S ADDATH=$$^%L1DC(ADTRH,3)
 D KF K @KF
 N KF1
 F DT=MEDATH:1:ADDATH S HZM=MEHZM-1 D
 .;;W !,$ZD(DT,"DD.MM.YY"),! ; ***
 .F  S HZM=$O(@$$^W4REF@(DT,HZM)) Q:HZM=""  Q:HZM>ADHZM  I $D(@$$^W4ORD@(HZM)) D
 ..I $$^W4HZMH(HZM) Q
 ..I $$I^W4PIZUL(HZM) Q
 ..
 ..S OK=1 D SETLK(HZM) Q:OK'=1
 ..;;W !?5,"HZM="_HZM ; ***
 ..S TS=$$TSHL^W4HZMST(HZM)
 ..S KF1=1,SUM=0
 ..N N S N="" F  S N=$O(@$$^W4ORD@(HZM,N)) Q:N=""  I N D
 ...S SUM=SUM+$P($G(^(N)),"\",7) 
 ..I TS S KF1=$J(TS/SUM,5,5)
 ..
 ..N I S I="" F  S I=$O(@$$^W4ORD@(HZM,I)) Q:I=""  I I D
 ...;;W !?10,I ; ***
 ...N PARIT,CAMP,STP,STT
 ...S STP=^(I),PARIT=$P(STP,"\"),CAMP=$P(STP,"\",5),SUM=$P(STP,"\",7)
 ...S STP1=$G(^(I+1))
 ...S HN=0 I $$^W4AHP(STP1) S HN=SUM*$$AH^W4AHP(STP1)*.01
 ...Q:$E(PARIT)=":"
 ...D CR1(HZM,DT,STP)
 ...
 ...N N S N="" F  S N=$O(@$$^W4ORD@(HZM,I,N)) Q:N=""  S STT=$G(^(N)) D
 ....;;W !?15,"N="_N ; ***
 ....N COL S COL=+$P(STT,"\",3)
 ....I $D(@$$^W4ORD@(HZM,I,N))<10 D  Q
 .....D CR2(HZM,DT,N,COL,COL*$P(STT,"\",2),$P(STT,"\"))
 ....N N2 S N2="" F  S N2=$O(@$$^W4ORD@(HZM,I,N,N2)) Q:N2=""  S STT2=$G(^(N2)) D
 .....N CD2 S CD2=$P(STT2,"\")
 .....N MHT2,NMT2
 .....S MHT2=$P(STT2,"\",7)
 .....S COL2=$P(STT2,"\",3)
 .....S NMT2=$P(STT2,"\",2)
 .....I CD2 D CR2(HZM,DT,CD2,COL2,COL2*MHT2,NMT2) Q
 .....S CD2=$P(STT2,"\",4)
 .....S NMT2=$P(STT2,"\",5)
 .....I CD2 D CR2(HZM,DT,CD2,COL2,COL2*MHT2,NMT2) Q
 ;
 ;
 S %L1PC("CONTINUE")=""
 Q
 ;
 ;
CR1(HZM,DT,A) ;
 N B,PAR S PAR=$P(A,"\"),PAR1=$P(A,"\",3) Q:PAR=""
 N COL S COL=$P(A,"\",5)
 I $G(MEPAR),PAR<MEPAR Q
 I $G(ADPAR),PAR>ADPAR Q
 ;
 N LKHN S LKHN="" F  S LKHN=$O(@KF@(HZM,LKHN)) Q:LKHN=""  D
 .N SUGL S SUGL=$$SUGL^W4L(LKHN)
 .I $G(MESUGL),SUGL<MESUGL Q
 .I $G(ADSUGL),SUGL>ADSUGL Q
 .
 .S COL=$J(COL*@KF@(HZM,LKHN),1,1)
 .N SUM S SUM=$J(($P(A,"\",7)-$P(A,"\",6))*@KF@(HZM,LKHN),2,2)*KF1
 .N HN1 S HN1=$J(HN*@KF@(HZM,LKHN),2,2)
 .D PRI
 .N LKHR S LKHR=$G(@$$^W4GL("P1EZL")@(LKHN))
 .N LKH
 .S LKH=LKHN
 .I LKHR,$$PRMAIN S LKH=LKHR
 .I $G(MELKHN),LKH<MELKHN Q
 .I $G(ADLKHN),LKH>ADLKHN Q
 .D PRI
 .S B=$G(@VRM@(SUGL,LKH,DT,HZM,PAR))
 .S @VRM@(SUGL,LKH,DT,HZM,PAR)=$P(B,"*")+COL_"*"_($P(B,"*",2)+SUM)_"*"_PAR1_"*"_($P(B,"*",4)+HN1)
 Q
 ;
 ;
CR2(HZM,DT,PAR,C,S,PAR1) ;
 I $G(S) S S=S*KF1
 I $G(MEPAR),PAR<MEPAR Q
 I $G(ADPAR),PAR>ADPAR Q
 ;
 N LKHN S LKHN="" F  S LKHN=$O(@KF@(HZM,LKHN)) Q:LKHN=""  D
 .N SUGL S SUGL=$$SUGL^W4L(LKHN)
 .I $G(MESUGL),SUGL<MESUGL Q
 .I $G(ADSUGL),SUGL>ADSUGL Q
 .S COL=$J(C*$G(@KF@(HZM,LKHN)),3,3)
 .N LKHR S LKHR=$G(@$$^W4GL("P1EZL")@(LKHN))
 .N LKH S LKH=LKHN
 .I LKHR,$$PRMAIN S LKH=LKHR
 .I $G(MELKHN),LKH<MELKHN Q
 .I $G(ADLKHN),LKH>ADLKHN Q
 .D PRI
 .N B S B=$G(@VRM@(SUGL,LKH,DT,HZM,PAR))
 .S @VRM@(SUGL,LKH,DT,HZM,PAR)=$P(B,"*")+COL_"*"_($P(B,"*",2)+S)_"*"_PAR1
 Q
 ;
 ;
PRI N I F I="SUGL","LKH","DT","HZM","PAR" D
 .I $G(@I)="" S @I=" - "
 .I $G(@I)["*" S @I=$TR(@I,"*","X")
 Q
 ;
 ;
SETLK(HZM) ;
 N TS
 S TS=$$TSHL^W4HZMST(HZM)
 S OK=1
 N L,MLK,LK
 S LKHN=$$LKHN^W4HZMST(HZM) I 'LKHN,'$D(@$$^W4ORD@(HZM,"CB","ASR")) S OK=0 Q
 I $G(PRASR),'$D(@$$^W4ORD@(HZM,"CB","ASR")) S OK=0 Q
 ; 
 I $D(@$$^W4ORD@(HZM,"CB","ASR")) D  Q
 .S L="" F  S L=$O(@$$^W4ORD@(HZM,"CB","ASR",L)) Q:L=""  I L D
 ..S LK=$P($G(@$$^W4ORD@(HZM,"CB","ASR",L)),"*") Q:LK=""
 ..S MLK(LK)=$G(MLK(LK))+$P($G(^(L)),"*",4)
 .
 .I '$G(PRASR) D
 ..S LK=$$LKHN^W4HZMST(HZM) Q:'LK
 ..S MLK(LK)=$G(MLK(LK))+$$SHUL^W4HZMST(HZM)-$$TIP^W4HZMST(HZM)
 .
 .I TS S LK="" F  S LK=$O(MLK(LK)) Q:LK=""  S @KF@(HZM,LK)=MLK(LK)/TS
 ;
 S LKHN=$$LKHN^W4HZMST(HZM) I 'LKHN S OK=0 Q
 S @KF@(HZM,LKHN)=1
 Q
 ;
 ;
PAR S x1=$P($G(@GLOB),"*")
 S x2=$P($G(@GLOB),"*",2)
 I $G(PAROTH) S x3=x1*$$MH^W4P(PAR) G PAR1
 S x3=$P($G(@GLOB),"*",4)
 S x4=x2-x3
PAR1 S PAR1=$$SHEM^W4P(PAR)
 Q
 ;
KF ;
 S KF=$$^W4MAIN("TMPKF")
 Q
 ;
INIT ; 
 D ^%W1ARG
 S %REPN=$G(%ARG("REPN")) D ^W3CSS,INIT^%W1PC
 D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 D KILL^%W1PRM("REPDAYS"),KILL^%W1PRM("PRASR"),KILL^%W1PRM("PRMAIN")
 D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))
 D:$G(%ARG("PRASR"))?1N PUT^%W1PRM("PRASR",%ARG("PRASR"))
 D:$G(%ARG("PRMAIN"))?1N PUT^%W1PRM("PRMAIN",%ARG("PRMAIN"))
 Q 
 ;
PRMAIN() 
 Q +$$GETP^%W1PRM("PRMAIN") 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
