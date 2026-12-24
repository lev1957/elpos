W4CLKVW ; [ 17.06.26 10:53 ] [ 02.02.26 20:35 ] [ 02.07.25 14:06 ] 
 N (JB,%ARG,%REM)
 D VW^W4SCASK($G(%ARG("VP")),$G(%ARG("VZ")))
 Q
 ;
WRKNMB ;
 D NOZERO^W4SCASK Q:$D(%SC("ER"))
 N VL1,VL2
 I $$ASKWAITERNUMBER^W4PRM,$L(VL)>7 D  G WRKNMB1
 .S VL1=$$DECROV^W4HZGMLZ(VL)
 ;
 S VL1=$TR($J(VL,5)," ",0)
WRKNMB1 S VL2=$$^W4NAME(VL1)
 ;
 I VL2="" D  Q
 .S %SC("ER")=1
 .S %SC("ER","MSG")="WORKERNUMBERISWRONG"
 ;
 I VL1?1N.N,'$$GET1^W4LEVPR(VL1,"PAIL") D  Q
 .S %SC("ER")=1
 .S %SC("ER","MSG")="WORKERNUMBERNOTINUSE"
 ;
 S VL=VL1
 D PUT^W4TMPANS(VP,"WORKERNAME",VL2)
 Q
 ;
SETTIME(STAM) ;
 N COD,IO,FILE,HR,CIO
 S COD=$$GET^W4TMPANS("CLK","WORKERNUMBER")
 S IO=+$$GET^W4TMPANS("CLK","ENTRANCEOREXIT?")
 I 'COD Q "0;WORKERNUMBERISWRONG"
 I IO'=1,IO'=2 Q "0;NOTENTRANCENOTEXIT"
 S CIO="?"
 I IO=1 S CIO="I"
 I IO=2 S CIO="O"
 ;
 N JOMH S JOMH=$$GET1^W4LEVPR(COD,"JOMH")
 I $TR(JOMH,"./","")'?6N S JOMH=""
 I CIO="I",$$PAPJ^W4PRM,'JOMH D  G CMGR
 .S ER="BIRTHDATEMUSTBEFILLED"
 ;
 D FILE
 S ER=""
 ;
 N NOENTER S NOENTER=$$NOENTER^W4AUTOUT(COD)
 I $$AUTOUT^W4PRM,CIO="I",NOENTER D  G CMGR
 .S ER=$P(NOENTER,";",2)
 ;
 I '$G(@$$^W4PRM@("LEV","IOBDK")) G Z2
 ;
 I $D(@FILE@(COD,"CIO"))#2,^("CIO")=CIO D  G CMGR
 .I CIO="I" S ER="WORKERISPRESENTYET" Q
 .I CIO="O" S ER="WORKERISNOTPRESENT" Q
 ;
 I CIO="O",'($D(@FILE@(COD,"CIO"))#2) D  G CMGR
 .S ER="WORKERISNOTPRESENT" Q
Z2 I CIO="O",$G(@FILE@(COD,"CIO"))="I" S HR=$$HR(COD) I HR>15,$G(@$$^W4PRM@("LEV","IOBDK"))=2 D  G CMGR
 .S ER="WORKERISPRESENTTOOMUCHTIME"
 ;
 Q $$SETTM(COD,CIO)
 ;
 ;;
 ;
SETTM(COD,CIO,NOBDK) ;
 N H S H=$H
 I COD["^" S H=$P(COD,"^",2),COD=$P(COD,"^")
 ;
 I H?2N1":"2N!(H?1N1":"2N) D
 .N H1 S H1=+$H
 .N H2 S H2=H*3600+($P(H,":",2)*60)
 .I H2>(12*3600),$P($H,",",2)<($$SHAAZ^W4PRM*3600) S H1=H1-1
 .S H=H1_","_H2
 ;
 N OK S OK=1
 ;
 I '$G(NOBDK),$G(@$$^W4PRM@("SLHOV")),'$$GETP^%W1PRM("SETTM"),$$OV2SL(COD),CIO="O",$$ITRASL(COD)>1 D  G CMGR
 .S ER="WORKEROWESMANY;"_$$^W4NAME(COD)
 ;
 I '$G(NOBDK),$G(@$$^W4PRM@("OPNORDS")),CIO="O",$$OPNORDS(COD)>.9 D  G CMGR
 .S ER="WORKEROWEOPNORDS;"_$$^W4NAME(COD)
 ;
 N HAFSAKA,HR
 D FILE
 ;
 N DAT S DAT=$$^%L1DC($$^%L1DC(H,1),2)
 N TMO S TMO=$P(H,",",2)
 N MSG S MSG=""
 S HAFSAKA=$$HAFSAKA(COD)
 S HR=$$HR(COD_"^"_H)
 ;
 I HAFSAKA,CIO="O",$$MINHR(COD),HR'<$$MINHR(COD) D
 .S TMO=TMO-(HAFSAKA*60)
 .S MSG="HAFSAKA;"_HAFSAKA
 ;
 S @FILE@(COD,DAT,TMO)=CIO
 I $G(SGOVD) S @FILE@(COD,DAT,TMO,"SGOVD")=SGOVD
 S @FILE@(COD,"CIO")=CIO
 ;
 D ^%S3GLSV(FILE_"("""_COD_""","""_DAT_""","""_TMO_""")",$$^W4FGIB)
 D ^%S3GLSV(FILE_"("""_COD_""",""CIO"")",$$^W4FGIB)
 ;
 S %TIM=$ZD(H,"24:60")
 S GLBPC=$$^W4PC_"(PRINT)"
 D PC
 I CIO="I" D
 .S MSG="WORKERIN;"_%TIM_";"_$$NAME(COD)
 I CIO="O" D
 .S MSG="WORKEROUT;"_%TIM_";"_$$NAME(COD)
 ;
 N SL,RES
 S SL=$$^W4COUR(COD,$G(KVZ))
 ;;S ^AA("W4CLKVW=SETTM","COD")=COD
 ;;S ^AA("W4CLKVW=SETTM","SL")=SL
 I $$TEAV^W4PRM,SL S RES=$$SNDCLK2TV(COD,CIO)
 ;
 Q OK_";"_MSG
 ;
CMGR Q "0;"_ER
 ;
FILE S FILE=$$^W4GL("FILE")
 Q
 ;
 ;
PC ;
 Q:$G(@$$^W4PRM@("NOPC"))
 I $G(H)="" S H=$H
 I COD["^" S H=$P(COD,"^",2),COD=$P(COD,"^")
 I $G(H)="" S H=$H
 S GLBPC=$$^W4PC_"(PRINT)"
 D ^%L1TS S SM=1
 N %MDP D ^W4MDPPC
 I PRINT'>0,$G(@$$^W4PRM@("MDPSHAON")) S PRINT=@$$^W4PRM@("MDPSHAON")
 Q:'$G(PRINT)  Q:'$D(%MDP)  ;;Q:$D(PRNOPC)
 ;
 S COD=$TR($J(COD,5)," ",0)
 S TXT=$TR($J("",19)," ","*") D S1 S TXT="" D S1
 S TXT=$$HBR^%L1FRM($$NAME(COD),17) D S1 S TXT="" D S1
 ;
 I CIO="I" D
 .S TXT=$J("",5)_"COME IN qpkp" D S1 S TXT="" D S1
 .S TXT="   "_$$^%L1DC(DAT,1)_" "_%TIM D S1 S TXT="" D S1
 ;
 I CIO="O" D
 .N TIMIN,DATIN,REF,DAT1,DAT2,TIM1,TIM2
 .S REF=$$HR(COD_"^"_H,1)
 .S DATIN=$$^%L1IND(REF,2)
 .S TIMIN=$$^%L1IND(REF,3)
 .S TXT=$J("",5)_"COME IN qpkp" D S1 S TXT="" D S1
 .N DAT1,DAT2
 .S DAT1=$$^%L1DC(DATIN,1)
 .S DAT2=$$^%L1DC(DAT,1)
 .S TIM1=$$T^%L1TIME(TIMIN)
 .S TIM2=%TIM
 .S TXT="   "_DAT1_" "_TIM1 D S1 S TXT="" D S1
 .S TXT=$J("",10)_"OUT `vi" D S1 S TXT="" D S1
 .S TXT="   "_DAT2_" "_TIM2 D S1 S TXT="" D S1
 .N COMPUT,SUM,SUMT,DATS,HAFSAKA
 .S DATS=DAT I $P(H,",",2)<45000 S DATS=$$^%L1DC($$^%L1DC(DAT,4)-1,2)
 .;;S SUMT=$$CLOCK(COD,DATS,DAT),HAFSAKA=$P(SUMT,"\",2)
 .S SUMT=$$CLOCK(COD,DAT2,TIM2,DAT1,TIM1),HAFSAKA=$P(SUMT,"\",2)
 .S SUMT=$P(SUMT,"\")
 .I HAFSAKA D
 ..S TXT="zewc "_HAFSAKA_" dwqtd onf" D S1 S TXT="" D S1
 .
 .I $G(@$$^W4PRM@("PCWORK")) D
 ..I SUMT>20 Q
 ..S TXT="   zery "_SUMT_" car" D S1 S TXT="" D S1
 ..N SUMT1 S SUMT1=+SUMT_"."_$P($J($P(SUMT,":",2)/60,2,2),".",2)
 ..S TXT=" ( zery "_SUMT1_" )" D S1 S TXT="" D S1 
 ;
 S TXT=$TR($J("",19)," ","*") D S1 S TXT="" D S1
 D ^W4CUT(PRINT,%MDP("CUT"))
 Q
 ;
S1 S TXT=%MDP("B")_TXT_%MDP("N")
 I $$L^%L1FRM($$SPA^%L1FRM(TXT),%MDP("B"),%MDP("N"))>40,%MDP("GWPC")'>40 D
 .S TXT=$$RPL^%L1FRM($$SPA^%L1FRM(TXT),%MDP("B"),"")
 S:$D(TXT("R")) TXT=%MDP("R")_TXT_%MDP("RL")
S11 N PCN,ST
 L +@GLBPC:1
 S PCN=$ZP(@GLBPC@(999999))+1
 S ST=$J("",SM)_$TR(TXT,TS0,TSS)
 S @GLBPC@(PCN)=ST
 L -@GLBPC
ES11 K TXT
 Q
 ;
HAFSAKA(COD) ;
 Q $G(@$$^W4PRM@("LEV","REST"))
 ;
MINHR(COD)
 Q +$G(@$$^W4PRM@("LEV","HRMIN"))
 ;
NAME(COD) ;
 Q $$^W4NAME(COD)
 ;
HR(COD,PR) ;
 N FILE D FILE
 N H S H=$H
 I COD["^" S H=$P(H,"^",2),COD=$P(COD,"^")
 N N,OK,NN
 S NN="" S OK=0,HR=0
 S N=FILE_"(COD)"
 F  S N=$Q(@N) Q:N=""  Q:$$^%L1IND(N,1)'=COD  I @N="I" I $E($$^%L1IND(N,2)) S NN=N
 ;
 I $G(PR) Q NN
 Q:NN="" HR
 S HR=(H*86400+$P(H,",",2))-($$^%L1DC($$^%L1IND(NN,2),4)*86400+$$^%L1IND(NN,3))\3600
 Q HR
 ;
 ;;CLOCK(COD,DAT1,DAT2) ;
 ;; N (JB,%ARG,%REM,COD,DAT1,DAT2,FLSLR)
 ;; Q $$^W4LEVTIM(COD,DAT1,DAT2)
 
CLOCK(COD,DAT2,TIM2,DAT1,TIM1)
 N (JB,COD,DAT1,TIM1,DAT2,TIM2)
 S DT1=$$^%L1DC(DAT1,3)
 S TM1=TIM1*3600+($P(TIM1,":",2)*60)
 S DT2=$$^%L1DC(DAT2,3)
 S TM2=TIM2*3600+($P(TIM2,":",2)*60)
 ; 
 S DIF=(DT2*24*3600)+TM2-(DT1*24*3600+TM1)
 S HFS=$$HAFSAKA^W4CLKVW(COD),PRHFS=0
 S MINS=$$MINHR^W4CLKVW(COD) S:'MINS MINS=8
 I HFS,DIF'<(MINS*3600) D
 .S DIF=DIF-(HFS*60),PRHFS=1
 I 'PRHFS S HFS=0
 Q $$T^%L1TIME(DIF)_"\"_HFS
 ;
CLOCKMIN(COD,DAT1,DAT2) ;
 N TIM
 S TIM=$$CLOCK(COD,DAT1,DAT2)
 Q TIM*60+$P(TIM,":",2)
 ;
OV2SL(COD) ;
 I '$G(COD) Q ""
 N NM,NM1 S NM=$$^W4NAME(COD) I NM="" Q 0
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("P1SL")@(N)) Q:N=""  D  Q:OK
 .S NM1=$G(^(N))
 .I $P($G(^(N,1)),"\")=COD S OK=N Q
 .I $$SPA^%L1FRM(NM)=$$SPA^%L1FRM(NM1) S OK=N
 Q OK
 ;
SL2OV(SL) ;
 I '$G(SL) Q ""
 N OV 
 S OV=$P($G(@$$^W4GL("P1SL")@(SL,1)),"\")
 I OV Q OV
 N NM,NM1 S NM=$G(@$$^W4GL("P1SL")@(SL)) I NM="" Q 0
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GNAME@(N)) Q:N=""  D  Q:OK
 .S NM1=$G(^(N,1))
 .I $$SPA^%L1FRM(NM)=$$SPA^%L1FRM(NM1) S OK=N
 Q OK
 ;
ITRASL(COD) ;
 N P1DZ S P1DZ=$$^W4DZ
 N ITRA S ITRA=0
 N MZM S MZM=0
 N SL,PSL S SL=$$OV2SL(COD) I 'SL Q 0
 ;
 N N S N="" F  S N=$O(@$$^W4REF@(P1DZ,N)) Q:N=""  D
 .S PSL=$$PSL^W4HZMST(N) Q:'PSL  Q:PSL'=SL
 .I $$ITRA^W4HZMST(N) S ^AA("W4CLKVW-ITRASL",N,"ITRA")=$$ITRA^W4HZMST(N)
 .S ITRA=ITRA+$$ITRA^W4HZMST(N)
 .S MZM=MZM+$$MZM^W4HZMST(N)
 ;
 I ITRA Q ITRA
 ;
 N RZN S RZN=MZM-$G(@$$^W4GL("W4SLHFK")@(P1DZ,SL))
 Q RZN
 ;
 ;
OPNORDS(COD) ;
 N P1DZ S P1DZ=$$^W4DZ
 N ITRA S ITRA=0
 ;
 N N S N="" F  S N=$O(@$$^W4REF@(P1DZ,N)) Q:N=""  D
 .I $$MKBL^W4HZMST(N)'=COD Q
 .S ITRA=ITRA+$$ITRA^W4HZMST(N)
 ;
 Q ITRA
 ;
 ;
SNDCLK2TV(OV,CIO)
 N (JB,%ARG,%REM,OV,CIO) D ^%L1TS
 S TEL=$$GET1^W4LEVPR(OV,"TEL")
 I $E(TEL)=0 S TEL="972"_$E(TEL,2,20)
 S TEL=$TR(TEL,"-","")
 S IND="SLCLK"
 ;
 S FILE=$$DIR_"tvclk"_$$DT_"_"_OV_"_"_JB
 I $$EXIST^%L1ZOS(FILE) C FILE:(DELETE)
 ;
 S STAT=$S(CIO="I":"in",CIO="O":"out",1:"")
 I STAT="" Q -1
 ;
 O FILE:(REWIND:NEWVERSION):2
 U FILE
  W "{",! 
  W """name"": """_$$HB^W4TVORD($$^W4NAME(OV))_""",",!
  W """clock_status"": """_STAT_""",",!
  W """phone"": """_TEL_"""",!
  W "}",!
 C FILE
 ;
 N FILECLOCK S FILECLOCK=FILE_".json"
 ZSY "iconv -c -f cp862 -t utf-8 "_FILE_" -o "_FILECLOCK
 ;
 D PROTCONT(FILE,IND)
 ;
 S TOKEN=$G(@$$^W4PRM@("TEAV","TOKEN"))
 S CONNECT=$G(@$$^W4PRM@("TEAV","CONNECT"))
 ;
 S URL=$G(@$$^W4PRM@("TEAV","URLCLK"))
 S URL=URL_"?token="_TOKEN_"&connection="_CONNECT
 ; 
 S AUTH="Authorization: Bearer "_TOKEN
 S HD="Content-Type: application/json"
 S FLOU=$P(FILE,".")_".ou"
 ;
 S ST="curl "
 S ST=ST_" -H """_HD_""" -L -X POST -s -m 40 '"_URL_"'"
 S ST=ST_" -d@"_FILECLOCK
 S ST=ST_" > "_FLOU
 ;
 S FLCMD=$P(FILE,".")_".cmd"
 ;
 O FLCMD:(NEWVERSION:REWIND) U FLCMD
  W ST
 C FLCMD
 ;
 N H S H=$$DT
 S NP=$O(@$$^W4GL("W4TVPR")@(H,99999),-1)+1
 S @$$^W4GL("W4TVPR")@(H,NP,IND)=OV_" \ "_$ZD($H,"DD.MM.YY 24:60")_" "_$TR($J("",30)," ","-")
 S @$$^W4GL("W4TVPR")@(H,NP,IND,"A-ST")=ST
 ;
 S CMD="/bin/sh "_FLCMD
 S @$$^W4GL("W4TVPR")@(H,NP,IND,"CMD")=CMD
 ZSY CMD
 S @$$^W4GL("W4TVPR")@(H,NP,IND,"CMD-ZSY")=$ZSY
 I $ZSY Q $ZSY_"CMD"
 ;
 ZSY "rm -f "_FLCMD
 ;
 ;------------------- RESPONSE ---------------
 C FLOU
 O FLOU:(REWIND:READONLY)
 U FLOU
  R A
 C FLOU
 ;
 S NP=$O(@$$^W4GL("W4TVPR")@(H,99999),-1)+1
 S @$$^W4GL("W4TVPR")@(H,NP,IND,"RESP")=A
 ;
 S STAT=$P($P(A,"""status"":",2),",")
 S ERR=+$P($P(A,"""error_code"":",2),",")
  ;
 S RES=$S(STAT="true"&'ERR:"OK",ERR:ERR,1:"NOK")
 Q RES
 ;
 ;
DIR() Q $$DIR^W4TVORD
DT() Q $$DT^W4TVORD
 ;
PROTCONT(FILE,IND) ;
 D PROTCONT^W4LEVPR(FILE,IND)
 Q 
 ;
MAXOVD()
 N KAMOVD,MAXOVD
 S MAXOVD=$G(@$$^W4PRM@("MAXOVD")) I 'MAXOVD Q 0
 S KAMOVD=$$KAMOVD
 I KAMOVD'<MAXOVD Q "1;MAXOVD;"_MAXOVD
 Q 0
 ;
KAMOVD() 
 N K,OV,LAST,DTL D FILE
 S K=0
 S OV="" F  S OV=$O(@FILE@(OV)) Q:OV=""  D
 .I OV'?5N Q
 .I $G(@FILE@(OV,"CIO"))'="I" Q
 .S LAST=$O(@FILE@(OV,999999),-1) Q:'LAST  Q:LAST'?6N
 .S DTL=$$^%L1DC(LAST,4)
 .I DTL<($H-1) Q
 .S K=K+1
 Q K
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
