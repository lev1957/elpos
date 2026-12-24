W4DPBIT(%REPN) ; [ 20.02.22 12:49 ] [ 20.12.18 19:26 ] [ 16.12.17 11:31 ] 
 N (JB,%ARG,%REM,%REPN) ; ---- LIFNEY QUERY !!
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 D ^W4IN K %L1PC S SHL=""
 ;
 K %L1PC
 S %REPN("HZSCR")=HZSCR
 S %REPN("MISHL")=MISHL
 S %REPN("TRH","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 S @$$^%W1GLREP@("MIUN","PROG")="TRH^W4DPBIT"
 D PUT^%W1PRM("HRFREP","w4dpbit.jsp?JB="_JB_"&REPN="_%REPN)
 Q
 ;
TRH
 D ^%W1PCVRM K @VRM
 S MEDATH=$$^%L1DC(METRH,3)
 S ADDATH=$$^%L1DC(ADTRH,3)
 ;
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 ;
 F DT=MEDATH:1:ADDATH S HZM=MEHZM-1 D
 .I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) Q
 .F  S HZM=$O(@$$^W4REF@(DT,HZM)) Q:HZM=""  Q:HZM>ADHZM  I $D(@$$^W4ORD@(HZM)) D
 ..S OK=1 D HZM Q:OK'=1
 ..Q:$$SHIHZUR(HZM)
 ..I $G(@$$^W4GL("P1DEL")@(HZM))&($G(^(HZM))'=HZM) Q
 ..Q:$$^W4HZMH(HZM)
 ..Q:$$I^W4PIZUL(HZM)
 ..N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 ...N PARIT,CAMP,STP,STT
 ...S STP=^(I),PARIT=$P(STP,"\"),CAMP=$P(STP,"\",5)
 ...Q:CAMP'<0  Q:$$EXIT($$EX2KITCH^W4HZMST(HZM,I))
 ...I $$AVAR^W4HZMST(HZM,I) Q
 ...I PARIT'<MEPAR,PARIT'>ADPAR D CR1(STP)
 ...
 ...N N S N="" F  S N=$O(@$$^W4ORD@(HZM,I,N)) Q:N=""  S STT=$G(^(N)) D
 ....I N["A-" D  Q
 .....N PAR S PAR=$P(N,"-",3) Q:PAR<MEPAR!(PAR>ADPAR)
 .....D CR2(PAR,$P(STT,"\",2),0)
 ....Q:N<MEPAR!(N>ADPAR)
 ....N COL S COL=+$P(STT,"\",3)
 ....D CR2(N,COL,COL*$P(STT,"\",2))
 ;
 S %L1PC("CONTINUE")=""
 Q
 ;
SHIHZUR(HZM) ;
 N B S B=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\",2)
 I $E(B,$L(B))=">" Q 1
 Q 0
 ;
CR1(A) ;
 N B,PAR S PAR=$P(A,"\") D PRI S B=$G(@VRM@(DT,SHAA,HZM,PAR))
 S @VRM@(DT,SHAA,HZM,PAR)=$P(B,"*")+$P(A,"\",5)_"*"_($P(B,"*",2)+$P(A,"\",7)-$P(A,"\",6))
 Q
 ;
CR2(PAR,C,S) ;
 D PRI
 N B S B=$G(@VRM@(DT,SHAA,HZM,PAR))
 S @VRM@(DT,SHAA,HZM,PAR)=$P(B,"*")+C_"*"_($P(B,"*",2)+S)
 Q
 ;
PRI N I F I="DT","SHAA","HZM","PAR" D
 .I $G(@I)="" S @I=" - "
 .I $G(@I)["*" S @I=$TR(@I,"*","X")
 Q
 ;
HZM ;
 S %SCRN=HZSCR D GA^W4SCREF(HZSCR,$$^W4ORD_"(HZM)")
 S PSL=""
 I $L(NMB)>3 D
 .S SHAA=$P(SHAA,":",1,2)
 I $L(NMB)<4 D
 .S SHAA=$P(ZMANK,"  ",2)
 N SHAA1 S SHAA1=SHAA
 I $$^W4SHAAZ,SHAA<$$SHAAZ^W4PRM S SHAA1=SHAA+24
 I SHAA1<MESHAA!(SHAA1'<ADSHAA) S OK=0 Q
 N STS,I
 Q
 ;
PAR S x1=-$P($G(@GLOB),"*")
 S x2=-$P($G(@GLOB),"*",2)
 Q
 ;
EXIT(EX) ;
 I QUERY["e`vi `l",EX Q 1
 I QUERY["e`vi",QUERY'[" `l",'EX Q 1
 I QUERY["lk",QUERY'["e`vi" Q 0
 Q 0
 
 
 
 
 
