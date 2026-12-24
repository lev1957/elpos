W4PRHZ(%REPN) ; [ 12.01.25 08:51 ] [ 31.12.24 12:48 ] [ 09.01.24 12:12 ] 
 N (JB,%ARG,%REM,%REPN)
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 Q:$G(%REPN)=""
 D ^W4IN K %L1PC S SHL=""
 ;
 K %L1PC
 S %REPN("HZSCR")=HZSCR
 S %REPN("MISHL")=MISHL
 I $D(SHL) S %REPN("SHL")=SHL
 I %REPN="PROT" S %REPN("PAROTH")=1
 S %REPN("TRH","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 S @$$^%W1GLREP@("MIUN","PROG")="TRH^W4PRHZ"
 D PUT^%W1PRM("HRFREP","w4prhz.jsp?JB="_JB_"&REPN="_%REPN)
 Q
 ;
TRH
 D ^%W1PCVRM K @VRM
 S MEDATH=$$^%L1DC(METRH,3)
 S ADDATH=$$^%L1DC(ADTRH,3)
 ;
 F DT=MEDATH:1:ADDATH S HZM=MEHZM-1 D
 .F  S HZM=$O(@$$^W4REF@(DT,HZM)) Q:HZM=""  Q:HZM>ADHZM  I $D(@$$^W4ORD@(HZM)) D
 ..D CRPAR(HZM)
 ;
 S %L1PC("CONTINUE")=""
 Q
 ;
 ;
CR1(A) ;
 N B,PAR S PAR=$P(A,"\"),PAR1=$P(A,"\",3) D PRI
 S B=$G(@VRM@(DT,SHAA,HZM,PAR))
 S @VRM@(DT,SHAA,HZM,PAR)=$P(B,"*")+$P(A,"\",5)_"*"_($P(B,"*",2)+$P(A,"\",7)-$P(A,"\",6))_"*"_PAR1_"*"_($P(B,"*",4)+HN)
 Q
 ;
CR2(PAR,C,S,PAR1,HNT) ;
 D PRI
 N B S B=$G(@VRM@(DT,SHAA,HZM,PAR))
 S @VRM@(DT,SHAA,HZM,PAR)=$P(B,"*")+C_"*"_($P(B,"*",2)+S)_"*"_PAR1_"*"_HNT
 Q
 ;
PRI N I F I="DT","SHAA","HZM","PAR" D
 .I $G(@I)="" S @I=" - "
 .I $G(@I)["*" S @I=$TR(@I,"*","X")
 Q
 ;
HZM ;
 N SHAA
 S %SCRN=HZSCR D GA^W4SCREF(HZSCR,$$^W4ORD_"("_HZM_")")
 I $$^W4MSL(NMB) D
 .S SHAA=$P(SHAA,":",1,2)
 ;
 I $$^W4MSD(NMB) D
 .S SHAA=$P(ZMANK,"  ",2)
 .S TRH=DATK
 ;
 I SHAA="" S SHAA="-"
 ;
 S SHAA1=SHAA I $$^W4SHAAZ,SHAA1<$$SHAAZ^W4PRM S SHAA1=SHAA+24
 I SHAA1<MESHAA1!(SHAA1'<ADSHAA1) S OK=0 Q
 S SHAA1=+SHAA_"-"_(SHAA+1)
 Q
 ;
 ;
PAR ;
 I $G(MEPAR)=0,$G(ADPAR)=0,PAR'=0 S OK=0 Q
 I $G(MEPAR),PAR<MEPAR S OK=0 Q
 I $G(ADPAR),PAR>ADPAR S OK=0 Q
 S SUGP=$$SUG^W4P(PAR)
 I $G(MESUGP),SUGP<MESUGP S OK=0 Q
 I $G(ADSUGP),SUGP>ADSUGP S OK=0 Q
 S SUGP1=$$SUG1^W4P(PAR)
 ;
 S x1=$P($G(@GLOB),"*")
 S x2=$P($G(@GLOB),"*",2)
 I $G(PAROTH) S x3=x1*$$MH^W4P(PAR) G PAR1
 S x3=$P($G(@GLOB),"*",4)
 S x4=x2-x3
PAR1 S PAR1=$$SHEM^W4P(PAR)
 Q
 ;
INIT ;
 D ^%W1ARG
 S %REPN=$G(%ARG("REPN"))
 D ^W3CSS,INIT^%W1PC
 D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))
 I $$GETP^%W1PRM("REPBACK")="" D PUT^%W1PRM("REPBACK","w4dp.jsp?JB="+$G(JB))
 Q
 ;
 ;
CRPAR(HZM) ;
 I $$I^W4PIZUL(HZM) Q  ; -- 06/03/23
 I $$DEL^W4DEL(HZM) Q
 I $$^W4HZMH(HZM),'$G(%ARG("BIDS")) Q
 ;
 S OK=1 D HZM Q:OK'=1
 N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .N PARIT,CAMP,STP,STT,AH
 .S STP=^(I),PARIT=$P(STP,"\"),CAMP=$P(STP,"\",5),SUM=$P(STP,"\",7)
 .S STP1=$G(^(I+1))
 .S HN=0,AH=0 I $$^W4AHP(STP1) S AH=$$AH^W4AHP(STP1),HN=SUM*AH*.01
 .I $G(PAROTH),'$$^W4OTH($P(STP,"\",8)) Q
 .Q:$E(PARIT)=":"  I PARIT'<MEPAR,PARIT'>ADPAR D CR1(STP)
 .
 .I '$G(PAROTH) N N S N="" F  S N=$O(@$$^W4ORD@(HZM,I,N)) Q:N=""  S STT=$G(^(N)) D
 ..I $D(^(N))<10 D  Q
 ...I N<MEPAR!(N>ADPAR) Q
 ...N COLT S COLT=+$P(STT,"\",3)
 ...N MHT S MHT=+$P(STT,"\",2)
 ...N NMT S NMT=$P(STT,"\")
 ...N SUMT S SUMT=COLT*MHT,HNT=SUMT*AH*.01
 ...D CR2(N,COLT,SUMT,NMT,HNT)
 ..
 ..N N2 S N2="" F  S N2=$O(@$$^W4ORD@(HZM,I,N,N2)) Q:N2=""  S STT=$G(^(N2)) D
 ...N CDT S CDT=$P(STT,"\")
 ...I CDT D  Q
 ....I CDT<MEPAR!(CDT>ADPAR) Q
 ....N COLT S COLT=+$P(STT,"\",3)
 ....N MHT S MHT=+$P(STT,"\",7)
 ....N NMT S NMT=$P(STT,"\",2)
 ....N SUMT S SUMT=COLT*MHT,HNT=SUMT*AH*.01
 ....D CR2(CDT,COLT,SUMT,NMT,HNT)
 ...
 ...S CDT=$P(STT,"\",4)
 ...I CDT<MEPAR!(CDT>ADPAR) Q
 ...N COLT S COLT=+$P(STT,"\",3)
 ...N MHT S MHT=+$P(STT,"\",7)
 ...N NMT S NMT=$P(STT,"\",5)
 ...N SUMT S SUMT=COLT*MHT,HNT=SUMT*AH*.01
 ...D CR2(CDT,COLT,SUMT,NMT,HNT)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
