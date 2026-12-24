W1TOT ;                                                    [ 18.05.22 17:03 ] [ 01.09.18 18:55 ] [ 09.05.09 18:26 ] 
 N (%ARG,%REM,JB) N $ZT
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
0 K (%L2MN,JB) D ^P1IN
 S J=0 K MM F I=1:1 S T=$T(MENU+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" zegece zezli`y "
 K ^W1PCPRM(JB)
 D WMN^%W1WEBMN(.MM,.MM1)
 Q
1 ;
 K (P1TOTI,JB,%ARG) D ^%L1C,^P1IN
 S %SCRN=$S($G(^PL("MATB")):"P1TOTMT",$G(^P1PRM("TOTNA")):"P1TOTNA",1:"P1TOT")
 S %SCVA=1 D A^%L1SC K %SCVA
P1 D CA^%L1SC S TIPPS=$$TIPPS("") D P1^%L1SCSAY("TIPPS")
 S DAT1=$TR($$^%L1DC(P1DZ,1),"/","")
 S %FNAME="DAT1",FRST=1,%FNAME("END")="DAT2" D GETF^%L1SC Q:%BS
 S DAT01=$$^%L1DC(DAT1,3),DAT02=$$^%L1DC(DAT2,3)
 D 100
 U 0 W *7,! S %S="l",%SAY="" X %XMSGN W *13 ;;S %GETIN="l" S %GET=" ? mcew aeyig ze`vez bivdl " D N^%L1GET K %GETIN G:$G(%TO)="END" P1
 K SUMMTB
 S (SUMMSD,SUMMSL,SUMDLP,SUMAMSD,SUMAMSL,SUMADLP,SSOAD,SMSH,TIP1,HAVT,CASHD)=0
 I %S="l" F DATT=DAT01:1:DAT02 W "." S DAT=$$^%L1DC(DATT,2) D ^P1SUM
 F DATT=DAT01:1:DAT02 S DAT=$$^%L1DC(DATT,2) D 101
 S CASHD=$$^P1SUMV(DAT01,DAT02)
 D 102
 D A^%L1SC
ZP S %GETIN="",%GET="<ESC> z`vl ,4- xeciyl oikdl ,3- xenyl ,2- zegec zqtcnl ,1- dtew zqtcnl qitcdl" D N^%L1GET G:%TO="END" 1
 I %S=1 S P1TOT=$S(DAT02'=DAT01:$$^%L1DC(DAT02,1)_" - "_$$^%L1DC(DAT01,1),1:$$^%L1DC(DAT02,1)) D ^P1PCTOT K P1TOT G 1
 I %S'=2,%S'=3,%S'=4,%S'=97 W *7 G ZP
 K %L1SCPC
 S %L1SCPC(92)=MSDAMSL
 S %L1SCPC(52)=$G(SUMB)
 I %S=3!(%S=4) D
 .N OTB S OTB=%S
 .F  S %GETHB="" S %GET=": dxrd #30" D N^%L1GET S HEARA=%S Q:$L(HEARA)
 .K %GETHB
 .N SUGM S @("SUGM="_%L1SUG)
 .I OTB=4 K %L1SCPC("SND") D  Q:'$G(%L1SCPC("SND"))
ZM ..S %GET=": fkxnl xeciyl oikdl ++13,60,HH,,R#++4,E,I++++++^MRKZ\\\\VP" D ^%L1GET Q:%S=""!(%TO="END")
 ..S %L1SCPC("SND")=%S I %L1SCPC("SND")=$$^%L1MRK S %SAY=" ! jnvrl xcyl mrh oi` " X %XMSGV(1) G ZM
 ..S %L1SCPC("SND","ARX")=$G(^SCR(%SCRN,"NAME"))_"\"_SUGM_"\"_HEARA
 .I OTB=3 K %L1("ARX") S %L1SCPC("ARX")=$G(^SCR(%SCRN,"NAME"))_"\"_SUGM_"\"_HEARA
 .S %L1SCPC("USTR")=54,USTR=3
 I %S=97 D
 .S %L1SCPC("EXCEL")="itqk g""ec"
 .;S %L1SCPC("EXCEL","NOSP1")=""
 .S %L1SCPC("EXCEL","FRM")=""
 .S %L1SCPC("EXCEL","DLM")="|"
 .S %L1SCPC("EXCEL","FF",1)="T,10"
 .S %L1SCPC("EXCEL","FF",2)="T,14"
 .S %L1SCPC("EXCEL","FF",3)="T,10"
 .S %L1SCPC("EXCEL","FF",4)="T,10"
 D ^%L1SCPC S %GET="<DONE>" D N^%L1GET G ZP
 ;
DAT2 ;
 S:DAT2?.P DAT2=DAT1 I $$^%L1DC(DAT2,3)<$$^%L1DC(DAT1,3) S %SC("ER")=1 Q
 Q
100 K M S M("MZM")="F",M("CHK")="G",M("VIZ")="V2",M("ISR")="V1",M("DNR")="V3",M("AEX")="V4",M("JCB")="V5",M("ALPHA")="V6"
 S M("CHKO")="GO",M("CHKM")="GM"
 S M("ASR")="H",M("HTK")="D",M("TL")="Z",M("HTL")="ZD"
 S M("HMZM")="FD",M("HCHK")="GD",M("HVIZ")="V2D",M("HISR")="V1D"
 S M("HDNR")="V3D"
 S M("HAEX")="V4D"
 S M("HJCB")="V5D"
 S M("HALPHA")="V6D"
 S M("HCHKM")="GDM",M("HCHKO")="GDO"
 S M("HNHS")="MIN",M("DMSHS")="DMSH"
 S M("HNHT")="MINT"
 S M("HNHCIB")="CIBHN"
 S M("HNHS2")="MIN2"
 S M("MIN3")="MIN3"
 S M("BIT")="BIT"
 S M("TIP")="T"
 S N="" F  S N=$O(M(N)) Q:N=""  K @N S @N=0
 Q
 ;----------------------------------------------------------------
101 S GLBL=$S(MRK:"^TOT(DAT,MRK)",1:"^TOT(DAT)")
1011 F EMT="MZM","CHK","CHKM","CHKO","VIZ","ISR","DNR","AEX","JCB","ALPHA","ASR","TL","DMSHS","HNHS","HNHS2","HNHT","HNHCIB","MIN3","BIT","TIP" D
 .S @EMT=$J($G(@EMT)+$G(@GLBL@(M(EMT),1)),2,2)
 .S @EMT@("S")=$J($G(@EMT@("S"))+$G(@GLBL@(M(EMT)_"S",1)),2,2)
 .S @EMT@("L")=$J($G(@EMT@("L"))+$G(@GLBL@(M(EMT)_"L",1)),2,2)
 F EMT="CHK","CHKM","CHKO","VIZ","ISR","DNR","AEX","JCB","ALPHA","ASR","TL" D
 .S @EMT@(1)=$J($G(@EMT@(1))+$G(@GLBL@(M(EMT)_"#",1)),2,2)
 .S @EMT@("S1")=$J($G(@EMT@("S1"))+$G(@GLBL@(M(EMT)_"S1",1)),2,2)
 .S @EMT@("L1")=$J($G(@EMT@("L1"))+$G(@GLBL@(M(EMT)_"L1",1)),2,2)
 F EMT="HMZM","HCHK","HVIZ","HISR","HDNR","HAEX","HJCB","HALPHA","HCHKM","HCHKO","HTL" S @EMT=$J($G(@EMT)+$G(@GLBL@(M(EMT),1)),2,2)
 F EMT="HCHK","HVIZ","HISR","HDNR","HAEX","HJCB","HALPHA","HCHKM","HCHKO","HTL" S @EMT@(1)=$J($G(@EMT@(1))+$G(@GLBL@(M(EMT)_"#",1)),2,2)
 N SHUMDAY S SHUMDAY=0
 F EMT="MZM","CHK","VIZ","ISR","DNR","AEX","ALPHA" D
 .S SHUMDAY=SHUMDAY+$G(@GLBL@(M(EMT),1))
 S SHUMDAY=SHUMDAY-$S('$$^P1TIPMIN:0,1:$G(@GLBL@("T",1)))
 S MAMD=$$MAMD^P1L($$^%L1DC(DAT,4))
 S MAMS=$G(MAMS)+(SHUMDAY*MAMD/(100+MAMD))
 ;
 I $G(^PL("MATB")) S CHKO=$G(CHKO)+$G(CHKM) S CHKM=0
 I $G(^PL("MATB")) S HCHKO=$G(HCHKO)+$G(HCHKM) S HCHKM=0
 ;;S TIPPS=$G(^P1PRM("TIPPS"),"mitih")
 Q
102 ;---------------------------------------------------------------
 S SCA=$J(VIZ+ISR+DNR+AEX+JCB+ALPHA,2,2)
 S SCA(1)=$J(VIZ(1)+ISR(1)+DNR(1)+AEX(1)+JCB(1)+ALPHA(1),2,2)
 ;;I $G(^P1PRM("TIPNO")) S MZM=MZM-TIP
 I '$G(^P1PRM("TOTNA")) S SHUM=$J(MZM+CHKM+CHKO+SCA+ASR-$S('$G(^P1PRM("TIPNT")):0,1:TIP),2,2)
 E  S SHUM=$J(MZM+CHKM+CHKO+SCA-$S('$G(^P1PRM("TIPNT"))!$G(^P1PRM("TIPNO")):0,1:TIP),2,2)
 S HSCA=$J(HVIZ+HISR+HDNR+HAEX+HJCB+HALPHA,2,2)
 S HSCA(1)=$J(HVIZ(1)+HISR(1)+HDNR(1)+HAEX(1)+HJCB(1)+HALPHA(1),2,2)
 S HSHUM=$J(HMZM+HCHKM+HCHKO+HSCA,2,2)
 ;;S MAMS=$J(SHUM*RMAM/(100+RMAM),2,2)
 S VIZS=$J(VIZ+HVIZ,2,2)
 S ISRS=$J(ISR+HISR,2,2)
 S MZMS=$J(MZM+HMZM,2,2)
 S TLS=$J(TL+HTL,2,2)
 S TIPS=$J(TIP,2,2)
 S CAS=$J(SCA+HSCA,2,2)
 S DNRS=$J(DNR+HDNR,2,2)
 S AEXS=$J(AEX+HAEX,2,2)
 S JCBS=$J(JCB+HJCB,2,2)
 S ALPHAS=$J(ALPHA+HALPHA,2,2)
 S CHKS=$J(CHKO+HCHKO,2,2)
 S CHKMS=$J(CHKM+HCHKM,2,2)
 ;;S SHUMS=$J(SHUM+HSHUM-ASR,2,2)
 S SHUMS=$J(SHUM+HSHUM,2,2)
 I '$G(^P1PRM("TOTNA")) S SHUMS=$J(SHUMS-ASR,2,2)
 S ASRS=$J(ASR,2,2)
 I '$D(P1PCTOT) S HNHS=$J(HNHS+HNHS2-$G(HNHT)-$G(HNHCIB),2,2)
 S SMHIRA=$J(SHUM+TL,2,2)
 S SUMP=$J(SHUM+TL+$G(HNHS)+$G(HNHCIB)+$G(HNHT)+$G(MIN3)-$G(DMSHS)-$S('$G(^P1PRM("TIPNT")):TIP,1:0),2,2)
 I $G(^P1PRM("TOTNA")) S SUMP=$J(SUMP+ASR,2,2),SMHIRA=$J(SMHIRA+ASR,2,2)
 S SUMB=$J(SUMP+$G(BIT),2,2) ;;I $G(^P1PRM("TIPNT")) S SUMB=SUMB+TIP
 I $G(^P1PRM("BRTDM")) S SUMB=SUMB+$G(DMSHS)+$G(TIP)
 I $G(^P1PRM("TIPNO")) S (TIP,TIPS,TIP1,TIPPS1)=""
 I $G(^P1PRM("TIPNT")) S TIP1="",TIPPS1=""
 I '$G(^P1PRM("TIPNT")) S TIPPS="",TIPPS1=$$TIPPS("") S:TIP TIP1=TIP S (TIP,TIPS)=0
 S MSDMSL="" I $G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")),MISHL D  S MSDMSL=$$SPR^%L1FRM(MSDMSL)
 .I SUMDLP S MSDMSL=MSDMSL_$J(SUMDLP,8,2)_" : wtlc ehp oeict "
 .S MSDMSL=MSDMSL_$J(SUMMSL,8,2)_" : migelyn ehp oeict "
 .S MSDMSL=MSDMSL_$J(SUMMSD,8,2)_" : dcrqn ehp oeict "
 S MSDAMSL="" I $G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")),MISHL D  S MSDAMSL=$$SPR^%L1FRM(MSDAMSL)
 .I SUMADLP S MSDAMSL=MSDAMSL_$J(SUMADLP,8,2)_" :    wtlc ly dtwd "
 .S MSDAMSL=MSDAMSL_$J(SUMAMSL,8,2)_" :   migelyn ly dtwd "
 .S MSDAMSL=MSDAMSL_$J(SUMAMSD,8,2)_" :   dcrqn ly dtwd "
 S SMSL="" I MISHL S SMSL=SMSH_"  migelyn 'qn"
 I $G(^PL("MATB")) D
 .N N,I,SHAAR
 .S N="",I=0 ;;S MTB01="g""y",MTB1=$J(MZMS-SUMMTB,7,2)_$J("",15)
 .S SMTB=MZMS
 .F  S N=$O(SUMMTB(N)) Q:N=""  D
 ..S I=I+1 S @("MTB0"_I)=$P($G(^P1SUGM(N)),"\",2)
 ..S SHAAR=1 I $G(SUMMTB(N)) S SHAAR=$P(SUMMTB(N),"!",2)/SUMMTB(N)
 ..S @("MTB"_I)=$J(SUMMTB(N)*SHAAR,8,2)_"="_$J(SHAAR,8,4)_"*"_$J(SUMMTB(N),6,1)
 .S I=I+1,@("MTB0"_I)="g""y",@("MTB"_I)=$J(MZMS-$G(SUMMTB),8,2)_$J("",16)
 Q
3 D ^P1S Q
4 D ^P1DP Q
5 D ^P1DL Q
6 D  Q
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C,^P1IN
 .;;D 1^P1DHB
 .D ^P1HBMK
7 D ^P1MLZ Q
8 X %chista S %GET=":jix`z++3,70,HH#"_"  "_$E($TR($$^%L1DC($H,1),"/.",""),3,6)_"++8,D,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
 S (DAT,DATJ)=%L1DAT,DAT1=%L1DAT1
P10 S (SUMA,SUMT,SUMS)=0
 K ^VRMS($J) S DATH=$$^%L1DC(DAT,4)
 I 'DATH S %SAY=" ! d`iby " X %XMSGV(1) G P1
 D P11^P1S
 S MEK="wzrd" S SGIRATJOM="" D DJ^P1S K SGIRATJOM
 Q
9 D INIT^P1KL,M1^P1KL Q
10 ;;S DAT1=$$^%L1DC(P1DZ,1),DAT01=$$^%L1DC(DAT1,2) S %SCRN="P1AVD",(%SCVA,%SCVG)=1 D A^%L1SC K %SCVA,%SCVG S %FNAME="",FRST=1
 ;;D GETF^%L1SC Q:%BS  S DAT01=$$^%L1DC(DAT1,2)
 ;;D ^P1AVD Q
 D ^LEVTYP Q
11 D ^P1DTM Q
12 D  Q
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C,^P1IN
 .D 1^P1DTZ
13 D ^P1DCB Q
14 D ^P1DMVC Q
15 S FIRSTTIME="" D ^P1DL K FIRSTTIME Q
16 D ^P1DMVC1 Q
17 N DATZ ;;X %chista S %GET=":jix`z++3,70,HH#  "_$E($TR($$^%L1DC($H,1),"/.",""),3,6)_"++8,D,I++++ <F8> - Z xtqn itl yetig "
 S DATZ=$$^%L1DC(P1DZ-1,1)
171 X %chista S %GET=": ( F8 - Z xtqn itl yetig ) jix`z++3,70,HH#"_$G(DATZ)_"++8,D,I"
 D ^%L1GET
 I %TO="F8" D  G 171
 .N %S
 .S %GET=": Z xtqn++5,70,HH#++5,E,I" D ^%L1GET Q:%S=""!(%TO="END")
 .N N S N="" F  S N=$O(^Z(N)) Q:N=""  I $D(^Z(N,%S)) S DATZ=$$^%L1DC(N,1) Q
 .I $G(DATZ)="" S %SAY=" ! wted `l "_%S_" xtqn mr Z " X %XMSGV(1)
 I ($G(%TO)="END")!(%S="") L  Q
 S (DAT,DATJ)=%L1DAT,DAT1=%L1DAT1,DH=$$^%L1DC(DAT1,3)
 S %GET=": 2 - zegec zqtcn "_$S($G(^PLUK(%L3MYDVN,"LP"))>2:", 1 - dtew zqtcn ",1:"")_", 0 - jqn ++5,70,HH#0++1,E,I++012" D ^%L1GET G:%S=""!($G(%TO)="END") 17
 I %S=1 D  G 17
 .N %S S %GETIN="3",%GET="4 - Y, 3 - Z ly itqk oeict wx, 2 - Z , 1 - lkd qitcdl" D N^%L1GET Q:%S=""!(%TO="END")
 .S %SAY=" ... dlerta zqtcn " X %XMSGN
 .N Z,PRZ,TXT,TXTOLD I %S>1 S Z=%S
 .D ^PLUINP,MDP^P1PC S SM1=4 Q:'$G(PRINT)  L ^[$$^%L1GLD]pc(PRINT):2 E  S %SAY=" ! xg` seqnn miqitcn " X %XMSGV(1) Q
 .S ZBG=""
 .S N="" F  S N=$O(^Z(DH,N)) Q:N=""  S N1="",TXT=%MDP("B")_" wzrd "_%MDP("N") D S1^P1PCMLZ F  S N1=$O(^Z(DH,N,N1)) Q:N1=""  D
 ..S TXT=^(N1)
 ..I $TR(TXT," ","")["-Z-" S PRZ="" K PRY
 ..I $TR(TXT," ","")["-X-" K PRZ,PRY
 ..I $TR(TXT," ","")["-Y-" K PRZ S PRY=""
 ..;;I $G(Z)=3,$D(PRZ),TXT["zexikn g""ec" S TXTOLD=TXT S TXT=$J("",11)_%MDP("B")_"- Z -"_%MDP("N") S PRZ=3 D S1^P1PCMLZ S TXT=TXTOLD
 ..I $G(Z)=3,$D(PRZ),TXT["zexikn g""ec" S PRZ=3 K ZBG
 ..I $G(Z)=3,$D(PRZ),TXT["ehexa k""dq" K PRZ D S1^P1PCMLZ Q
 ..I $G(Z)=2!($G(Z)=3),'$D(PRZ) Q
 ..I $G(Z)=3,$G(PRZ)'=3,'$D(ZBG) Q
 ..I $G(Z)=4,'$D(PRY) Q
 ..D S1^P1PCMLZ
 .I $D(^Z(DH))>9 D ^P1CUT(PRINT,%MDP("CUT")) L
 ;
 I %S=0!(%S=2) D  G 17 ;---- MASAH, MADP. REHAVA
 .N Z,PRZ,PC I %S=2 S PC="" D ^%L1TS
 .I $D(PC) S %GETIN="3",%GET="3 - Z ly itqk oeict wx, 2 - Z , 1 - lkd qitcdl" D N^%L1GET Q:%S=""!(%TO="END")  I %S>1 S Z=%S
 .N Z,PRZ I %S>1 S Z=%S
 .K ^TMPS111($J) S N="",I=0 S SM=24 I $$ZBIG^W4PRM S SM=0
 .F  S N=$O(^Z(DH,N)) Q:N=""  S I=I+1,^TMPS111($J,I)=$J("",SM)_%CLI_" wzrd"_$C(27,91,48,109) S N1="" F  S N1=$O(^Z(DH,N,N1)) Q:N1=""  D
 ..S TXT=$G(^(N1))
 ..I '$D(PC) D
 ...S TXT=$$RPL^%L1FRM($$RPL^%L1FRM(TXT,$C(27)_"W1",%CLI),$C(27)_"W0",%CCL)
 ...S TXT=$$RPL^%L1FRM(TXT,$C(12),$C(10,10))
 ..I $TR(TXT," ","")["-Z-" S PRZ=""
 ..I $TR(TXT," ","")["-X-" K PRZ
 ..I $G(Z)=3,$D(PRZ),$TR(TXT,TSS,TS0)["zexikn g""ec" S PRZ=3
 ..I $G(Z)=3,$D(PRZ),$TR(TXT,TSS,TS0)["ehexa k""dq" K PRZ S I=I+1,^TMPS111($J,I)=$J("",SM)_TXT Q
 ..I $D(Z),'$D(PRZ) Q
 ..I $G(Z)=3,$G(PRZ)'=3 Q
 ..S I=I+1,^TMPS111($J,I)=$J("",SM)_TXT
 .I $D(PC) K %L1OUT S %L1OUT("PRINTER")=3 D ^%L1OUT Q
 .S %HBRY="",TXT1="<ESC> - z`vl " D ^%S2VIEW K ^TMPS111($J)
 Q
S1 ;
 D S1^P1PCMLZ Q
19 D ^P1DHZHB Q
20 D ^P1DMZPR Q
21 D ^P1JOM Q
22 D ^P1DHB2 Q
23 D ^P2HZGHZM Q
24 D ^P1POISKV Q
25 D ^P1DOTH Q
26 D ^P1Z Q
27 D ^P1PRHZ Q
28 D ^P1MZP Q
29 K PRMKBL D ^P1MSH Q
30 D ^P1MLZT Q
31 D ^P1MSHT Q
32 S PRMKBL=1 D ^P1MSH K PRMKBL Q
33 D ^P1HZCA Q
40 D ^P1TOTSV Q
41 D ^P1DPSV Q
42 D ^%L1REP Q
43 D ^%L1REPS Q
44 D ^P1ZMRK Q
45 S %GETIN=1 S %GET=" 2 - agexl , 1 - jxe`l g""ec qitcdl / bivdl " D N^%L1GET Q:%S=""!(%TO="END")
 I %S=1 D ^L2MHIRA("MHMK") Q
 I %S=2 D ^P1DPMRK Q
46 D ^P1JOMAN("^P1HRZ") Q
47 D ^P1YEAR Q
48 D ^KLMDSV2 Q
49 D ^P1MRKM Q
50 ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY)
51 K (%L2MN,JB,%ARG)
 D ^%L1C,^P1IN
 S J=0 K MM F I=1:1 S T=$T(MN+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" miiz`eeyd z""ec "
 S MAC="MM" D ^%L2MENU I %I=1 Q
 K %L1SCPC,%L2 S P1TOTI=%I D @MM1(%I) K %L2MN
 S:$G(P1TOTI)&'$G(^P1PRM("EXIT")) %L2MN("IND")=P1TOTI
 G 51
52 D ^P1DCIBML Q
53 D ^P1DOHTIP Q
56 D ^P1DSNIF Q
57 D ^P1DCIB Q
58 N P1HY S P1HY="" D ^P1MLZ Q
 Q
60 ;
 K (%L2MN,JB,%ARG) D ^%L1C,^P1IN
 S J=0 K MM F I=1:1 S T=$T(MNMSH+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" migelyn zegece "
 S MAC="MM" D ^%L2MENU I %I=1 Q
 K %L1SCPC,%L2 S P1TOTMSH=%I D @MM1(%I) K %L2MN S:$G(P1TOTMSH)&'$G(^P1PRM("EXIT")) %L2MN("IND")=P1TOTMSH G 60
 Q
 ;
70 ;
 K (%L2MN,JB,%ARG) D ^%L1C,^P1IN
 S J=0 K MM F I=1:1 S T=$T(MNMSD+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" dcrqn zegec "
 S MAC="MM" D ^%L2MENU I %I=1 Q
 K %L1SCPC,%L2 S P1TOTMSD=%I D @MM1(%I) K %L2MN S:$G(P1TOTMSD)&'$G(^P1PRM("EXIT")) %L2MN("IND")=P1TOTMSD G 70
 Q
TIPPS(DUMP) I $G(^P1PRM("TIPNO")) Q ""
 N MIN S MIN=$S($G(^P1PRM("TIPNT")):"(-) ",1:"")
 I $L($G(^P1PRM("TIPPS"))) Q MIN_$G(^P1PRM("TIPPS"))
 Q MIN_"mitih"
END K  D ^%L1C
 Q
MENU ;
 ;1; ~ zeillk zeg"ec
 ;1; itqk g"ec;1;
 ;1; mihixt zexikn zeg"ec;W1DP.JSP;
 ;1; miiz`eeyd zexikn zeg"ec;50
 ;0; melyz irvn` itl zexikn z`eeyd;40;
 ;0; mihixt itl zexikn z`eeyd;41;
 ;0; miyceg itl zexikn z`eeyd;47;
 ;'$G(^P1PRM("NODBIT")); milehia zbvd;^P1DHNH("B");
 ;'$G(^P1PRM("NODBIT"));dzxibq ixg` elheay zepnfd zniyx;^P1CTL;
 ;'$G(^P1PRM("NODHNH")); zegpd zbvd;^P1DHNH("H");
 ;1;"0" hixt ly zexikn zbvd;^P1DHNH(0);
 ;1; dlaw/qn zeipeayg g"ec;6;
 ;0; i`xy` zepeayg g"ec;22;
 ;1; dtwdd zegec;9;
 ;1; miekif g"ec;12;
 ;0; zelaw g"ec;13;
 ;1; zery itl zeipeayge zepnfd g"ec;19;
 ;1; reay ini itl iyceg zexikn g"ec;21;
 ;1; mi-Z fekix g"ec;26;
 ;$G(^PLUK)["MLY";FOOD COST g"ec;56;
 ;1; zepnfd itl `"k g"ec;33;
 ;1;zewacn,zepnfd 'qn itl zegewl g"ec;5;
 ;1; rvana mihixt zxikn g"ec;16;
 ;1; rvana ekf `l cery zeipw;14;
 ;MISHL;~ migelyn ;99;
 ;MISHL; zepnfd g"ec;^P1HZHC("HZH");
 ;MISHL;melyz ibeq itl migily g"ec;31;
 ;MISHL;(fekix) migily g"ec;29;
 ;MISHL;(fekix) zepnfd ilawn g"ec;32;
 ;$G(^P1PRM("MM"))!$G(^P1PRM("MMZZ")); zecrqn itl migelyn g"ec;^P1DMM;^P1SUMM
 ;MISHL; gelyn zecerz g"ec;11;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));~ dcrqn ;99;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")); (dcrqn) zepnfd g"ec;^P1HZHC("HZHM");
 ;$G(^P1PRM("MSD"))&$G(^P1PRM("MLZ"));mihixte zepnfd itl mixvln g"ec;28;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));melyz ibeq itl g"ec;30;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));(fekix) mixvln g"ec;7;
 ;$D(^P1HY)&($G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")));(fekix) miy"ng` g"ec;58;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));'qeaiq' zegewl oecren g"ec;52;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));mitih g"ec;53;
 ;1;~ zepey ;99;
 ;1; micaer zeg"ec;10;
 ;1; `"k yetig;24;
 ;1;zxewia hxq zbvd;23;
 ;1; (wzrd) mei zxibq g"ec;17;
 ;1;zexnyn zeira g"ec;46;
 ;1; z"egec oeikx`;42;
 ;1;zexnyne mifkxn itl zeqpkd fekix;49;
 ;$G(^P1PRM("MRKZ"))="S";xeciyl mipken zeg"ec zbvd;43
 ;$G(^P1PRM("MRKZ"))="M"; ~ mifkxndn zeg"ec fekix
 ;$G(^P1PRM("MRKZ"))="M"; mifkxndn Z-im fekix;44
 ;$G(^P1PRM("MRKZ"))="M"; mifkxndn mihixt zexikn fekix;45
 ;$G(^P1PRM("CIBUS"));'qeaiq' zegewl ly minelyz g"ec;57;
 Q  ;
MN ;
 ;1; d ` i v i;
 ;1; melyz irvn` itl zexikn z`eeyd;40;
 ;1; mihixt itl zexikn z`eeyd;41;
 ;1; miyceg itl zexikn z`eeyd;47;
 ;MISHL; (migelyn) zegewl itl zexikn z`eeyd;48;
 Q  ;
MNMSH ;
 ;1; d ` i v i;
 ;1; zepnfd g"ec;^P1HZHC("HZH");
 ;1;melyz ibeq itl migily g"ec;31;
 ;1;(fekix) migily g"ec;29;
 ;1;(fekix) zepnfd ilawn g"ec;32;
 ;$G(^P1PRM("MM"))!$G(^P1PRM("MMZZ")); zecrqn itl migelyn g"ec;^P1DMM;^P1SUMM
 ;1; gelyn zecerz g"ec;11;
 Q  ;
MNMSD ;
 ;1; d ` i v i;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")); (dcrqn) zepnfd g"ec;^P1HZHC("HZHM");
 ;$G(^P1PRM("MSD"))&$G(^P1PRM("MLZ"));mihixte zepnfd itl mixvln g"ec;28;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));melyz ibeq itl g"ec;30;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));(fekix) mixvln g"ec;7;
 ;$D(^P1HY)&($G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")));(fekix) miy"ng` g"ec;58;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));'qeaiq' zegewl oecren g"ec;52;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));mitih g"ec;53;
 Q  ;
99 Q
 
 
