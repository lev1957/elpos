W4SNOU1(JB,METRH,ADTRH,REP) ; [ 19.03.25 17:26 ] [ 06.11.16 15:17 ] [ 24.08.16 13:08 ] 
 N (JB,%ARG,%REM,METRH,ADTRH,REP)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D PUT^%W1PRM("W4SNOU1",0)
 D ^W4IN
 K @$$VRM
 ;
 D IN ; --> MRKSPK,MRKSPK1,ADR,USR,PORT,PSW
 I $G(MRKSPK)="" G END
 ;
 ;
 ;"סניף","שם סניף","סוג לקוח","תאור סוג לקוח","מחלקה","שם מחלקה","קבוצת פריטים"
 ;"yם קבוצת פריטים","הזמנה","YYYYMMDD","לשעה","מס' פריט","תאור פריט","כמות","סכום",
 ;
 ;"0","","1","","1","בשר","3","סלטים","45168","20150611","13","29","סלט קיסר עם עוy"
 ;"1","50"
 ;
 S MEDT=$$^%L1DC(METRH,3)
 S ADDT=$$^%L1DC(ADTRH,3)
 ;
 D GETDATA(MEDT,ADDT) ; ^P1HZ --> VRM
 ;
 S TMP=$$^W4MAIN("TMP")
 S VRM=$$VRM
 ;
 S DLM=","
 S DT="" F  S DT=$O(@VRM@(DT)) Q:DT=""  D  ; VRM --> TMP
 .S I=0 K @TMP
 .S SHAA="" F  S SHAA=$O(@VRM@(DT,SHAA)) Q:SHAA=""  D
 ..S HZM="" F  S HZM=$O(@VRM@(DT,SHAA,HZM)) Q:HZM=""  D
 ...S SUGP="" F  S SUGP=$O(@VRM@(DT,SHAA,HZM,SUGP)) Q:SUGP=""  D
 ....S PAR="" F  S PAR=$O(@VRM@(DT,SHAA,HZM,SUGP,PAR)) Q:PAR=""  D
 .....S A=$G(^(PAR))
 .....S SUGP1=$$SUG1^W4P(PAR)
 .....S PAR1=$$SHEM^W4P(PAR)
 .....S LKHN=$$LKHN^W4HZMST(HZM)
 .....S LKHN1="" I LKHN S LKHN1=$$LKH^W4L(LKHN)
 .....S QN=$P(A,"*")
 .....S SUM=$P(A,"*",2)
 .....S PRC=0 I QN S PRC=$J(SUM/QN,2,2)
 .....S ST=$$RKV(MRKSPK,"N")_DLM_$$RKV(MRKSPK1,"H",15)_DLM
 .....S ST=ST_$$RKV(PAR,"E",10)_DLM_$$RKV(PAR,"E",15)_DLM
 .....S ST=ST_$$RKV(PAR1,"H",15)_DLM_$$RKV(SUGP1,"H",15)_DLM
 .....S ST=ST_$$RKV(QN,"N",2)_DLM_$$RKV(SUM,"N",2)_DLM ; -- *** LEV 14/01/16 WAS PRC
 .....S ST=ST_$$RKV(DT,"D")_DLM_$$RKV(SHAA,"T")_DLM_$TR($J(HZM,15)," ",0)_DLM
 .....S ST=ST_$$RKV(LKHN1,"H",15)_DLM_$$RKV($TR(LKHN,"-",""),"N")
 .....S I=I+1,@TMP@(I)=ST
 .;
 .D  ;  TMP --> FLEX
 ..N I
 ..D FLEX(DT)
 ..D OPEN^%W1FREPX(FLEX)
 ..F I=1:1 Q:'$D(@TMP@(I))  D
 ...U FLEX W $G(^(I)),!
 ..C FLEX
 .
 .K @TMP ;
 .
 .I '$$REP D
 ..D SEND(DT)
 ..N HR S HR=$ZD($H,"24")-1 S:HR<0 HR=23
 ..S @$$^W4GL("W4SNOU1")@(DT,$ZD($H,"DDMMYY"),HR)=$ZSY_"\"_$ZD($H,"DD.MM.YY  24:60")
 ;
END D PUT^%W1PRM("W4SNOU1",1)
 K @$$VRM
 Q
 ;
 ;
KFHZM(HZM) ;
 N DTK,SUM S SUM=0
 S DTK=$$^%L1DC($$DATK^W4HZMST(HZM),3)
 N N S N=""  F  S N=$O(@$$^W4ORD@(HZM,N)) Q:N=""  I N D
 .S SUM=SUM+$P($G(^(N)),"\",7)
 S KF=1
 N TS S TS=$$TSHL^W4HZMST(HZM)
 N TIP S TIP=$$TIP^W4HZMST(HZM)
 I SUM S KF=TS+$S($$^W4TIPPD(DTK):TIP,1:0)/SUM
 Q
 ;
 ;
GETDATA(MEDATH,ADDATH) K @$$VRM
 N HZM
 F DT=MEDATH:1:ADDATH S HZM="" F  S HZM=$O(@$$^W4REF@(DT,HZM)) Q:HZM=""  I $D(@$$^W4ORD@(HZM)) D
 .S OK=1 D KFHZM(HZM) Q:OK'=1
 .N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 ..N PARIT,CAMP,STP,STT S STP=^(I)
 ..S PARIT=$P(STP,"\"),CAMP=$P(STP,"\",5)
 ..Q:$E(PARIT)'?1N  D CR1(STP,I)
 ..N N S N="" F  S N=$O(@$$^W4ORD@(HZM,I,N)) Q:N=""  S STT=$G(^(N)) D
 ...I $D(^(N))<10 D  Q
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
 Q
 ;
 ;
VRM(STAM) ;
 Q $$^W4MAIN("VRM")
 ;
CR1(A,I) ;
 N CDN,STN,HNP S STN=$G(@$$^W4ORD@(HZM,I+1))
 S CDN=$P(STN,"\"),HNP=0
 I $E(CDN)="-",CDN["%" S HNP=$P(STN,"\",7)
 N B,PAR,N,N1,SUGP,SHAA S PAR=$P(A,"\"),PAR1=$P(A,"\",3) D PRI
 S SUGP=+$$SUG^W4P(PAR)
 S SHAA=$$SHAA(HZM)
 D PRI
 S B=$G(@$$VRM@(DT,+SHAA,HZM,SUGP,PAR))
 S @$$VRM@(DT,+SHAA,HZM,SUGP,PAR)=$P(B,"*")+$P(A,"\",5)_"*"_(($P(B,"*",2)+$P(A,"\",7)-$P(A,"\",6)+HNP)*KF)_"*"_PAR1
 Q
 ;
CR2(PAR,C,S,PAR1) ;
 N N,N1
 N SUGP S SUGP=+$$SUG^W4P(PAR)
 D PRI
 N B S B=$G(@$$VRM@(DT,+SHAA,HZM,SUGP,PAR))
 S @$$VRM@(DT,+SHAA,HZM,SUGP,PAR)=($P(B,"*")+C)_"*"_(($P(B,"*",2)+S)*KF)_"*"_PAR1
 Q
 ;
SHAA(HZM) ;
 N SHAA S SHAA=$$SHAA^W4HZMST(HZM)
 I SHAA="" S SHAA=$P($$DATCB^W4HZMST(HZM),"  ",2)
 Q SHAA
 ;
PRI N I F I="SHAA","PAR","SUGP" D
 .I $G(@I)="" S @I=" - "
 .I $G(@I)["*" S @I=$TR(@I,"*","X")
 Q
 ;
RKV(VL,FMT,DL)
 I '$D(TS0)!'$D(TS1) D ^%L1TS
 S VL=$$SPA^%L1FRM(VL)
 ;
 I FMT="D" D
 .I +VL?5N S VL=$ZD(VL,"DD.MM.YY")
 .I VL?.N1".".N1".".N S VL=$TR(VL,".","/")
 .S DD=$TR($J($P(VL,"/"),2)," ",0)
 .S MM=$TR($J($P(VL,"/",2),2)," ",0)
 .S YY=$P(VL,"/",3) I $L(YY)=2 S YY=$S(YY<30:20_YY,1:19_YY)
 .S VL=DD_"/"_MM_"/"_YY
 ;
 I FMT="T" D
 .S VL=$P(VL,":",1,2)
 ;
 I FMT="H" D
 .I $G(DL) S VL=$$HBR^%L1FRM(VL,DL)
 .S VL=$TR($$INVH^%L1FRM(VL),TS0,TS1)
 ;
 I FMT="E" D
 .I $G(DL) S VL=$$ENG^%L1FRM(VL,DL)
 ;
 I FMT="N" D
 .I $G(DL) S VL=$J(VL,1,DL)
 ;
 D
 .I VL?9N.N S VL="'"_VL_"'" Q
 .I $L($TR(VL," ",""))<6,$TR(VL," ","")?1N.N1"-"1N.N S VL="'"_VL_"'" Q
 .S VL=""""_VL_""""
 ;
 Q VL
 ;
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 N VL,RES,I
 S RES=1
 F I="SPK","SPK1","IP","USR","PORT","PSW" D  Q:RES'=1
 .S VL=$G(@I) I VL="" S RES="CODEMUSTBEFILLED;"_I Q
 .I I="SPK1" S VL=$$INVH^%L1FRM(VL)
 .S @$$^W4PRM@("W4SNOU1",I)=VL
 ;
 S @$$^W4PRM@("W4SNOU1")=$G(SNOU1)
 Q RES
 ;
 ;
GETPRM ;
 N I
 S SNOU1=$G(@$$^W4PRM@("W4SNOU1"))
 F I="SPK","SPK1","IP","USR","PORT","PSW" D
 .S @I=$G(@$$^W4PRM@("W4SNOU1",I))
 Q
 ;
REP(STAM) ; 
 Q $G(REP) 
 ;
IN ; ;
 S MRKSPK=$G(@$$^W4PRM@("W4SNOU1","SPK"))
 S MRKSPK1=$G(@$$^W4PRM@("W4SNOU1","SPK1"))
 S ADR=$G(@$$^W4PRM@("W4SNOU1","IP"))
 S USR=$G(@$$^W4PRM@("W4SNOU1","USR"))
 S PORT=$G(@$$^W4PRM@("W4SNOU1","PORT"))
 S PSW=$G(@$$^W4PRM@("W4SNOU1","PSW"))
 Q
 ;
FLEX(DT) ;
 S FLEX=$ZDIR_"1/tmp/"_MRKSPK_"_"_$ZD(DT,"DD")_"_"_$ZD(DT,"MM")_"_20"_$ZD(DT,"YY")_".csv"
 Q
 ;
SEND(DT) ; 
 N FLEX D IN
 D FLEX(DT)
 ZSY "/usr/bin/recode ISO_8859-8..UTF-8 "_FLEX
 D TV1^%L1FTP(FLEX,ADR,USR,PSW,PORT) ;
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
