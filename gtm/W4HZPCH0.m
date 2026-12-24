W4HZPCHD(HZM) ; [ 31.05.20 13:37 ] [ 27.05.20 18:34 ] [ 22.05.20 11:25 ] 
HEAD ;
 I $$XPMOD($G(PRINT)) D PCB("")
 I $$MVALL!($G(P1HZOP)="NOPC") Q
 I $G(P1HZOP)="NOPC" Q
 I $$PCTIME^W4PRM,'$D(NOTIME) Q
 S LINEPC="N TXT S TXT="""" D S1"
 N pc S pc="" ; ---
 ;
 I $$DISPATH D
 .D PCB(" ! glynl ")
 ;
 I '$$DISPATH,$$^W4MSL(NMB),$G(@$$^W4PRM@("MSD"))!$G(@$$^W4PRM@("MTAW")) D
 .D PCHDMSL
 ;
 N RAZD,STR,IND
 S STR=@$$^W4SCR@(HZSCR,"P","REF",1,"STR")
 S RAZD=^("RZD")
 ;
 N I1 F I1=1:1:$L(STR,RAZD) D
 .S IND=$P(STR,RAZD,I1)
 .I IND?1U.E S %SCV("MS",IND)=$P($G(@$$^W4ORD@(HZM)),RAZD,I1)
 ;
 S %SCV("MS","HZM")=HZM
 ;
 I $$^W4MSL(NMB) D
 .N IR S IR=$$IR^W4L(NMB)
 .N SHA S SHA=%SCV("MS","SHAA")
 .I $H<$$^%L1DC(%SCV("MS","TRH"),3)!(SHA*60+$P(SHA,":",2)-($P($H,",",2)\60)-90>$$DAKOT(IR)),SHA>$$SHAAZ^W4PRM D
 ..N TX S TX="diegc dpnfd" D PCB(TX,1)
 ..S P1HZDH=""
 ;
 I $D(P1HZMET) D PCETEK
 ;
 I $G(P1HZOP) Q:'$G(@$$^W4PRM@("HZMHV"))  D  G HEADE
 .D HDAV($G(PRINT))
 ;
 I $$MSPYOM^W4PRM,$$^W4MSD(NMB)!'$$ZAHI^W4PRM D MSPYOM
 ;
 I $G(PRINT) S FIRSTHD(PRINT)=1
 ;
 I $G(@$$^W4PRM@("PCULNM")) D PCULNM
 ;
 I $$^W4MSL(NMB),'$G(@$$^W4PRM@("MSD")),'$G(@$$^W4PRM@("MTAW")) D
 .D PCBR(" !!  DELIVERY !! ")
 ;
 I N1>1 D PCBR("-----  jynd  -----")
 ;
 I $$PCKAV D KAV
 D PCNOMORD
 ;
 ;;S ^AA("W4HZPCHD","PRINT",HZM,+$G(PRINT))=""
 ;
 ;;S ^AA("W4HZPCHD","PRINT",HZM,+$G(PRINT),"STEP")=1
 ;
 I $$PAIDIT(HZM)!($$SF^W4PRM&(+$G(PRINT)'=63)) D  G HEADE1
 .D PCHBR($$NAME^W4HZMST(HZM),1)
 .Q:$$PAIDIT(HZM)
 .D PCTOSHAA
 .Q
 .D KTV
 .N CMNT S CMNT=$$CMNT^W4HZMST(HZM)
 .I $L(CMNT) D PCCMNT(CMNT,$$WD)
 ;
 I '$$SF^W4PRM D ZMANK
 ;
 ;;S ^AA("W4HZPCHD","PRINT",HZM,+$G(PRINT),"STEP")=2
 I $$NOHDORD G HEADE1
 ;
 I $$COMPANY^W4SHPORD D
 .I $$PCKAV D KAV
 .D PCCOMPN
 ;
TBL ;
 S ^AA("W4HZPCHD","PRINT",HZM,+$G(PRINT),"STEP")=3
 D PCTBLK ;-- PRINT TABLE OR CUSTOMER NUMBER
 ;
 D PCHRA
 ;
 I $$HZM^W4MSD(HZM)&'$$TAW^W4MSD(HZM) D
 .Q:$$SF^W4PRM
 .D PCSD
 ;
 I $$^W4MSL(NMB) D
 .I '$$COMPANY^W4SHPORD D PCLK1
 .;;S ^AA("W4HZPCHD","PRINT",HZM,+$G(PRINT),"STEP")=4
 .I '$G(@$$^W4PRM@("BONADDR")) G TOSHAA
 .
 .D KTV
 .S ^AA("W4HZPCHD","PRINT",HZM,+$G(PRINT),"STEP")=5
 .
 .N CMNT S CMNT=$$CMNT^W4HZMST(HZM)
 .I $L(CMNT) D PCCMNT(CMNT,$$WD)
 .X LINEPC
 .
 .I $$SF^W4PRM G TOSHAA
 . 
TOSHAA .
 .D PCTOSHAA
 .I $$PCKAV D KAV
 .
 .I $$SOAD^W4HZMST(HZM),$$MSLSD^W4PRM D PCSD
 ;
 I $$SF^W4PRM G HEADE1
 ;
HEADE ;
 D PRINTTIME
 ;
HEADE1 S:$G(PRINT)="" PRINT="-"
 ;
 I $G(@$$^W4PRM@("NOPRNNM")) Q
 D PCNMPRN
 ;
 X LINEPC
 Q
 ;
 ;
S1 D S1^W4HZMPC
 Q
 ;
PCHDMSL ;
 N HD S HD="DELIVERY !"
 I $$TAKEAWAY^W4HZMST(HZM)!$$TAWDLV^W4PRM S HD="TAKE AWAY !"
 I $$SF^W4PRM,$$PAIDIT(HZM) S HD="PAIDIT !"
 D PCBC(HD)
 Q
 ;
MSPYOM ;
 N PRINV S PRINV=1
 N MSP S MSP=$$^W4MSPYOM(HZM)
 D PCBC($J("",19),1)
 D PCBC($J("",8)_$J(MSP,3)_$J("",8),1)
 D PCBC($J("",19),1)
 K PRINV
 D PCBC("")
 Q
 ;
PCULNM ;
 N ULAM S ULAM=$G(@$$^W4MAIN("VRMSU")@(NMB)) Q:'ULAM
 N ULAMNAME S ULAMNAME=$$SPA^%L1FRM($$ULAMNAME^W4POSULM(ULAM))
 I ULAMNAME="" S ULAMNAME=$$SPA^%L1FRM(ULAM_" mle`")
 D PCBC(ULAMNAME)
 Q
 ;
 ;
PCNOMORD ;
 N ORDBIG S ORDBIG=$G(@$$^W4PRM@("ORDBIG"))
 ;
 S TXT=" "_$G(%SCV("MS","HZM"))_" 'qn dpnfd "
 I $$REDADD S TXT="<R>"_TXT
 I $G(@$$^W4PRM@("INVHZ")),$$HZM^W4MSL(HZM) S PRINV=1
 ;
 I ORDBIG D
 .N NOCLRSP S NOCLRSP=""
 .D PCBR(TXT,ORDBIG=1)
 .X LINEPC
 ;
 K PRINV
 ;
 I 'ORDBIG S TXT=$J(TXT,$$WD) D S1
 Q
 ;
 ;
ZMANK S TXT=$J(%SCV("MS","ZMANK"),20)_" :dpnfd zlaw onf" D S1
 Q
 ;
PCCOMPN ;
 D PCHBR($$COMP^W4HZMST(HZM)_" : dxag")
 Q
 ;
PCTBLK ;
 S TXT=$J(%SCV("MS","NMB"),3)
 S TXT=TXT_" :"_$S($$^W4MSL(NMB):"  xtqn",1:$$PC^W4DICTBL)
 N BIG
 S BIG=$G(@$$^W4PRM@("TBLBIG"))
 D
 .I BIG=0 S TXT=$J(TXT,$$WD-1) D S1 Q
 .I BIG=2 S BIG=0
 .I $$^W4MSD(NMB),$$INVSH^W4PRM D
 ..S TXT=$G(%MDP("I"))_"    "_TXT_$J("",4)_$G(%MDP("IE"))
 .D PCBR(TXT,BIG)
 ;
 I $$^W4MSD(NMB) D  ; -- SHEM SHULHAN
 .N LKH1 S LKH1=$$^W4SHULHN(NMB)
 .I $L(LKH1) D PCHBR(LKH1)
 .
 .I $$^W4MSL($G(LKHN)),$G(@$$^W4PRM@("HZMLKHN")) D
 ..D PCBR($J(LKHN,10*$$KFPC)_" : gewld")
 ..D PCHBR($$LKH^W4L(LKHN))
 ..X LINEPC
 ;
 I $$^W4MSL(NMB) D
 .N MAZMIN S MAZMIN=$$MAZMIN^W4HZTH(HZM)
 .I MAZMIN'="",'$$LL^W4HZMST(HZM) D
 ..N DL,TX S DL=10*$$KFPC
 ..S TX=$$HBR^%L1FRM(MAZMIN,DL)_" :oinfnd"
 ..D PCBR(TX)
 .D PCTEL
 .I $$PCKAV D KAV
 Q
 ;
 ;
PCHRA ;
 N TEUR S TEUR=$$SPA^%L1FRM($$HRAED^W4HZMST(HZM))
 I $L(TEUR) D
 .D PCBR("")
 .D PCCMNT(TEUR,$$WD)
 .I $$PCKAV D KAV
 Q
 ;
PCVIP ;
 I $$SUGL1^W4L(NMB)["VIP" D
 .N TX S TX="!!!   VIP   !!!"
 .D PCBC(TX)
 Q
 ;
PCLK1 ;
 N LK1 S LK1=$$NAME^W4HZMST(HZM)
 I LK1="" S LK1=$$LKH^W4L(NMB)
 D PCHBR(LK1)
 Q
 ;
PCTOSHAA ; 
 ;;I '$$SF^W4PRM S TXT=$J("",10)_":a gewll ribdl dxen` dpnfd" D S1
 ;;I $$SF^W4PRM S TXT=$J("",10)_": dryl" D S1 
 ;
 S TXT=%SCV("MS","SHAA")
 I $D(P1HZDH) S TXT=TXT_" "_%SCV("MS","TRH")
 S TXT=TXT_" -l"
 D PCBR(TXT,1)
 X LINEPC
 Q
 ;
 ;
PCNMPRN ;
 S TXT=$$MDPNAME($G(PRINT))_" : zqtcn my"
 S TXT=$C(10)_$J(TXT,$$WD)
 D S1
 Q
 ;
 I '$G(@$$^W4PRM@("NMPRNSML")) S TXT=$C(10)_$$HBR^%L1FRM($$MDPNAME($G(PRINT)),8)_" : zqtcn my" D PCBR(TXT)
 I $G(@$$^W4PRM@("NMPRNSML")) D
 .S TXT=$$MDPNAME($G(PRINT))_" : zqtcn my"
 .S TXT=$C(10)_$J(TXT,$$WD)
 .D S1
 Q
 ;
PCETEK ;
 N I1
 F I1=1:1:3 D PCB("!!! wzrd")
 Q
 ;
 ;
PCSD ;
 N SOAD S SOAD=$G(%SCV("MS","SOAD")) Q:'SOAD
 S TXT=$J(SOAD,3)_" : micreq 'qn"
 N BIG
 S BIG=$G(@$$^W4PRM@("SOADBIG"))
 ;
 I BIG=0 D  Q
 .S TXT=$J("",$$WD-$L(TXT)-1)_TXT D S1
 ;
 D PCBR(TXT,2-BIG)
 Q
 ;
 ;
PRINTTIME ;
 S %TIM=$ZD($H,"24:60")
 N TX S TX=%TIM_" dqtcd onf"
 I $G(@$$^W4PRM@("BIGTIME")) D PCBR(TX,$S($G(@$$^W4PRM@("BIGTIME"))=1:1,1:0))
 I '$G(@$$^W4PRM@("BIGTIME")) S TXT=$J("",21)_%TIM_" dqtcd onf" D S1
 Q
 ;
PCBR(TX,BB,DOPSM)
 D PCBR^W4HZMPC(TX,$G(BB),$G(DOPSM))
 Q
 ;
PCHBR(TX,BB)
 S TX=$$HBR^%L1FRM(TX,$$WDBIG)
 D PCBR(TX,$G(BB))
 Q
 ;
SETPC(PRINT,TXT) ;
 D SETPC^W4HZMPC($G(PRINT),$G(TXT))
 Q
 ;
WD(STAM) ;
 Q $$WD^W4HZMPC
 ;
 ;
PCTEL ;
 N PELE S PELE=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\",7)
 N TEL S TEL=$$TEL(NMB)
 I PELE?.P,TEL'?.P S PELE=TEL
 I PELE'?.P D PCBR(PELE_": 'lh") X LINEPC
 Q
 ;
KTV ; 
 N IR S IR=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\",4)
 N HRAED S HRAED=$$HRAED^W4HZMST(HZM)
 N BAIT S BAIT=$P(@$$^W4ORD@(HZM),"\",15)
 N DIRA S DIRA=$P(@$$^W4ORD@(HZM),"\",14)
 N KTV S KTV=$P(@$$^W4ORD@(HZM),"\",3)
 N CNISA S CNISA=$P(@$$^W4ORD@(HZM),"\",16)
 N KOMA S KOMA=$P(@$$^W4ORD@(HZM),"\",13)
 ;
 I HRAED["SODEXO" D PCCMNT(KTV,$$WD) G PCIR
 
 I '$$BAITDIRA^W4PRM!$$SF^W4PRM D PCHBR(BAIT_$S(DIRA:"/"_DIRA,1:"")_" "_KTV)
 I $$BAITDIRA^W4PRM,'$$SF^W4PRM D
 .D PCHBR(KTV)
 .D PCHBR(DIRA_" : dxic  "_BAIT_" : zia")
 ;
PCIR I KTV'["TAKEAWAY" D
 .I CNISA'=""!(KOMA'="") D
 ..D PCBR(CNISA_":dqipk "_KOMA_" :dnew")
 .D PCBR(IR_": xir") X LINEPC
 ;
 I $$PCKAV D KAV
 Q
 ;
PCCMNT(CMNT,LN) ;
 I $G(CMNT)="" Q
 N LINEPC S LINEPC="S TXT="""" D S1"
 N TXT N SM S SM=0
 ;
 I $L(CMNT)<(LN\2+1) D  Q
 .D PCBR(CMNT) X LINEPC
 ;
 ;;I $L(CMNT)'>LN S TXT=$J(CMNT,LN) D S1 X LINEPC Q
 ;
 D DLG^%L1FRM(CMNT,LN\2)
 ;
 N I F I=1:1 Q:'$D(%CHAST(1,I))  D
 .N TXT S TXT=$G(%MDP("B"))_%CHAST(1,I)_$G(%MDP("N")) D S1
 ;
 X LINEPC
 Q
 ;
 ;
HEADN ;
 I $$PCTIME^W4PRM,'$D(NOTIME) Q
 S %MDP("N")=$G(%MDP("N"))
 S %MDP("B")=$G(%MDP("B"))
 S %MDP("BB")=$G(%MDP("BB"))
 S %MDP("RL")=$G(%MDP("RL"))
 S %MDP("CUT")=$G(%MDP("CUT"))
 ;
 I $$QNPARHZ^W4PRM D
 .D KAV2
 .D PCBR($J(QPAR(PRINT),7)_" :  oeaa mihixt")
 ;
 N MKLD S MKLD="" K %MDP D DEFMDP(PRINT) Q:'$D(%MDP)
 I $G(%SCV("MS","MKBL"))'="" D
 .S MKLD=$G(@$$^W4GL("NAME")@(%SCV("MS","MKBL"),1))
 ;
 I $G(@$$^W4PRM@("MLZ")) D
 .N A S A=$G(@$$^W4GL("P1MLZ")@(HZM)) Q:A=""
 .S MKLD=$G(@$$^W4GL("NAME")@(A,1))
 ;
 D LL
 ;
 S TXT="" D S1 S TXT=$$HBR^%L1FRM(MKLD,24) D S1
 ;
 D
 .I $$^W4MSD(NMB) D
 ..D PCBR($J(NMB,3)_" :"_$$PC^W4DICTBL,"",1)
 ..
 ..I $L($$MZMNM^W4HZMST(HZM)),'$$LL^W4HZMST(HZM) D
 ...N MZMNM S MZMNM=$$MZMNM^W4HZMST(HZM)
 ...I $TR(MZMNM,"[] ","")=$TR($$HRAED^W4HZMST(HZM),"[] ","") Q
 ...N TX S TX=$J(MZMNM,9*$$KFPC)_" : oinfnd"
 ...D PCBR(TX)
 ...S @$$^W4ORD@(HZM,"MZMNM","PC")=""
 .
 .X LINEPC
 .I $$PAIDIT(HZM)!$$SF^W4PRM D PCHBR($$NAME^W4HZMST(HZM),1) Q
 .
 .I $$^W4MSL(NMB),'$$NOHDORD D
 ..D
 ...N TX S TX=NMB_" : gewl"
 ...D PCBR(TX)
 ..
 ..D PCHBR($$NAME^W4HZMST(HZM)) Q
 ;
 ;;I $G(PRBIT) S TXT=$C(10,10,10)_"       ___________ : dnizg " D S1
 ;
 I $D(P1HZDH) F I1=1:1:3 D PCB("diegc dpnfd") K P1HZDH
 ;
 I $$TAW^W4DLPK(NMB),$G(@$$^W4PRM@("TAWHRKOT")),$L($G(@$$^W4PRM@("TAWHR"))) D TAWHRKOT
 ;
 I $D(P1HZMET) X LINEPC D PCETEK
 ;
 D CUT(PRINT)
 Q
 ;
 ; 
MDPNAME(PRINT) ;
 I $G(PRINT)="" Q ""
 N N,MDPNAME,IND S MDPNAME=""
 D GMDP
 S N="" F  S N=$O(@GMDP@(N)) Q:N=""  D  Q:$L(MDPNAME)
 .I PRINT'["-",PRINT=$P($G(^(N)),"\",3) S MDPNAME=$P($G(^(N)),"\",4) Q
 .S IND=$P(PRINT,"-",2) Q:'IND
 .S MDPNAME=$P($G(^(IND)),"\",4) Q
 Q MDPNAME
 ;
NOHDORD(STAM) ;
 I $$DISPATH Q 0
 N MDPNM S MDPNM=$$MDPNAME($G(PRINT))
 S MDPNM=$TR(MDPNM,"'","")
 I MDPNM["glyn"!(MDPNM["xwv") Q 0
 I '$G(@$$^W4PRM@("NOHDORD")) Q 0
 Q 1
 ;
PCB(TX,BB)
 D PC^W4HZMPC(TX,$G(BB))
 Q
 ;
PCBC(TX,BB)
 D PCBC^W4HZMPC(TX,$G(BB))
 Q
 ;
PCSTB(TX,BB)
 D PCSTB^W4HZMPC(TX,$G(BB))
 Q
 ;
PAIDIT(HZM) ; 
 I $$SF^W4PRM,$$NMB^W4HZMST(HZM)="0500000000" Q 1 
 Q 0 
 ;
KFPC(STAM) ;
 Q $$KFPC^W4HZMPC
 ;
HDAV(PRINT) ;
 Q:'$G(@$$^W4PRM@("HZMHV"))
 N pc s pc=""
 I $$NEWPC N SM S SM=5
 S TXT=$G(%MDP("BEEP"))_%MDP("B")_$$TS("  !!!   d x a r d ")_%MDP("N") D SETPC(PRINT,TXT)
 S TXT="" D SETPC(PRINT,TXT)
 S TXT=$J("",15)_%MDP("B")_$J(NMB,3)_%MDP("N")_$$TS(" ogleyl ") D SETPC(PRINT,TXT)
 N TOSH,FROMSH
 S TOSH=$$^W4SHULHN(NMB)
 S FROMSH=$$^W4SHULHN($G(P1HZOP))
 ;
 I TOSH'="" D
 .S TXT=$J("",10)_%MDP("B")_$$TS(TOSH)_%MDP("N") D SETPC(PRINT,TXT)
 S TXT=$J("",15)_%MDP("B")_$J($G(P1HZOP),3)_%MDP("N")_$$TS(" ogleyn") D SETPC(PRINT,TXT)
 I FROMSH'="" D
 .S TXT=$J("",10)_%MDP("B")_$$TS(FROMSH)_%MDP("N") D SETPC(PRINT,TXT)
 S TXT="" D SETPC(PRINT,TXT)
 ;
 S TXT=$J("",5)_$J(HZM,5)_$$TS(" dpnfdl ")_$J($G(P1HZOP("HZ")),5)_$$TS(" dpnfdn")
 D SETPC(PRINT,TXT)
 S TXT="" D SETPC(PRINT,TXT)
 S TXT=$J("",10)_%MDP("B")_$$TS($G(P1HZOP("SD")))_%MDP("N")_$$TS(" micreq exar ")
 D SETPC(PRINT,TXT)
 Q
 ;
TS(TXT) Q $TR(TXT,TS0,TSS)
 ;
LL ;
 Q:$G(SQN)'>0
 I $$LL^W4HZMST(HZM) D
 .N ZW,LL,LL1,MZMNM
 .S LL=$$LL^W4HZMST(HZM)
 .S MZMNM=$$MZMNM^W4HZMST(HZM)
 .S LL1=$S(LL=1:"zayl",LL=2:"zgwl",LL=3:"ybnd lr",1:"    ")
 .N COLZW S COLZW=$$WDBIG
 .S ZW=$TR($J("",COLZW)," ","*")
 .S TXT=$C(10,10) D S1
 .D PCBR(ZW)
 .D PCBR(LL1)
 .D PCBR(MZMNM)
 .D PCBR(ZW)
 .S @$$^W4ORD@(HZM,"LL","PC")=""
 .S @$$^W4ORD@(HZM,"MZMNM","PC")=""
 Q
 ;
DAKOT(IR) ;
 I '$L($G(IR)) G ENDDK
 N INDIR S INDIR=$$INDIR(IR)
 I INDIR,$P($G(@$$^W4GL("P1IR")@(INDIR,1)),"\",2) Q $P($G(@$$^W4GL("P1IR")@(INDIR,1)),"\",2)
ENDDK Q $G(@$$^W4PRM@("TIMEHZ"),30)
 ;
TEL(NMB)
 Q $$TEL^W4HZTM($S($$TELA^W4L(NMB):$$TELA^W4L(NMB),$$TELB^W4L(NMB):$$TELB^W4L(NMB),1:NMB))
 ;
TAWHRKOT ;
 N TXT
 S TXT="" D S1
 S TXT=%MDP("BB")_"!!!  "_@$$^W4PRM@("TAWHR")_"  !!!"_%MDP("N") D S1
 S TXT="" D S1
 Q
 ;
KAV2 N TXT S TXT=""
 I $$HZPCSP^W4PRM S TXT=$C(10)
 S TXT=TXT_"  "_$TR($J("",$$WD)," ","=") D S1 ; --- WAS S2 ; 14/06/18
 Q
 ;
GMDP ;
 S GMDP=$$^W4PRM_"(""MDP"")"
 Q
 ;
WDBIG(STAM) ;
 Q $J(($$WD/2)*$$KFPC,0,0)
 ;
INDIR(IR0) N N S N="" I $G(IR0)="" Q " "
 I IR0[")" S IR0=$P(IR0,")",2,25)
 F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D  I $TR(NI," ","")=$TR(IR0," ","") Q
 .S NI=^(N) S:NI[")" NI=$P(NI,")",2)
 Q N
 ;
XPMOD(PRINT) ;
 Q $$XPMOD^W4HZMPC($G(PRINT))
 ;
MVALL(STAM)
 Q $$MVALL^W4HZMPC
 ;
REDADD(STAM) ;
 Q $$REDADD^W4HZMPC
 ;
DEFMDP(PRINT) ;
 D DEFMDP^W4DEFPRN($G(PRINT))
 Q
 ;
CUT(PRINT) ;
 D CUT^W4HZMPC($G(PRINT))
 Q
 ;
NEWPC(STAM)
 Q '$$OLDPC^W4PRM
 ;
DISPATH(STAM) ;
 Q ($G(P1HZHB1)="M")
 ;
PCKAV(STAM) ; 
 Q $G(@$$^W4PRM@("PCHDKAV"))
 ; 
KAV(STAM) ; 
 N TXT
 S TXT=$G(%MDP("B"))_$TR($J("",$$WD\2+1)," ","-")_$G(%MDP("N"))
 D S1 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
