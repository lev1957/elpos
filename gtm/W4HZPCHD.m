W4HZPCHD(HZM) ; [ 09.10.26 13:27 ] [ 22.09.26 19:51 ] [ 14.08.26 11:35 ] 
HEAD ;
 I '$G(N1) S N1=1
 I '$G(SM) S SM=1
 I '$D(HZSCR) D ^W4IN
 D ^%L1TS
 S NMB=$$NMB^W4HZMST(HZM)
 I $$BONSCR($G(PRINT)) Q
 ;
 N %MDP D DEFMDP(PRINT)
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
 I '$$DISPATH,$$^W4MSL(NMB)!$$TAKEAWAY^W4HZMST(HZM),$$MSD^W4PRM!$$TAW^W4PRM,'$$WOLT(HZM) D
 .D PCHDMSL ; -- DELIVERY
 .X LINEPC
 ;
 N RAZD,STR,IND
 S STR=$G(@$$^W4SCR@(HZSCR,"P","REF",1,"STR"))
 S RAZD=$G(^("RZD")) S:RAZD="" RAZD="\"
 ;
 N I1 F I1=1:1:$L(STR,RAZD) D
 .S IND=$P(STR,RAZD,I1)
 .I IND?1U.E S %SCV("MS",IND)=$P($G(@$$^W4ORD@(HZM)),RAZD,I1)
 ;
 S %SCV("MS","HZM")=HZM
 ;
 I $$^W4MSL(NMB) D
 .I $$DAHUY(HZM) D
 ..N TX S TX="diegc dpnfd" D PCB(TX,1)
 ..S P1HZDH=""
 .X LINEPC
 ;
 I $D(P1HZMET) D PCETEK
 ;
 I $G(P1HZOP) Q:'$$PCMV^W4PRM  D  G HEADE
 .D HDAV($G(PRINT))
 ;
 I $$MSPYOM^W4PRM,$$^W4MSD(NMB)!'$$ZAHI^W4PRM D MSPYOM
 ;
 I $G(PRINT) S FIRSTHD(PRINT)=1
 ;
 I $G(@$$^W4PRM@("PCULNM")) D PCULNM
 ;
 I $$^W4MSL(NMB),'$$MSD^W4PRM,'$$TAW^W4PRM,$$STAGE^W4HZMST'=1 D  ; -- SYSTEM DELIVERY ONLY 
 .D PCBR("!!!   DELIVERY  !!!")
 ;
 I $$^W4MSL(NMB),$$STAGE^W4HZMST(HZM)=1 D 
 .D PCBR("!!! lwyn zpnfd !!!")
 .D PCB("")
 ;
 D KILL^%W1PRM("CONTINORD")
 ;
 I $G(PRINT)'="",$D(@$$^W4ORD@(HZM,"PRINT",PRINT)) D
 .D PCB("")
 .D PCBR("------  jynd  -----")
 .D PCB("")
 .D PUT^%W1PRM("CONTINORD",1)
 ;
 I $$PCKAV,'$$INVHZ D KAV
 D PCNOMORD
 I $$PCKAV,'$$INVHZ D KAV
 ;
 I $$^W4MSL(NMB) D
 .D
 ..I $$WOLT(HZM) D PCWOLT(HZM) D KAV Q
 ..N MKR,MKR1 S MKR=$$MKRDLV^W4HZMST(HZM),MKR1=""
 ..I MKR D
 ...N MKR1 S MKR1=$$MKR1^W3MKR(MKR)
 ...N BB S BB=0 I $G(@$$^W4PRM@("MKRBIG")) S BB=1 
 ...I MKR1'?.P D PCBR(MKR1_" : xewn",BB) D KAV Q
 .
 .I '$$DISPATH,$$COMPANY^W4SHPORD D
 ..N MAZMIN S MAZMIN=$$MAZMIN^W4HZTH(HZM)
 ..I MAZMIN'="",'$$LL^W4HZMST(HZM) D
 ...N TX S TX=MAZMIN
 ...D PCBR(TX,1)
 ...D KAV
 ...X LINEPC
 ;
 I $$PAIDIT(HZM),$$NAME^W4HZMST(HZM)'?.P D  G HEADE1
 .D PCHBR($$NAME^W4HZMST(HZM),1)
 ;
 D
 .D ZMANK
 .D PRINTTIME I $$PCKAV D KAV
 ;
 I $$^W4KIOSKO(HZM) D PCLK1 G HEADE1 ; -- 24/04/26
 ;
 I $$NOHDORD,$$HZM^W4MSL(HZM) D  G HEADE1
 .D PCTOSHAA,KAV,PCLK1,KAV
 ;
 I $$COMPANY^W4SHPORD,'$$^W4MSD(NMB) D
 .D PCCOMPN
 ;
TBL ;
 I '$G(@$$^W4PRM@("NOPCTBLK")) D PCTBLK ;-- PRINT TABLE OR CUSTOMER NUMBER
 ;
 I $$HZM^W4MSD(HZM)&'$$TAW^W4MSD(HZM),'$$TAW^W4DLPK(NMB) D
 .Q:$G(@$$^W4PRM@("NOPCSD"))
 .D PCSD
 ;
 I $$^W4MSL(NMB) D
 .I '$$COMPANY^W4SHPORD D PCLK1
 .
 .I '$G(@$$^W4PRM@("BONADDR")) D KAV G TOSHAA
 .
 .I $$TAKEAWAY^W4HZMST(HZM) D KAV G TOSHAA
 .
 .D KAV X LINEPC
 .N IR S IR=$$IR^W4HZMST(HZM)
 .I IR'?.P D PCBR($$IR^W4HZMST(HZM),1,-1) X LINEPC
 .D KTV
 .I '$$PCKAV D KAV
 .
 .N CMNT S CMNT=$$CMNT^W4HZMST(HZM)
 .I CMNT'?.P X LINEPC D PCCMNT(CMNT,$$WD) X LINEPC
 .
TOSHAA .
 .D PCTOSHAA
 .I $$PCKAV D KAV
 .
 .I $$SOAD^W4HZMST(HZM),$$MSLSD^W4PRM,'$G(@$$^W4PRM@("NOPCSD")) D PCSD
 ;
HEADE ;
 I $$^W4MSL(NMB) D PCHRA
 ;
HEADE1 S:$G(PRINT)="" PRINT="-"
 ;
 I $G(@$$^W4PRM@("NOPRNNM")) G END
 D PCNMPRN
 ;
 ;;X LINEPC
END D NOSHULAM(HZM) Q
 ;
 ;
S1 D S1^W4HZPCFN
 Q
 ;
PCHDMSL ;
 N HD S HD="DELIVERY !"
 I $G(@$$^W4PRM("DLVHBRY"))!$G(@$$^W4PRM@("LLNET")) S HD="gelyn"
 ;
 I $$TAKEAWAY^W4HZMST(HZM)!$$TAWDLV^W4PRM S HD="TAKE AWAY !" D
 .I $G(@$$^W4PRM("DLVHBRY")) S HD="zgwl e`eai"
 .I $G(@$$^W4PRM@("LLNET")) D
 ..N HRA S HRA=$$HRA^W4HZMST(HZM)
 ..I $TR(HRA,"_-","")["DINEIN" S HD="zayl" Q
 ..S HD="zgwl"
 ; 
 I $$SF^W4PRM,$$PAIDIT(HZM) S HD="PAIDIT !"
 I $$STAGE^W4HZMST(HZM) S HD="gelyn zpnfd"
 D PCBC(HD,1)
 Q
 ;
MSPYOM ;
 N PRINV S PRINV=0 I '$G(@$$^W4PRM@("NOIKOT")) S PRINV=1
 N MSP S MSP=$$^W4MSPYOM(HZM)
 D PCNOM(MSP)
 Q
 ;
PCNOM(MSP) ;
 I '$G(MSP) D PCBC("") Q
 I $$BIGINV D PCBC($J("",19),1)
 D PCBC($J("",8)_$J(MSP,3)_$J("",8),1)
 I $$BIGINV D PCBC($J("",19),1)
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
 ;
 I '$$MSPYOM^W4PRM,$$INVHZ D  Q
 .S PRINV=1
 .N RV S RV=$J("",(20-$L(HZM))\2*$$KFPC)
 .N NOM S NOM=RV_HZM_RV
 .N SP S SP=$J("",$L(NOM))
 .I $$BIGINV D PCBC(SP,1) ; -- 16.09.20
 .D PCBC(NOM,1)
 .I $$BIGINV D PCBC(SP,1) ; -- 16.09.20
 .K PRINV
 .D PCBC("")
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
ZMANK
 N TX,TXT S TX=" :dpnfd zlaw onf"
 S TXT=$J(%SCV("MS","ZMANK"),$$WD-$L(TX)-1)_TX D S1
 Q
 ;
PCCOMPN ;
 D PCHBR($$COMP^W4HZMST(HZM)_" :  dxag")
 Q
 ;
PCTBLK ;
 I $$HZM^W4MSL(HZM),$$NOHDORD Q
 ;
 S TXT=$J(%SCV("MS","NMB"),3)
 S TXT=TXT_" :"_$S($$^W4MSL(NMB):"  xtqn",1:$$PC^W4DICTBL)
 N BIG
 S BIG=$G(@$$^W4PRM@("TBLBIG"))
 D
 .I BIG=0 S TXT=$J(TXT,$$WD-1) D S1 Q
 .I BIG=2 S BIG=0
 .I $$^W4MSD(NMB),BIG=3 D
 ..S TXT=$G(%MDP("I"))_"    "_TXT_$J("",5)_$G(%MDP("IE"))
 .D PCBR(TXT,BIG)
 ;
 I $$^W4MSD(NMB) D  ; -- SHEM SHULHAN
 .N LKH1 S LKH1=$$^W4SHULHN(NMB)
 .I $L(LKH1),'$$POS^W4MTAW D PCHBR(LKH1) X LINEPC
 .I $$^W4MSL($G(LKHN)),$G(@$$^W4PRM@("HZMLKHN")) D
 ..D PCBR($J(LKHN,10*$$KFPC)_" : gewld")
 ..D PCHBR($$LKH^W4L(LKHN))
 ..X LINEPC
 .N HRA S HRA=$$SPA^%L1FRM($$HRA^W4HZMST(HZM))
 .I $L(HRA),HRA'=$$SPA^%L1FRM($$MAZMIN^W4HZTH(HZM)) D
 ..D PCBR($$HRA^W4HZMST(HZM))
 ;
 D
 .N MAZMIN S MAZMIN=$$MAZMIN^W4HZTH(HZM)
 .D  I $$HZM^W4MSD(HZM) Q
 ..D PCMAZMIN(MAZMIN)
 ..I $$HZM^W4MSD(HZM) D:$$PCKAV KAV
 .
 .I $$^W4KIOSKO(HZM) Q
 .I $G(@$$^W4PRM@("NOPCTEL")) Q
 .X LINEPC
 .D PCTEL
 .;;I $$PCKAV D KAV ; -- 01/12/23
 Q
 ;
 ;
PCHRA ;
 N TEUR S TEUR=$$SPA^%L1FRM($$HRAED^W4HZMST(HZM))
 I $TR(TEUR," ","")?1":WOLT:"1N.N Q
 I TEUR["10B" S TEUR=$$RPL^%L1FRM(TEUR,"10B"," qia oz 'qn")
 I TEUR["MSH" S TEUR=$$RPL^%L1FRM(TEUR,"MSH","dgelyn 'qn")
 I $G(TEUR)'?.P D
 .I $$PCKAV D KAV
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
 ;;D PCHBR(LK1,1)
 D PCBC(LK1,1)
 Q
 ;
PCTOSHAA ; 
 S TXT=%SCV("MS","SHAA")
 I $D(P1HZDH) S TXT=TXT_" "_%SCV("MS","TRH")
 S TXT=TXT_" -l"
 D PCBR(TXT,1)
 ;;X LINEPC; -- 23/06/26 --> COMMENT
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
NOMWOLT(HZM) ;
 N NOMWOLT S NOMWOLT=$$HZLAKNOM^W4HZMST(HZM)
 I 'NOMWOLT D
 .N TX S TX=$$SPA^%L1FRM($$HRAED^W4HZMST(HZM))
 .I TX["WOLT" S NOMWOLT=$$SPA^%L1FRM($P(TX,":",3))
 Q NOMWOLT
 ;
PCWOLT(HZM) ; 
 N NOMWOLT S NOMWOLT=$$NOMWOLT(HZM)
 Q:'NOMWOLT
 N TXT S TXT=NOMWOLT_" : WOLT"
 D PCBR(TXT,1)
 Q
 ;
PRINTTIME ;
 S %TIM=$ZD($H,"24:60")
 N TX S TX=%TIM_" dqtcd onf"
 I $G(@$$^W4PRM@("BIGTIME")) D PCBR(TX,$S($G(@$$^W4PRM@("BIGTIME"))=1:1,1:0))
 I '$G(@$$^W4PRM@("BIGTIME")) S TXT=$J("",$$WD-$L(TX)-1)_TX D S1
 Q
 ;
PCBR(TX,BB,DOPSM)
 I $G(BIGHDN),$G(BB)'=0 S BB=1
 D PCBR^W4HZPCFN(TX,$G(BB),$G(DOPSM))
 Q
 ;
PCHBR(TX,BB)
 I $G(BIGHDN),$G(BB)'=0 S BB=1
 S TX=$$HBR^%L1FRM(TX,$$WDBIG)
 D PCBR(TX,$G(BB))
 Q
 ;
SETPC(PRINT,TXT) ;
 D SETPC^W4HZPCFN($G(PRINT),$G(TXT))
 Q
 ;
WD(STAM) ;
 Q $$WD^W4HZPCFN
 ;
 ;
PCTEL ;
 N PELE S PELE=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\",7)
 N TEL S TEL=$$TEL(NMB)
 I PELE?.P,TEL'?.P S PELE=TEL
 I PELE'?.P D PCBR(PELE_":   'lh") X LINEPC
 Q
 ;
KTV ; 
 N IR S IR=$$IR^W4HZMST(HZM)
 I IR="TAKEAWAY"!($TR(IR,".","")="TAW") Q
 ;
 N HRAED S HRAED=$$HRAED^W4HZMST(HZM)
 N BAIT S BAIT=$$BAIT^W4HZMST(HZM)
 N DIRA S DIRA=$$DIRA^W4HZMST(HZM)
 N KTV S KTV=$$KTV^W4HZMST(HZM)
 N CNISA S CNISA=$$CNISA^W4HZMST(HZM)
 N KOMA S KOMA=$$KOMA^W4HZMST(HZM)
 ;
 S KTV=$$SPA^%L1FRM(KTV)
 ;
 I HRAED["SODEXO" D PCCMNT(KTV,$$WD) G PCIR
 ;
 I '$$BAITDIRA^W4PRM!$$SF^W4PRM D
 .N ADR S ADR=BAIT_$S(DIRA:"/"_DIRA,1:"")_" "_KTV
 .Q:ADR?.P
 .D PCCMNT(ADR,$$WD)
 ;
 I $$BAITDIRA^W4PRM,'$$SF^W4PRM D
 .I KTV'?.P D PCCMNT(KTV,$$WD)
 .I $L(BAIT)!$L(DIRA) D PCCMNT(DIRA_" : dxic  "_BAIT_" : zia",$$WD)
 ;
PCIR I KTV'["TAKEAWAY",IR'="TAKEAWAY",$TR(IR,".","")'="TAW" D
 .I CNISA'=""!(KOMA'="") D
 ..D PCCMNT(CNISA_":dqipk "_KOMA_" :dnew",$$WD)
 ;
 Q
 ;
 ;
PCCMNT(CMNT,LN,SMALL) ;
 I $G(CMNT)="" Q
 N LINEPC S LINEPC="S TXT="""" D S1"
 N TXT N SM S SM=0
 ;
 N LN1 S LN1=LN\2 I $G(SMALL) S LN1=LN
 D DLG^%L1FRM(CMNT,LN1*$$KFPC)
 ;
 N I F I=1:1 Q:'$D(%CHAST(1,I))  D
 .I '$G(SMALL) S TXT=$G(%MDP("B"))_%CHAST(1,I)_$G(%MDP("N")) D S1 Q
 .S TXT=%CHAST(1,I) D S1 Q
 ;
 X LINEPC
 Q
 ;
 ;
HEADN ;
 I $$PCTIME^W4PRM,'$D(NOTIME) Q
 I $$BONSCR($G(PRINT)) Q
 ;
 N BIGHDN S BIGHDN=$G(@$$^W4PRM@("BIGHDN"))
 ;
 S %MDP("N")=$G(%MDP("N"))
 S %MDP("B")=$G(%MDP("B"))
 S %MDP("BB")=$G(%MDP("BB"))
 S %MDP("RL")=$G(%MDP("RL"))
 S %MDP("CUT")=$G(%MDP("CUT"))
 ;
 D KAV2
 ;
 N %MDP D DEFMDP(PRINT)
 ;
 I $$HZMRKZ^W4PRM=2 D
 .Q:PRINT'["-"
 .N MDP S MDP=$P(PRINT,"-",2)
 .D PC^W4HZMR(PRINT)
 ;
 I $$QNPARHZ^W4PRM,$G(QPAR(PRINT)) D
 .;;D PCBR(QPAR(PRINT)_" : oeaa mihixt")
 .N TXT S TXT=$$HBR^%L1FRM(QPAR(PRINT)_" : oeaa zepn",$$WD\2*$$KFPC)
 .S TXT=$G(%MDP("B"))_TXT_$G(%MDP("N")) D S1
 ;
 N MKLD S MKLD=""
 I $G(%SCV("MS","MKBL"))'="" D
 .S MKLD=$G(@$$^W4GL("NAME")@(%SCV("MS","MKBL"),1))
 ;
 I $G(@$$^W4PRM@("MLZ")) D
 .N A S A=$G(@$$^W4GL("P1MLZ")@(HZM)) Q:A=""
 .S MKLD=$G(@$$^W4GNAME@(A,1))
 ;
 D LL
 ;
 S TXT=$$HBR^%L1FRM(MKLD,$$WD-1) D S1
 ;
 I $$^W4MSD(NMB) D
 .N BB S BB=0 I $G(@$$^W4PRM@("TBLBB")) S BB=1
 .D PCBR($J(NMB,3)_" :"_$$PC^W4DICTBL,BB)
 .N MAZMIN S MAZMIN=$$MAZMIN^W4HZTH(HZM)
 .I $G(@$$^W4PRM@("MAZMINDN")) D PCMAZMIN(MAZMIN)
 ;
 D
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
 I $$MSPYOM^W4PRM,$$^W4MSD(NMB)!'$$ZAHI^W4PRM D MSPYOM
 ;
 I $$ITRA^W4HZMST(HZM)>1,$$HZAFTPAY^W4PRM!$G(@$$^W4PRM@("HZLOSHUL")),'$$^W4HZMH(HZM) D
 .D PCB("! dnley `l dpnfd !",1)
 ;
 I $$^W4MSL(NMB),$$WOLT(HZM) D PCWOLT(HZM) ; -- 16/02/23
 ;
 I $D(P1HZDH) F I1=1:1:3 D PCB("diegc dpnfd") K P1HZDH
 ;
 I $$TAW^W4DLPK(NMB),$G(@$$^W4PRM@("TAWHRKOT")),$L($G(@$$^W4PRM@("TAWHR"))) D TAWHRKOT
 ;
 I $$GETP^%W1PRM("CONTINORD") D
 .D PCB("")
 .D PCBR("------  jynd  -----")
 .D KILL^%W1PRM("CONTINORD")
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
 D PCB^W4HZPCFN(TX,$G(BB))
 Q
 ;
PCBC(TX,BB)
 D PCBC^W4HZPCFN(TX,$G(BB))
 Q
 ;
PCSTB(TX,BB)
 D PCSTB^W4HZPCFN(TX,$G(BB))
 Q
 ;
KIOSK(HZM) ;
 Q $$PAIDIT(HZM)
 ;
PAIDIT(HZM) ; 
 N NMB S NMB=$$NMB^W4HZMST(HZM)
 Q $$PAIDITN(NMB)
 ;
PAIDITN(NMB) ;
 I $$^W4KIOSKO(NMB) Q 1 
 Q 0 
 ;
WOLT(HZM) ; 
 I $$WOLT^W4HZMST(HZM) Q 1
 N TX S TX=$$SPA^%L1FRM($$HRAED^W4HZMST(HZM))
 I $$SPA^%L1FRM($P(TX,":",2))="WOLT" Q 1
 Q 0
 ;
KFPC(STAM) ;
 Q $$KFPC^W4HZPCFN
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
DAKOT(IR,AZOR) ;
 N DAKOT
 I $G(AZOR),$D(@$$^W4GL("W4PLGN")@(1,"DESCR",AZOR))#2 D  Q DAKOT
 .S DAKOT=$P($G(@$$^W4GL("W4PLGN")@(1,"DESCR",AZOR,1)),"\",2)
 ;
 I '$L($G(IR)) G ENDDK
 N INDIR S INDIR=$$INDIR(IR)
 I INDIR,$P($G(@$$^W4GL("P1IR")@(INDIR,1)),"\",2) Q $P($G(@$$^W4GL("P1IR")@(INDIR,1)),"\",2)
ENDDK Q $G(@$$^W4PRM@("TIMEHZ"),30)
 ;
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
KAV2 ;
 I $$BONSCR($G(PRINT)) Q
 N TXT S TXT=""
 S TXT="" D S1
 S TXT=$TR($J("",$$WD)," ","=") D S1 ; --- WAS S2 ; 14/06/18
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
 .S NI=$G(^(N)) S:NI[")" NI=$P(NI,")",2)
 Q N
 ;
XPMOD(PRINT) ;
 Q $$XPMOD^W4HZPCFN($G(PRINT))
 ;
MVALL(STAM)
 Q $$MVALL^W4HZPCFN
 ;
REDADD(STAM) ;
 Q $$REDADD^W4HZPCFN
 ;
DEFMDP(PRINT) ;
 D DEFMDP^W4DEFPRN($G(PRINT))
 Q
 ;
CUT(PRINT) ;
 D CUT^W4HZPCFN($G(PRINT))
 Q
 ;
NEWPC(STAM)
 Q '$$OLDPC^W4PRM
 ;
DISPATH(STAM) ;
 Q ($G(P1HZHB1)="M")
 ;
PCKAV(STAM) ; 
 Q '$G(@$$^W4PRM@("NOHDKAV"))
 ; 
KAV(STAM) ; 
 I $$BONSCR($G(PRINT)) Q
 N TXT
 S TXT=$G(%MDP("B"))_$TR($J("",$$WD\2*$$KFPC)," ","-")_$G(%MDP("N"))
 D S1 
 Q 
 ;
NOSHULAM(HZM) ; 
 N HZML S HZML=$$HZMLAK^W4HZMST(HZM)
 I $E(HZML)="W",$$CODTS^W4HZMST(HZM)=3,$$ITRA^W4HZMST(HZM)>.5,'$P($G(@$$^W4ORD@(HZM,"CB")),"\",4),'$$^W4HZMH(HZM) D
 .N TXT D KAV 
 .D PCBC("! dnley  `l  dpnfd",1)
 .D PCBC("")
 .D PCBC("! xeyi` lawl dpkdl",1)
 ;
 Q 
 ;
BONSCR(PRINT) ; 
 I $$BONSCR^W4PRM,$G(PRINT),$$SUGDEV^W4HZMPC(PRINT)=0 Q 1
 Q 0 
 ;
BIGINV(STAM) ; 
 Q $G(@$$^W4PRM@("BIGINV")) 
 ;
DAHUY(HZM) ;
 N IR S IR=$$IR^W4HZMST(HZM)
 N AZOR S AZOR=$$AZOR^W4HZMST(HZM)
 N SHA S SHA=$$SHAA^W4HZMST(HZM)
 N TVAH
 S TVAH=60 
 I $G(@$$^W4PRM@("TVHKZR")) S TVAH=5
 I $H<$$^%L1DC($$TRH^W4HZMST(HZM),3)!(SHA*60+$P(SHA,":",2)-($P($H,",",2)\60)-TVAH>$$DAKOT(IR,AZOR)),SHA>$$SHAAZ^W4PRM Q 1
 Q 0
 ;
INVHZ() ; 
 Q $$INVHZ^W4PRM 
 ;
 ;
PCMAZMIN(MAZMIN) ; 
 I $G(MAZMIN)="" Q
 I $$HZM^W4MSL(HZM),'$$COMPANY^W4SHPORD Q
 N DL,TX S DL=10*$$KFPC
 X LINEPC 
 S TX=$$HBR^%L1FRM(MAZMIN,DL)_" :oinfnd"
 D PCBR(TX)
 ;
 I $G(@$$^W4PRM@("QUESMS")) D
 .N PELE S PELE=$$LKHN^W4HZMST(HZM) Q:PELE?.P
 .S TX=$$HBR^%L1FRM(PELE,DL)
 .D PCBR(TX)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
