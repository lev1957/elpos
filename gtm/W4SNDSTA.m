W4SNDSTA(JB,DT) ; [ 06.07.26 14:37 ] [ 17.06.26 10:51 ] [ 16.02.26 14:49 ] 
 N (NOMTB,JB,%ARG,%REM,DT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$D(JB) S JB=$$^%W1SsID
 ;
 D ^W4IN
TV ; 
 S MYDVN=$$^W4MYDVN
 D DEFGL
 ;
 S FILEINS=$$INDBS^W3ASKPTH
 ;
 S URLS=$$OU^W3ASKURL_"w3ansstat.jsp"
 ;
 S PRM="MSD="_$G(@$$^W4PRM@("WEB","MSD"))_"&PSW="_$G(@$$^W4PRM@("WEB","PSW"))
 S MSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I MSDR="" S MSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 S PRM=PRM_"&MSDR="_MSDR
 ;
 S FDBS=""
 ;
 D ^W4LEVSPR
 ;
 S TMPREP=$$^W4MAIN("TMPREP")
 S N="",I=0,TM=0 F  S N=$O(@TMPREP@("G",N)) Q:N=""  D
 .S A=$G(^(N)),I=I+1
 .S TM=TM+$$MIN($P(A,"\",5))
 ;
 S TIMEPREP=$$TIMEPREP(P1DZ)
 ;
 K MT
 K QNORD,QNORDS,SSUM,SSUMS,SSOAD,SSOADS
 S (QNORD,QNORDS,SSUM,SSUMS,SSOAD,SSOADS)=0,(AVRG,AVRGS,SAVRG)=""
 ;
 S (QNSP,TMSP,QNSP0,QNSP17,TMSP17,QNSP30,TMSP30,QNRD5,TMRD5,SINGLE,SDLV)=0
 ;
 S HZ="" F  S HZ=$O(@P1H@(DT,HZ)) Q:HZ=""  D FRM(HZ)
 S TIMEPREP=$$TIMEPREP(DT)
 ; 
 S FIRSTHZ=$O(@P1H@(DT,"")),FIRSTTIME=""
 I FIRSTHZ S FIRSTTIME=$P($G(@$$^W4ORD@(FIRSTHZ)),"~",4)
 ;       1       2        3             4                  5
 S FDBS=DT_"~"_$H_"~"_QNORD_"~"_$G(QNORD("D"))_"~"_$G(QNORD("R"))
 ;                 6           7                 8
 S FDBS=FDBS_"~"_SSUM_"~"_$G(SSUM("D"))_"~"_$G(SSUM("R"))
 ;                 9            10                 11             12
 S FDBS=FDBS_"~"_SSOAD_"~"_$G(SSOAD("D"))_"~"_$G(SSOAD("R"))_"~"_AVRG
 ;                 13             14                 15
 S FDBS=FDBS_"~"_QNORDS_"~"_$G(QNORDS("D"))_"~"_$G(QNORDS("R"))
 ;                16           17                  18
 S FDBS=FDBS_"~"_SSUMS_"~"_$G(SSUMS("D"))_"~"_$G(SSUMS("R"))
 ;                 19            20                  21              22
 S FDBS=FDBS_"~"_SSOADS_"~"_$G(SSOADS("D"))_"~"_$G(SSOADS("R"))_"~"_AVRGS
 ;                23       24    25       26
 S FDBS=FDBS_"~"_SAVRG_"~"_I_"~"_TM_"~"_FIRSTTIME
 ;
 I $$PAPJ^W4PRM D
 .K MHZ D ^W4BONTM
 .;                  27              28              29             30
 .S FDBS=FDBS_"~"_$G(MHZ(3))_"~"_$G(MHZ(8))_"~"_$G(MHZ(100))_"~"_$G(MHZA)
 .;                    31               32              33                34
 .S FDBS=FDBS_"~"_$G(MHZM(20))_"~"_$G(MHZM(30))_"~"_$G(MHZM(60))_"~"_$G(MHZM(1000))
 .
 .S HZSG=$P($G(MHZM),"\")
 .S HZOP=$P($G(MHOP),"\",2)
 .S SHL=$P($G(MHZM),"\",3)
 .;                35       36      37
 .S FDBS=FDBS_"~"_HZOP_"~"_HZSG_"~"_SHL
 .
 .S $P(FDBS,"~",40)=TIMEPREP
 .;
 .S $P(FDBS,"~",41)=QNSP
 .S $P(FDBS,"~",42)=TMSP
 .S $P(FDBS,"~",43)=QNSP30
 .S $P(FDBS,"~",44)=TMSP30
 .S $P(FDBS,"~",45)=QNSP17
 .S $P(FDBS,"~",46)=TMSP17
 .S $P(FDBS,"~",47)=QNRD5
 .S $P(FDBS,"~",48)=$G(SINGLE)
 .S $P(FDBS,"~",49)=QNSP0
 .S $P(FDBS,"~",50)=SDLV
 .;
 .N N,J S N="",J=0 F  S N=$O(MT(N)) Q:N=""  D
 ..S J=J+1
 ..S $P(FDBS,"~",55+J)=N_"^"_$G(MT(N,"QR"))_"^"_$G(MT(N,"SR"))_"^"_$G(MT(N,"QD"))_"^"_$G(MT(N,"SD"))
 ;
 S FDBS=FDBS_"~"
 ;
 S FDBS=$$FDB(FDBS)
 S ^AA("W3ASKFDN","FDBS")=FDBS
 ;
 D SEND(FILEINS,URLS,PRM,FDBS)
 ;
 Q
 ;
 ;
DEFGL ;
 S ORD=$$^W4ORD
 S P1H=$$^W4REF
 S P1DEL=$$^W4GL("P1DEL")
 Q
 ;
FDB(FDB) ; 
 Q $$FDB^W3ASKFD1(FDB)
 ;
SEND(FILEIN,URL,PRM,FDB)
 D SEND^W3ASKFD1(FILEIN,URL,PRM,FDB)
 Q 
 ;
 ;
FRM(N) ;
 I $$DEL^W4DEL(N) Q
 I $$DELIS^W4PRM,$$^W4HZMH(N) Q
 I $$DELIS^W4PRM,$$^W4PIZUL(N) Q
 ;
 N TSHL S TSHL=$$TSHL^W4HZMST(N)
 N SOAD S SOAD=$$SOAD^W4HZMST(N)
 N HZMSL,HZMSD
 S HZMSL=$$HZM^W4MSL(N)
 S HZMSD='HZMSL
 ;
 N PRTAW S PRTAW=0
 I $$TAKEAWAY^W4HZMST(N) S PRTAW=1
 ;
 N ST S ST=$$TIME^W4TIMDLV(N)
 ;
 S DIF=$P(ST,"*",5)
 N SND S SND=$P(ST,"*")
 N RDTM S RDTM=$P(ST,"*",2)
 N DLVTIM S DLVTIM=$P(ST,"*",4)
 N PCTIME S PCTIME=$P(ST,"*",6)
 ;
 I PCTIME,$G(DT),PCTIME'<DT D
 .N SHAA S SHAA=+$$T^%L1TIME(PCTIME)
 .I PCTIME'>DT,SHAA<$$SHAAZ^W4PRM Q
 .I SHAA<6 S SHAA=SHAA+24
 .;
 .I $$HZM^W4MSL(N) D
 ..S MT(SHAA,"QD")=$G(MT(SHAA,"QD"))+1
 ..S MT(SHAA,"SD")=$G(MT(SHAA,"SD"))+TSHL
 .;
 .I $$HZM^W4MSD(N) D
 ..S MT(SHAA,"QR")=$G(MT(SHAA,"QR"))+1
 ..S MT(SHAA,"SR")=$G(MT(SHAA,"SR"))+TSHL
 ;
 ;
 I SND,'PRTAW D
 .S QNSP=QNSP+1
 .S TMSP=TMSP+DIF
 .I $G(@$$^W4ORD@(N,"SINGLE")) S SINGLE=$G(SINGLE)+1
 .
 .I SND,'DIF S QNSP0=QNSP0+1
 .
 .I SND'>17 D
 ..S QNSP17=QNSP17+1
 ..S TMSP17=TMSP17+SND
 .
 .I DIF,DIF'>30 D
 ..S QNSP30=QNSP30+1
 ..S TMSP30=TMSP30+DIF
 .
 .I RDTM,RDTM'>5 D
 ..S QNRD5=QNRD5+1
 ..S TMRD5=TMRD5+RDTM
 ;
 I '$$^W4CLOSE(N) D
 .S QNORD=QNORD+1
 .
 .I HZMSL S QNORD("D")=$G(QNORD("D"))+1
 .I HZMSD S QNORD("R")=$G(QNORD("R"))+1
 .I HZMSL,PRTAW S QNORD("TAW")=$G(QNORD("TAW"))+1
 .S SSUM=SSUM+TSHL
 .I HZMSL S SSUM("D")=$G(SSUM("D"))+TSHL
 .I HZMSD S SSUM("R")=$G(SSUM("R"))+TSHL
 .I HZMSL,PRTAW S SSUM("TAW")=$G(SSUM("TAW"))+TSHL
 .S SSOAD=SSOAD+SOAD
 .I HZMSL S SSOAD("D")=$G(SSOAD("D"))+SOAD
 .I HZMSD S SSOAD("R")=$G(SSOAD("R"))+SOAD
 .I HZMSL,PRTAW S SSOAD("TAW")=$G(SSOAD("TAW"))+SOAD
 .
 .S SDLV=SDLV+DLVTIM
 ;
 I $$^W4CLOSE(N) D
 .S QNORDS=QNORDS+1
 .S SSUMS=SSUMS+TSHL
 .S SSOADS=SSOADS+SOAD
 .I HZMSL S QNORDS("D")=$G(QNORDS("D"))+1
 .I HZMSD S QNORDS("R")=$G(QNORDS("R"))+1
 .I HZMSL S SSUMS("D")=$G(SSUMS("D"))+TSHL
 .I HZMSD S SSUMS("R")=$G(SSUMS("R"))+TSHL
 .I HZMSL S SSOADS("D")=$G(SSOADS("D"))+SOAD
 .I HZMSD S SSOADS("R")=$G(SSOADS("R"))+SOAD
 ;
 I SSOAD S AVRG=$J(SSUM/SSOAD,3,3)
 I SSOADS S AVRGS=$J(SSUMS/SSOADS,3,3)
 I (SSOAD+SSOADS) S SAVRG=$J((SSUM+SSUMS)/(SSOAD+SSOADS),3,3)
 ;
 Q
 ;
 ;
MIN(SHAA) ;
 Q SHAA*60+$P(SHAA,":",2)
 ;
TIMEPREP(DT) ; 
 N D1,D2,TMS,REST S (D1,D2)=DT
 N TMP S TMP=$$^W4MAIN("TMP") K @TMP
 S REST=""
 D FRM^W4TMPREP
 N I,STM S I=0,STM=0,TMS=0
 N N S N="" F  S N=$O(@TMP@(DT,N)) Q:N=""  D
 .N A S A=$G(^(N))
 .S TM=$P(A,"\",4)
 .I TM>0,TM<50 S I=I+1,STM=STM+TM
 I I>0 S TMS=$J(STM/I,2,2)
 Q I_"^"_STM_"^"_TMS
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
