W4HZTM ;                                                               [ 24.08.15 13:34 ] [ 22.05.15 10:34 ] [ 31.03.15 12:34 ]
 N IET,ITS,SHM,FRST,%FNAME,%GETIN,I,USK
 ;-------------- TM ----------------------
 S IET="ETTM",ITS=1,SHM="TM",P1HZTM=""
 I '$G(TM) S TM=$G(@$$^W4ORD)+1
 I $G(@$$^W4PRM@("MM")) S P1TNOPR=""
 F I=1:1:4 S USK(I)=1
 I $D(@$$^W4ORD@(HZM,"ETTM")) G P1 ;----- HAETEK
 ;;**;;S %SCRN=HZSCR,FRST=1,%FNAME="PSL",%FNAME("END")="ZMANS" D GETF^%L1SC Q:%BS
 S @$$^W4ORD@(HZM,"TM")=@$$^W4THZ@("TM") D ^W4KHM(HZM) ;-- BITUL STAR. TM
 ;
 ;------ T.VX.--------------------------------------
P1 D ^W4MDPPC
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
P2 S (GLBV,GLBV1)=$$^W4ORD_"(HZM)"
 S NMB=$$NMB^W4HZMST(HZM)
 S I=0 N MAKOR
 K @$$^W4MAIN("TMPS111")
 ;
 I '$$^W4CLOSE(HZM) D
 .I $D(P1HZHB)&$$PTCA(HZM)!($D(P1HZHB2)&'$G(@$$^W4PRM@("NOPTASR"))) D
 ..I $L(PRINT) D ^W4SETPC(PRINT,$G(%MDP("P")))
 ;
 I $G(P1HZHB1)="B" D  G END ;-- TLUSH BITUL
 .N MLZR,MNL,MAKOR,N S MAKOR=0
 .S N="" F  S N=$O(@$$^W4ORD@(HZM,"BIT",N)) Q:N=""  I '$D(@$$^W4ORD@(HZM,"BIT",N,"PC")) D  Q
 ..S MNL=$P(@$$^W4ORD@(HZM,"BIT",N),"*",2)
 ..S MLZR=$P(@$$^W4ORD@(HZM,"BIT",N),"*",1)
 ..I MLZR=""!(MLZR=MNL) S MLZR=MNL,MNL=""
 .I MLZR="" S MLZR=$$^W4MLZR(HZM)
 .D W("lehia yelz   ",1)
 .D W($$^%L1DC($H,1)_"  "_$$T^%L1TIME($P($H,",",2))_" dqtcd onf    ",0)
 .D W(HZM_" 'qn dpnfd",1) D W("",0)
 .D W($$SHORT^W4NAME(MLZR)_" "_MLZR_$$PC^W4WAITER,1)
 .I MNL'="" D W($$SHORT^W4NAME(MNL)_" "_MNL_" ldpn",1)
 .D W("",0)
 .D W(NMB_" "_$$PC^W4DICTBL,1)
 .D W("",0)
 .D ^W4HZTH
 ;
 I $G(P1HZHB1)="H" D  G END ;-- TLUSH HANAHA
 .N MLZR,MAKOR,N S MAKOR=0
 .S N="" F  S N=$O(@$$^W4ORD@(HZM,"HNH",N)) Q:N=""  I '$D(@$$^W4ORD@(HZM,"HNH",N,"PC")) D  Q
 ..S MLZR=$P(@$$^W4ORD@(HZM,"HNH",N),"*",2)
 .I MLZR="" S MLZR=$$^W4MLZR(HZM)
 .D W("dgpd yelz   ",1)
 .D W($$^%L1DC($H,1)_"  "_$$T^%L1TIME($P($H,",",2))_" dqtcd onf    ",0)
 .D W(HZM_" 'qn dpnfd",1) D W("",0)
 .D W($$SHORT^W4NAME(MLZR)_" "_MLZR_$$PC^W4WAITER,1)
 .D W("",0)
 .D W(NMB_" "_$$PC^W4DICTBL,1)
 .D W("",0)
 .D ^W4HZTH
 ;
 K ^LEVD("TM")
 ;
 I $D(P1TNOPR) G:$D(P1HZTM)&$G(@$$^W4PRM@("NOTM")) HMK D  G END
 .D ASRWR^W4HZTH
 ;
 D KOT ;---> ^W4MKR
 I '$D(BLIPR) D KOTT
 ;
 S %SCRN=HZSCR
 ;
 I $D(P1HZHB2),"2367"[+$$CLOSE^W4HZMST(HZM),'$G(TMASR),'$G(@$$^W4PRM@("NOTM"))!'$$MSL^W4HZMST(HZM) D  G END  ;-- HESBON ASHRAI ONLY
 .S ^LEVD("TM",3)=""
 .S SM=1 S:$$CLOSE^W4HZMST(HZM)<4!($G(P3T)=3) MAKOR=1
 .D ^W4INP,HEADNA^W4HZTH K P1HZHB2
 ;
 S ^LEVD("TM",4)=""
 D ^W4HZTH
 ;
HMK ;I $D(P1HZTM),$$CLOSE^W4HZMST(HZM)>4 D  ;---- HADP HAETEK H-A AHAREJ TM
 .I %MDP("GWPC")=80 Q
 .S ^LEVD("TM",5)=""
 .N IET,ITS,SHM,FRST,%FNAME,%GETIN,I,P1HZTM,P1HZHB,P1HZHB2
 .S IET="ETHB2",ITS=4,SHM="NCAB",P1HZHB2=""
 .Q:$D(@$$^W4ORD@(HZM,IET,"PC"))
 .S SM=1,MAKOR=0
 .D ^W4INP,HEADNA^W4HZTH
 .S @$$^W4ORD@(HZM,IET,"PC")="" K P1HZHB23
 ;
 I $D(P1HZTM),$$SHULA^W4HZMST(HZM)&'$$SHUL^W4HZMST(HZM) D PCHB2 G END
 ;
 ;;I $D(P1HZTM),$$CLOSE^W4HZMST(HZM)=1,$$CODTS^W4HZMST(HZM)=4 D
 .I %MDP("GWPC")=80 S P1TNOPR=""
 .I $G(@$$^W4PRM@("DMSHMZ")) D  ;-- DMEJ SHERUT --> MEZUMAN OTOMATI
 ..N NOPETEK,SUGT,MZM,NCAB,NOV
 ..S NCAB=$S($G(@$$^W4ORD@(HZM,"ETHB")):^("ETHB"),1:$ZP(@$$^W4GL("P1HB")@(999999))+1)
 ..D GA^W4SCREF(HZSCR,$$^W4ORD_"(HZM)")
 ..S MZM=DMSH,SUGT=1
 ..S (HNHS,HNHO)=HNH,NOPETEK="",NOV=""
 ..D P1^W4T
 .;
 .K %SC("END") I '$G(SHULA) S %SC("END")="F4"
 .D ^W4T(HZM,1)
 ;
 ;
HMK1 ;;I $D(P1HZTM),$$CLOSE^W4HZMST(HZM)<4!($$CLOSE^W4HZMST(HZM)>5) D  ;-- HADP HMK ( IF MEZ - FICT )
 I $D(P1HZTM),$$SHULA^W4HZMST(HZM)<$$TSHL^W4HZMST(HZM) D  ;-- HADP HMK ( IF MEZ - FICT )
 .I '$D(%MDP) D ^W4MDPPC
 .;;I $$CLOSE^W4HZMST(HZM)=3,'$$DEFIND^W4HZMST(HZM,"V") Q
 .
 .S ^LEVD("TM",6)=""
 . ;---- HADP HMK ----
 .N IET,ITS,SHM,FRST,%FNAME,%GETIN,I,P1HZTM,P1HZHB,P1HZHB2,P1HZHB3,MAKOR
 .;;I $G(@$$^W4PRM@("NOTM")) N P1TNOPR,BLIPR
 .N P1TNOPR,BLIPR
 .S IET="ETHB",ITS=2,SHM="HB",SHET=1,MAKOR=0
 .I '$$ITRA^W4HZMST(HZM) S P1HZHB=""
 .I $$ITRA^W4HZMST(HZM) S P1HZHB3=""
 .S HB=$S($G(@$$^W4ORD@(HZM,IET)):^(IET),1:$O(@$$^W4GL("P1HB")@(9999999),-1)+1)
 .Q:$D(@$$^W4ORD@(HZM,IET,"PC"))
 .I '$D(@$$^W4ORD@(HZM,IET)) S MAKOR=1
 .I $D(@$$^W4ORD@(HZM,IET)),'$D(@$$^W4ORD@(HZM,IET,"PC")) S MAKOR=2
 .
 .D KOT,KOTT
 .D ^W4HZTH
 .I '$D(P1HZHB3) S @$$^W4ORD@(HZM,IET,"PC")=""
 .K P1HZHB3
 ;
END I $G(HZM) D ^W4GIBHZ(HZM)
 ;
 K P1HZTM,P1HZHB,P1HZHB1,P1HZHB2,P1HZHB3,P1HZHB5
 Q
 ;
 ;
KOT ;------------  KOTERET SHEL MISMACH  --------
 N %SCRN,IJ,T
 D ^W4MDPPC
 ;
 N GW S GW=40
 N NESEK S NESEK=$$SPA^%L1FRM($TR($G(@$$^W4PL@("ESEK",1)),"#_",""))
 S %SCV("MS","NESEK")=$G(%MDP("BB"))_$$CENTRB^%L1FRM(NESEK,GW)_$G(%MDP("N"))
 I $L(NESEK)>19 S %SCV("MS","NESEK")=$$CENTR^%L1FRM(NESEK,GW)
 ;
 S %SCV("MS","KTESEK")=$G(@$$^W4PL@("ESEK",2))
 S %SCV("MS","TESEK")=$G(@$$^W4PL@("ESEK",3))
 S %SCV("MS","MESEK")=$G(@$$^W4PL@("ESEK",4))
 ;
 N MSD S MSD=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\",3)
 I $G(MSD) D
 .S %SCV("MS1",37)=$G(MSD)
 .S %SCV("MS1",38)=$G(@$$^W4GL("P1MSD")@(MSD))
 ;
 S %SCV("MS","THPK")=$$^%L1DC($H,1)
 S %TIM=$ZD($H,"24:60") S %SCV("MS","SHPK")=%TIM
 D ^W4IN
 ;
 ;
 I $D(P1HZHB)!$D(P1HZHB2)!$D(P1HZHB1),'$$MSL^W4HZMST(HZM) D
 .N T S T=$P($G(@$$^W4ORD@(HZM,"CB")),"\",7)
 .S %SCV("MS1",27)=$S(T:$$T^%L1TIME($P(T,",",2))_" "_$$^%L1DC(T,1),1:%TIM_"  "_$$^%L1DC($H,1))
 ;
 I '$$^W4CLOSE(HZM) S MAKOR=$S($D(P1HZTM):2,1:1) G SCV
 I $G(MAKOR)=2 G SCV
 ;
 I $D(IET) S MAKOR='$D(@$$^W4ORD@(HZM,IET))
 ;
 I $D(P1HZHB2),$$CLOSE^W4HZMST(HZM)<4 S MAKOR=1 G SCV
 ;
 S MAKOR=0
 ;
SCV I $D(P1HZTM),'$G(TM) S TM=$$TM^W4HZMST(HZM)
 I 'MAKOR D
 .S %SCV("MS","MKET")="wzrd",MAKOR=0
 .S %SCV("MS","MISPAR")=$G(@SHM)
 ;
 I $G(MAKOR)=2 D
 .S %SCV("MS","MKET")="xewn",MAKOR=0
 .S %SCV("MS","MISPAR")=$G(@SHM)
 ;
 I MAKOR D ^W4MKR ;---------  MAKOR ----- ( P1HZTM FROM ^W4DLVORD)
 ;
 I $D(P1HZHB2) S %SCV("MS","MISPAR")="",%SCV("MS","MKET")=""
 ;
 I '$G(NMB) S NMB=$$NMB^W4HZMST(HZM)
 ;
 I $G(@$$^W4PRM@("NOTM")),$D(P1HZTM),$$CODTS^W4HZMST(HZM)'=4 Q
 ;
 D
 .I $$HZM^W4MSL(HZM) D
 ..S %SCV("MS1",26)=$$TRH^W4HZMST(HZM)
 ..S %SCV("MS1",27)=$$SHAA^W4HZMST(HZM)
 .S %SCV("MS1",33)="'qn"
 .S %SCV("MS","NDOC")=""
 .I $D(P1HZTM)!$G(TMASR) S %SCV("MS","NDOC")="gelyn zcerz" Q
 .
 .I $D(P1HZHB),$$SHUL^W4HZMST(HZM) S %SCV("MS","NDOC")="dlaw"_$S($G(@$$^W4ORD@(HZM,"ETHBL")):"",1:"/qn zipeayg") Q
 .
 .I $D(P1HZHB1) S %SCV("MS","NDOC")=$S(P1HZHB1="M":$S($D(P1HZHB1("R")):"glynl mihixt fekix",1:"glynl"),1:HZM_" dpnfd mekiq") Q
 .
 .I $D(P1HZHB2)!$D(P1HZHB),'$$SHUL^W4HZMST(HZM),$$SHULA^W4HZMST(HZM) D  Q
 ..S %SCV("MS1",33)=""
 ..S %SCV("MS","MISPAR")=""
 ..S %SCV("MS","NDOC")="i`xy` oeayg"
 .
 .I $D(P1HZHB2),$$SHUL^W4HZMST(HZM) D  Q
 ..S %SCV("MS","NDOC")="dlaw/qn zipeayg"
 .
 .I $D(P1HZHB3) S %SCV("MS","NDOC")=$S($$ITRA^W4HZMST(HZM):"zipeayg",1:"dlaw/qn zipeayg")
 ;
 I $G(P1HZHB1)="M"&($L(NMB)<4) S %SCV("MS","NDOC")="xw'vl"
 ;
 F IJ="TRH","NMB","NAME","KTV","BAIT","DIRA","KOMA","CNISA","SHAA","CMNT","HZM" D
 .S %SCV("MS",IJ)=$G(@IJ)
 ;
 S %SCV("MS1",51)=$$NMB^W4HZMST(HZM)
 S %SCV("MS1",53)=$$SOAD^W4HZMST(HZM)
 S %SCV("MS1",55)=$$LKHN1^W4HZMST(HZM)
 ;
 I $P($G(@$$^W4ORD@(HZM,"HR2")),"\\",8),$$MSL^W4HZMST(HZM) D
 .S %SCV("MS1",56)=$$HBR^%L1FRM($P($G(@$$^W4ORD@(HZM,"HR2")),"\\",8),5)_" : meid zligzn" ;-- MIS HAZMANA MI THILAT HAJOM
 ;
 I $$HZM^W4MSL(HZM) D
 .S %SCV("MS1",59)=$$MAZMIN^W4HZTH(HZM)
 .S %SCV("MS1",75)=$S($$TELA^W4L(NMB):$$TELA^W4L(NMB),$$TELB^W4L(NMB):$$TELB^W4L(NMB),1:NMB)
 .S %SCV("MS1",77)=$$PELE^W4HZMST(HZM) ;-- PELE
 .S %SCV("MS1",60)=$$KTV^W4HZMST(HZM)
 .S %SCV("MS1",61)=$$BAIT^W4HZMST(HZM)
 .S %SCV("MS1",62)=$$KOMA^W4HZMST(HZM)
 .S %SCV("MS1",63)=$$DIRA^W4HZMST(HZM)
 .S %SCV("MS1",64)=$$CNISA^W4HZMST(HZM)
 .S (IR,%SCV("MS1",65))=$$IR^W4HZMST(HZM)
 .S %SCV("MS1",67)="" I $L(IR) S %SCV("MS1",67)=$$AZOR^W4HZGT(NMB)
 ;
 D TOCUSNAME
 ;
 S HRAED=$$HRAED^W4HZMST(HZM)
 I $$HZM^W4MSD(HZM) S HRAED=""
 S %SCV("MS1",81)=$E(HRAED,$L(HRAED)-37,$L(HRAED))
 S %SCV("MS1",82)=$E(HRAED,$L(HRAED)-75,$L(HRAED)-38)
 ;
 S %SCV("SCRN")=$S($$^W4MSL(NMB):"KOT",1:"KOTMS")
 S %SCV("SC")=$G(I,1),%SCV="V"
 ;
 I $$POS^W4MTAW S %SCV("SHP")="KOTMS5v"
 ;
 I %SCV("SCRN")="KOTMS",$L($G(@$$^W4GL("PL")@("ESEK",1)))>20,$G(%MDP("GWPC"))'>40 D
 .I $$POS^W4MTAW S %SCV("SHP")="KOTMS6v" Q
 .S %SCV("SHP")="KOTMS1v" Q
 ;
 I $G(@$$^W4PRM@("MSPYOM")),$L(NMB)<4 D
 .S %SCV("MS1",85)=$G(%MDP("BB"),%MDP("B"))_" "_$P($G(@$$^W4GL("P1H")@(P1DZ,HZM)),",")_" : inei 'qn "_%MDP("N")
 .S %SCV("SHP")="KOTMS3v"
 ;
 I $D(P1HZTM)!($G(P1HZHB1)="M"&$$^W4MSL(NMB))!($G(@$$^W4PRM@("NOTM"))&$$^W4MSL(NMB)) D
 .S %SCV("SHP")="KOTTMv"
 ;
 N SHP S SHP=$S($G(%SCV("SHP"))["KOTTM":"KOTTM",1:%SCV("SCRN"))
 ; -------------- NOT FROM ^SHP !!!!!!!!!!!!!!!!!!!!!!!! ---------------------
 D ^W4SHPORD(SHP)
 ;
 D SCH^W4SCV
 S I=$ZP(@$$^W4MAIN("TMPS111")@(99999)) K %SCV
 Q
 ;
 ;
KOTT ;
 N GW S GW=$G(%MDP("GWPC")) I GW<40 S GW=40
 ;
 I $G(@$$^W4PRM@("MM")),$G(P1HZHB1)="M" D
 .S TXT=$TR($J("",14)," ","-")_" zecrqn "_$TR($J("",14)," ","-")_" _" D S1
 .I $$MSD1(HZM,$$^W4ORD_"(HZM)")
 .N N S N="" F  S N=$O(MMSD(N)) Q:N=""  S TXT=%CLI_$J(MMSD(N),18)_%CCL D S1
 .K MMSD
 ;
 D
 .N LKHN S LKHN=$$LKHN^W4HZMST(HZM)
 .I LKHN,$L(LKHN)>3,$$HZM^W4MSD(HZM),'$$SHULA^W4HZMST(HZM) D
 ..S TXT="<B>"_$J($$LKHN^W4HZMST(HZM)_" : gewl 'qn",GW-2\2)_"<N>" D S1
 ..S TXT="<B>"_$J($$LKHN1^W4HZMST(HZM)_" : gewl my",GW-2\2)_"<N>" D S1
 ;
 I $D(P1HZTM) D
 .N CMNT,HRAED
 .N GW1 S GW1=GW-2
 .S CMNT=$$CMNT^W4HZMST(HZM)
 .I CMNT'="" D
 ..S TXT="<B>"_$J(": zaezkl zexrd",GW1\2)_"<N>" D S1
 ..D DLG^%L1FRM(CMNT,GW1)
 ..N J F J=1:1 Q:'$D(%CHAST(1,J))  D
 ...S TXT=%CHAST(1,J) D S1
 ..S TXT="" D S1
 .S HRAED=$$HRAED^W4HZMST(HZM)
 .I $L(HRAED) D
 ..S TXT="<B>"_$J(": dpnfdl zexrd",GW1\2)_"<N>" D S1
 ..D DLG^%L1FRM(HRAED,GW1)
 ..N J F J=1:1 Q:'$D(%CHAST(1,J))  D
 ...S TXT=%CHAST(1,J) D S1
 ;
 I GW<80 D
 .S TXT=$S($G(TMASR)!$D(P1HZHB1("R")):" zenk ",1:" mekq ")
 .S TXT=TXT_":------- hixt xe`ze cew -------:"
 .D S1
 Q
 ;
S1 ;
 S @$$^W4MAIN("TMPS111")@($O(@$$^W4MAIN("TMPS111")@(99999),-1)+1)=TXT
 K TXT Q
 ;
PTCA(HZM) ;
 N SHUL,CA
 S SHUL=$$SHUL^W4HZMST(HZM) I 'SHUL Q 0
 S CA=$P($G(@$$^W4ORD@(HZM,"CB")),"\",4) I 'CA Q 1
 I SHUL'>CA,$G(@$$^W4PRM@("NOPTCA"))=1 Q 0
 Q 1
 ;
W(TXT,PR) ;
 I '$D(TS0)!'$D(TSS) D ^%L1TS
 D ^W4SETPC($G(PRINT),$S(PR:$G(%MDP("B")),1:$G(%MDP("N")))_$J($TR(TXT,TS0,TSS),GWPC-2\(1+PR))_$G(%MDP("N")))
 Q
 ;
MSD1(HZM,GLB) N N,MM K MMSD S N="",MM="",MS=""
 F  S N=$O(@GLB@(N)) Q:N=""  I N?1N.N D
 .I $P($G(^(N)),"\")?1":"1N.N S MS=$E($P(^(N),"\"),2,4) I MS,'$D(MMSD(MS)) D
 ..S MMSD(MS)=$G(@$$^W4GL("P1MSD")@(MS))
 ..S MM=MM_$G(@$$^W4GL("P1MSD")@(MS))_" "_MS_";"
 Q $E(MM,1,$L(MM)-1)
 ;
PCHB2 ;
 N P1HZTM,P1HZHB,P1HZHB2,P1HZHB3,P1TNOPR,BLIPR,SM,HB2,NCAB,MAKOR
 S SM=1,MAKOR=0 S:$$CLOSE^W4HZMST(HZM)<4!($G(P3T)=3) MAKOR=1
 S P1HZHB2="",SHM="HB2",ITS=4,IET="ETHB2"
 D KOT,^W4HZTH
 Q
 ;
TOCUSNAME ;
 N TOCUS,VT S TOCUS=""
 I $G(@$$^W4ORD@(HZM,"TOCUSNAME"))=1 D
 .N VT S VT="" F  S VT=$O(@$$^W4ORD@(HZM,"TOCUSNAME",VT)) Q:VT=""  D
 ..S TOCUS=$P($G(^(VT,1)),"\")
 ;
 I TOCUS'?.P S %SCV("MS1",80)=TOCUS_" 'akl" Q
 ;
 S TOCUS=$S($$HRA2^W4HZMST(HZM)["'akl":$$HRA2^W4HZMST(HZM),1:"")
 I TOCUS?.P,$$LKHN1^W4HZMST(HZM)'?.P D
 .S TOCUS=$$LKHN1^W4HZMST(HZM)
 S %SCV("MS1",80)=$$RPL^%L1FRM(TOCUS,"'akl","")
 I $L(%SCV("MS1",80)) S %SCV("MS1",80)=%SCV("MS1",80)_" 'akl"
 Q
