W4SNDOUT(JB,METRH,ADTRH,REP) ; [ 20.12.18 19:31 ] [ 03.07.17 14:27 ] [ 03.05.17 14:32 ] 
 N (JB,%ARG,%REM,METRH,ADTRH,REP)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 D PUT^%W1PRM("W4SNDOUT",0)
 D ^W4IN
 K @$$^W4MAIN("TREPK")
 K @$$^W4MAIN("TREP")
 K @$$VRM
 ;
 S PRTN=$$^%W1JB
 ;
 S MIUN(1)=1
 S MIUN(2)=6
 S MIUN(3)=7
 S MIUN(4)=2
 S MIUN(5)=3
 S MIUN(6)=4
 S MIUN(7)=8
 S MIUN(8)=5
 ;
 S SIK(1)=0
 S SIK(2)=0
 S SIK(3)=0
 S SIK(4)=1
 S SIK(5)=0
 S SIK(6)=0
 S SIK(7)=0
 S SIK(8)=0
 ;
 I $$REP D
 .S SIK(1)=1
 .S SIK(2)=1
 .S SIK(3)=1
 .S SIK(4)=1
 .S SIK(5)=1
 .S SIK(6)=1
 .S SIK=1
 ;
 S CT(1)=0
 S CT(2)=0
 S CT(3)=0
 S CT(4)=1
 S CT(5)=1
 S CT(6)=2
 S CT(7)=0
 S CT(8)=0
 ;
 S MAXMIUN=8
 S %REPN="W4SNOU"
 S @$$^%W1GLPRM@("REPN")=%REPN
 ;
 S %L1PC("FLD")="MRK*TRH1*SHAA*SUGS*DEP*SUGP*PAR*HZM*x1*x2"
 ;
 ;
 I '$$REP D
 .S %L1PC("SIK")="0*0"
 .S %W1PCP("EXP")=""
 ;
 I $$REP D
 .S %L1PC("SIK")="1*1"
 .S %L1PC("SIK0")="1*1*1*1*1*1"
 ;
 S GLOB1="^|M|VRM"
 S GLOB2="^|M|VRM(PRTN,DT,SHAA,SUGL,HZM,PAR)"
 S COLG=2
 S COLGM=2
 S SIKUM=""
 S ONLYSIK=0
 ;
 S MEDATH=$$^%L1DC(METRH,3)
 S ADDATH=$$^%L1DC(ADTRH,3)
 ;
 S MEMRK=1
 S ADMRK=1
 S MESHAA=""
 S ADSHAA=99
 S MESUGS=""
 S ADSUGS=""
 S MEDEP=""
 S ADDEP=""
 S MESUGP=""
 S ADSUGP=""
 S MEPAR=-10
 S @$$^%W1GLPRM@("VAL","MEPAR")=MEPAR
 S ADPAR=99999999
 S @$$^%W1GLPRM@("VAL","ADPAR")=ADPAR
 S MEHZM=""
 S ADHZM=9999999
 S MESUGL=""
 S ADSUGL=999999
 ;
 S METRH1=20_$$^%L1DC(MEDATH,2)
 S @$$^%W1GLPRM@("VAL","METRH1")=METRH1
 S ADTRH1=20_$$^%L1DC(ADDATH,2)
 S @$$^%W1GLPRM@("VAL","ADTRH1")=ADTRH1
 ;
 D ^%W1PCP
 ;
 ;"סניף","שם סניף","סוג לקוח","תאור סוג לקוח","מחלקה","שם מחלקה","קבוצת פריטים"
 ;"yם קבוצת פריטים","הזמנה","YYYYMMDD","לשעה","מס' פריט","תאור פריט","כמות","סכום",
 ;
 ;"0","","1","","1","בשר","3","סלטים","45168","20150611","13","29","סלט קיסר עם עוy"
 ;"1","50"
 ;
 S SIK=0
 S %W1PCEX("NOHD")=""
 S %W1PCEX("NOHD1")=""
 S %W1PCEX("DLM")="*"
 ;
 D ^%W1PCEX(%REPN,0) ; --> FLCSV
 ;
 S HST="RSD"
 S SHVA=$E($G(@$$^W4PRM@("ASH","MASOF")),1,7)
 ;
 S FLCSV1=$P(FLCSV,"/",1,$L(FLCSV,"/")-1)
 S FLCSV1=FLCSV1_"/OI_"_HST_"_"_SHVA_"_"_ADTRH1
 ;
 ;;S ^DEBLEV("SNDOUT","FLCSV1")=FLCSV1
 ;
 I '$$REP D
 .ZSY "mv "_FLCSV_" "_FLCSV1
 .D TV^%L1FTP($G(ADR),FLCSV1)
 .S @$$^W4GL("W4SNDOUT")@(+$H,$P($H,",",2))=$ZSY
 ;
END D PUT^%W1PRM("W4SNDOUT",1) Q
 ;
 ;
HZM ;
 N DT,KF
 S %SCRN=HZSCR D GA^W4SCREF(HZSCR,$$^W4ORD_"(HZM)")
 S PSL=""
 ;
 I $D(@$$^W4ORD@(HZM,"TM")) D
 .S %L1SCREF("N")=2,%L1SCREF("S")=$G(^(HZM,"TM")) D ^W4SCREF
 ;
 I $$^W4MSL(NMB) D
 .S SUGL=+$$SUGL^W4L(NMB)
 .S SHAA=+$P(SHAA,":",1,2)
 ;
 I $$^W4MSD(NMB) D
 .S SHAA=+$P(ZMANK,"  ",2)
 .;;S SUGL=+$$SUGL^W4L(LKHN)
 .S SUGL=$S($L($G(LKHN))>3:+$$SUGL^W4L(LKHN),1:0)
 ;
 I SUGL<MESUGL!(SUGL>ADSUGL) S OK=0 Q
 ;
 N SHAA1 S SHAA1=SHAA
 I $$^W4SHAAZ,SHAA1<$$SHAAZ^W4PRM S SHAA1=SHAA+24
 I SHAA1<MESHAA!(SHAA1'<ADSHAA) S OK=0 Q
 Q
 ;
 ;
TRH K @$$VRM
 N STN,CDN,HD ;
 F DT=MEDATH:1:ADDATH S HZM=MEHZM-1 F  S HZM=$O(@$$^W4REF@(DT,HZM)) Q:HZM=""  Q:HZM>ADHZM  I $D(@$$^W4ORD@(HZM)) D
 .S OK=1 D HZM Q:OK'=1
 .S KF=1 ;; D KFHZM^W4SNOU1(HZM)
 .N I,HNHP F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 ..N PARIT,CAMP,STP,STT S STP=^(I)
 ..S PARIT=$P(STP,"\"),CAMP=$P(STP,"\",5)
 ..I $E(PARIT)'?1N Q
 ..I PARIT<MEPAR!(PARIT>ADPAR) Q
 ..D CR1(STP,I)
 ..N N S N="" F  S N=$O(@$$^W4ORD@(HZM,I,N)) Q:N=""  S STT=$G(^(N)) D
 ...I $D(^(N))<10 D  Q
 ....Q:N<MEPAR!(N>ADPAR)
 ....N COL S COL=$P(STT,"\",3)
 ....N SUGPZ S SUGPZ=$$SUG^W4PIZZA($P(STP,"\",3))
 ....I SUGPZ,'COL,$P(STT,"\",2,7)["\+\" S COL=$L(STT,"+\")-1*CAMP
 ....D CR2(N,COL,COL*$P(STT,"\",2),$P(STT,"\"))
 ...
 ...N N1,STT1 S N1="" F  S N1=$O(@$$^W4ORD@(HZM,I,N,N1)) Q:N1=""  S STT1=$G(^(N1)) D
 ....N COL S COL=$P(STT1,"\",3)
 ....N MH S MH=$P(STT1,"\",7)
 ....N NM
 ....I $L($P(STT1,"\")) D  Q
 .....S NM=$P(STT1,"\",2)
 .....D CR2($P(STT1,"\"),COL,COL*MH,NM)
 ....I $P(STT1,"\",4)="" Q
 ....S NM=$P(STT1,"\",5)
 ....D CR2($P(STT1,"\",4),COL,COL*MH,NM)
 .
 .I $G(HNH) S @$$VRM@(DT,SHAA,SUGL,HZM,-1)=1_"*"_-HNH_"*zillk dgpd"
 .I $G(DMSH) S @$$VRM@(DT,SHAA,SUGL,HZM,-2)=1_"*"_DMSH_"*zexiy inc"
 ;
 S %L1PC("CONTINUE")=""
 Q
 ;
 ;
DT S TRH=$$^%L1DC(DT,1),MRK=$$^%L1MRK
 S MRK1=$G(@$$^W4PL@("ESEK",1))
 S TRH1=20_$P(TRH,".",3)_$P(TRH,".",2)_$P(TRH,".",1)
 Q
 ;
HZM1 N NMB S NMB=$$NMB^W4HZMST(HZM) Q:NMB=""  Q:$$^W4MSL(NMB)
 S SUGS=+$$SUGL^W4L(NMB)
 I SUGS<MESUGS!(SUGS>ADSUGS) S OK=0 Q
 Q
 ;
PAR S x1=$P($G(@GLOB),"*")
 S x2=$P($G(@GLOB),"*",2)
 S PAR1=$$SHEM^W4P(PAR)
 S SUGP=$$SUG^W4P(PAR) I SUGP<MESUGP!(SUGP>ADSUGP) S OK=0 Q
 S SUGP1=$G(@$$^W4GL("PARSUG")@(+SUGP))
 S DEP=$$DEP^W4P(PAR) I DEP<MEDEP!(DEP>ADDEP) S OK=0 Q
 S DEP1=$$DEP1^W4P(PAR)
 Q
 ;
VRM(STAM) ;
 Q $$^W4MAIN("VRM")
 ;
CR1(A,I) ;
 N CDN,STN,HNP S STN=$G(@$$^W4ORD@(HZM,I+1))
 S CDN=$P(STN,"\"),HNP=0
 I $E(CDN)="-",CDN["%" S HNP=$P(STN,"\",7)
 ;
 N B,PAR,N,N1 S PAR=$P(A,"\"),PAR1=$P(A,"\",3) D PRI
 S B=$G(@$$VRM@(DT,SHAA,SUGL,HZM,PAR))
 S @$$VRM@(DT,SHAA,SUGL,HZM,PAR)=$P(B,"*")+$P(A,"\",5)_"*"_($P(B,"*",2)+$P(A,"\",7)-$P(A,"\",6)+HNP)_"*"_PAR1
 Q
 ;
CR2(PAR,C,S,PAR1) ;
 N N,N1
 D PRI
 N B S B=$G(@$$VRM@(DT,SHAA,SUGL,HZM,PAR))
 S @$$VRM@(DT,SHAA,SUGL,HZM,PAR)=($P(B,"*")+C)_"*"_($P(B,"*",2)+S)_"*"_PAR1
 Q
 ;
PRI N I F I="SHAA","PAR","SUGL" D
 .I $G(@I)="" S @I=" - "
 .I $G(@I)["*" S @I=$TR(@I,"*","X")
 Q
 ;
REP(STAM) ; 
 Q $G(REP)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
