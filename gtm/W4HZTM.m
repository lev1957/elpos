W4HZTM ;  [ 23.08.26 10:23 ] [ 18.06.26 10:05 ] [ 04.03.26 18:02 ] 
 N IET,ITS,SHM,FRST,%FNAME,%GETIN,I,USK,%W1LNG
 I $$ENG D ENG^%W1LNG
 ;-------------- TM ----------------------
 S IET="ETTM",ITS=1,SHM="TM",P1HZTM=""
 I '$G(TM) S TM=$G(@$$^W4ORD)+1
 I $G(@$$^W4PRM@("MM")) S P1TNOPR=""
 ;
 F I=1:1:4 S USK(I)=1
 I $D(@$$^W4ORD@(HZM,"ETTM")) G P1 ;----- HAETEK
 S @$$^W4ORD@(HZM,"TM")=$G(@$$^W4THZ@("TM")) D ^W4KHM(HZM) ;-- BITUL STAR. TM
 ;
 ;------ T.VX.--------------------------------------
P1 D MDPPC
P2 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $$^W6,$$NOPCLOAZ^W4PRM D PUT^%W1PRM("LNG","H") 
 ;
 I $$WOLT^W4HZMST(HZM),$$NOPCWOLT,'$$ETEK(HZM) S P1TNOPR=""
 I $$^W4KIOSKO(HZM),'$G(%ARG("PCHB")),$G(@$$^W4PRM@("NOKSKHB")),$G(P1HZHB1)'="M",'$$ETEK(HZM) S P1TNOPR=""
 I $$^W4KIOSKO(HZM),$G(@$$^W4PRM@("NOKSKHB"))=2,$G(P1HZHB1)="M" S P1TNOPR=""
 I $G(@$$^W4PRM@("NOPCMKR")),'$$^W4CLOSE(HZM) S P1TNOPR=""
 I $G(@$$^W4PRM@("NOPCDLV")),'$$^W4CLOSE(HZM),$$HZM^W4MSL(HZM),$$WEBORD^W4HZMST(HZM),$D(P1HZHB)!$D(P1HZHB2) S P1TNOPR=""
 I $G(P1HZHB1)="M",$$TMMSL^W4PRM S P1TNOPR=""
 I $G(@$$^W4PRM@("ASR"))=-1,$D(P1HZHB2),'$G(@$$^W4ORD@(HZM,"ETHB2")) S P1TNOPR=""
 ;
 I $G(@$$^W4PRM@("NOPCWEB")),$D(P1HZHB)!$D(P1HZHB2)!$D(P1HZHB3),$$WEBORD^W4HZMST(HZM) D
 .I $$ETEK(HZM) Q
 .S P1TNOPR=""
 ;
 S (GLBV,GLBV1)=$$^W4ORD_"(HZM)"
 I $$HSBHBR^W4PRM,'$D(HSBENG) S %W1LNG="H"
 ;
 S NMB=$$NMB^W4HZMST(HZM)
 S I=0 N MAKOR
 K @$$^W4MAIN("TMPS111")
 ;
 ;;S ^AA("W4HZTM",HZM,"PTM")=0
 I '$$^W4CLOSE(HZM) D
 .;;S ^AA("W4HZTM",HZM,"PTM")=.5
 .I $D(P1HZHB)&($$PTCA(HZM)!$$MZM^W4HZMST(HZM))!($D(P1HZHB2)&'$G(@$$^W4PRM@("NOPTASR"))) D
 ..;;S ^AA("W4HZTM",HZM,"PTM")=1
 ..Q:$D(P1TNOPR)
 ..I $P($G(@$$^W4ORD@(HZM,"CB")),"\",4),$$^W4KIOSKO(HZM) Q
 ..I $G(@$$^W4PRM@("AUTOMZM")),$$MZM^W4HZMST(HZM),$E($$HZMLAK^W4HZMST(HZM))="W" Q
 ..;;I $$HZM^W4MSL(HZM),'$$TAKEAWAY^W4HZMST(HZM)!($D(@$$^W4ORD@(HZM,"SGMZAUTO"))),'$$GETP^%W1PRM("CLSDAY") Q
 ..I $$HZM^W4MSL(HZM),$D(@$$^W4ORD@(HZM,"SGMZAUTO")),'$$GETP^%W1PRM("CLSDAY") Q
 ..I $$HZM^W4MSL(HZM),$$MZMK^W4KIOSKO(HZM) Q
 ..;;S ^AA("W4HZTM",HZM,"PTM",$H)=1.5
 ..I $G(@$$^W4PRM@("NOPTDEL")),$$TSHL^W4HZMST(HZM)'>0 Q
 ..I $L(PRINT),'$$MZSM^W4PRM D ^W4SETPC(PRINT,$G(%MDP("P"))) D ^W4PTHDLY
 ;
 I $G(P1HZHB1)="B" D  G END ;-- TLUSH BITUL
 .N MLZR,MNL,MAKOR,N S MAKOR=0
 .S N="" F  S N=$O(@$$^W4ORD@(HZM,"BIT",N)) Q:N=""  I '$D(@$$^W4ORD@(HZM,"BIT",N,"PC")) D  Q
 ..S MNL=$P(@$$^W4ORD@(HZM,"BIT",N),"*",2)
 ..S MLZR=$P(@$$^W4ORD@(HZM,"BIT",N),"*",1)
 ..I MLZR=""!(MLZR=MNL) S MLZR=MNL,MNL=""
 .I MLZR="" S MLZR=$$^W4MLZR(HZM)
 .
 .I '$$ENG D
 ..D W("lehia yelz   ",1)
 ..D W($$^%L1DC($H,1)_"  "_$$T^%L1TIME($P($H,",",2))_" dqtcd onf    ",0)
 ..D W(HZM_" 'qn dpnfd",1) D W("",0)
 ..D W($$SHORT^W4NAME(MLZR)_" "_MLZR_$$PC^W4WAITER,1)
 ..I MNL'="" D W($$SHORT^W4NAME(MNL)_" "_MNL_" ldpn",1)
 ..D W("",0)
 ..D W(NMB_" "_$$PC^W4DICTBL,1)
 .
 .I $$ENG D
 ..D W("Cancelling coupon",1)
 ..D W("Issue time "_$$^%L1DC($H,1)_"  "_$$T^%L1TIME($P($H,",",2)),0)
 ..D W("Order No."_HZM,1) D W("",0)
 ..D W($$PC^W4WAITER_MLZR_" "_$$SHORT^W4NAME(MLZR),1)
 ..I MNL'="" D W("Manager "_MNL_" "_$$SHORT^W4NAME(MNL),1)
 ..D W("",0)
 ..D W($$PC^W4DICTBL_" "_NMB,1)
 .
 .D W("",0)
 .D ^W4HZTH
 ;
 ;
 I $G(P1HZHB1)="H" D  G END ;-- TLUSH HANAHA
 .N MLZR,MAKOR,N S MAKOR=0
 .S N="" F  S N=$O(@$$^W4ORD@(HZM,"HNH",N)) Q:N=""  I '$D(@$$^W4ORD@(HZM,"HNH",N,"PC")) D  Q
 ..S MLZR=$P(@$$^W4ORD@(HZM,"HNH",N),"*",2)
 .I MLZR="" S MLZR=$$^W4MLZR(HZM)
 .
 .I '$$ENG D
 ..D W("dgpd yelz   ",1)
 ..D W($$^%L1DC($H,1)_"  "_$$T^%L1TIME($P($H,",",2))_" dqtcd onf    ",0)
 ..D W(HZM_" 'qn dpnfd",1) D W("",0)
 ..D W($$SHORT^W4NAME(MLZR)_" "_MLZR_$$PC^W4WAITER,1)
 ..D W("",0)
 ..D W(NMB_" "_$$PC^W4DICTBL,1)
 .
 .I $$ENG D
 ..D W("Discount coupon   ",1)
 ..D W("Issue time "_$$^%L1DC($H,1)_"  "_$$T^%L1TIME($P($H,",",2)),0)
 ..D W("Order No. "_HZM,1) D W("",0)
 ..D W($$PC^W4WAITER_MLZR_" "_$$SHORT^W4NAME(MLZR),1)
 ..D W("",0)
 ..D W(NMB_" "_$$PC^W4DICTBL,1)
 .;
 .D W("",0)
 .D ^W4HZTH
 ;
 ;
 N TMASR 
 S TMASR=0
 I $D(P1HZHB2),$$TMASR^W4PRM S TMASR=1
 ;
 I $D(P1TNOPR) G:$D(P1HZTM)&$$NOTM^W4PRM HMK D  G END
 .D ASRWR^W4HZTH
 ;
 ;;I $D(P1HZHB2) S ^AA("W4HZTM","P1HZHB2-KOT",HZM)="" ; ***
 ;;I $D(P1HZHB2),$D(BLIPR) S ^AA("W4HZTM","P1HZHB2-BLIPR",HZM)="" ; ***
 ;
 D KOT ;---> ^W4MKR
 ;
 I '$D(BLIPR) D KOTT
 ;
 S %SCRN=HZSCR
 ;
 I $D(P1HZHB2),"2367"[+$$CLOSE^W4HZMST(HZM),'$G(TMASR),'$$NOTM^W4PRM!'$$MSL^W4HZMST(HZM) D  G END  ;-- HESBON ASHRAI ONLY
 .S ^LEVD("TM",3)=""
 .S SM=1 S:$$CLOSE^W4HZMST(HZM)<4!($G(P3T)=3) MAKOR=1
 .D ^W4INP,HEADNA^W4HZTH K P1HZHB2
 ;
 ;
 D ^W4HZTH
 ;
HMK ;
 I $D(P1HZTM),'$$ITRA^W4HZMST(HZM),$$NOTM^W4PRM,$$TMMSL^W4PRM G END
 I $D(P1HZTM),$$SHULA^W4HZMST(HZM)&'$$SHUL^W4HZMST(HZM),'$G(@$$^W4PRM@("NOPCASTM")) D PCHB2 G END
HMK1 ;
 I $D(P1HZTM),$$SHULA^W4HZMST(HZM)<$$TSHL^W4HZMST(HZM) D PCHB ;-- HADP HMK ( IF MEZ - FICT )
 ;
END I $G(HZM) D ^W4GIBHZ(HZM)
 ;
 K P1HZTM,P1HZHB,P1HZHB1,P1HZHB2,P1HZHB3,P1HZHB5
 Q
 ;
 ;
KOT ;------------  KOTERET SHEL MISMACH  --------
 N %SCRN,IJ,T
 N GW,GW1 S GW=40,GW1=20
 D MDPPC
 ;
 D KOTPRM
 ;
 S %SCV("SCRN")=$S($$^W4MSL(NMB):"KOT",1:"KOTMS")
 S %SCV("SC")=$G(I,1),%SCV="V"
 I $D(P1HZTM)!($G(P1HZHB1)="M"&$$^W4MSL(NMB))!($$NOTM^W4PRM&$$^W4MSL(NMB)) D
 .S %SCV("SHP")="KOTTMv"
 .I $$DELIS^W4PRM D
 ..N TRH,DT S TRH=$$TRH^W4HZMST(HZM) Q:'TRH
 ..S DT=$$^%L1DC(TRH,3)
 ..N SL,SL1 S SL=$P($G(@$$^W4GL("W4SLPLAN")@(DT,HZM)),"\") Q:'SL
 ..S SL1=$$SPA^%L1FRM($G(@$$^W4GL("P1SL")@(SL)))
 ..I SL1?1N.N1" ".E D
 ...S SL1=$$SP1^%L1FRM(SL1)
 ...S SL1=$P(SL1," ",2,20)
 ..S %SCV("MS1",7)=" "_SL1_" "
 ;
 N SHP S SHP=$S($G(%SCV("SHP"))["KOTTM":"KOTTM",1:%SCV("SCRN"))
 I SHP="KOTTM",'$$ENG D
 .I $G(P1HZHB1)="M",$$MSLKZR^W4PRM S SHP="MSLKZR" Q
 .I $$SHORTPC^W4PRM S SHP="KOTTMS"
 ;
 I SHP="KOTMS",$$ENG S SHP="KOTMSE"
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
 .S %SCV("MS","MKET")=$S($$ENG:"Copy",1:"wzrd")
 .S MAKOR=0
 .S %SCV("MS","MISPAR")=$G(@SHM)
 ;
 I $G(MAKOR)=2 D
 .S %SCV("MS","MKET")=$S($$ENG:"Original",1:"xewn"),MAKOR=0
 .S %SCV("MS","MISPAR")=$G(@SHM)
 ;
 I MAKOR D ^W4MKR ;---------  MAKOR ----- ( P1HZTM FROM ^W4DLVORD)
 ;
 I $D(P1HZHB2) S %SCV("MS","MISPAR")="",%SCV("MS","MKET")=""
 ;
 I '$G(NMB) S NMB=$$NMB^W4HZMST(HZM)
 ;
 I $$NOTM^W4PRM,$D(P1HZTM),$$CODTS^W4HZMST(HZM)'=4 G TM1
 ;
 D DAHUI(HZM)
 ;
 D
 .I $$HZM^W4MSL(HZM) D
 ..S %SCV("MS1",26)=$$TRH^W4HZMST(HZM)
 ..S %SCV("MS1",27)=$$SHAA^W4HZMST(HZM)
 ..I $$ADSHAA^W4PRM S %SCV("MS1",27)=$$MEADSHAA^W4HZMST(HZM)
 .S %SCV("MS1",33)=$S($$ENG:"No.",1:"'qn")
 .S %SCV("MS","NDOC")=""
 .I $D(P1HZTM) D
 ..S %SCV("MS","NDOC")=$S($$ENG:"Delivery Sertificate",1:"gelyn zcerz")
 .;
 .I $D(P1HZHB),$$SHUL^W4HZMST(HZM) D  Q
 ..I '$$ENG S %SCV("MS","NDOC")="dlaw"_$S($G(@$$^W4ORD@(HZM,"ETHBL")):"",1:"/qn zipeayg")
 ..I $$ENG S %SCV("MS","NDOC")=$S($G(@$$^W4ORD@(HZM,"ETHBL")):"",1:"Tax Invoice/")_"Receipt"
 ..S %SCV("MS1",31)=$$TOCUSNAME^W4HZMST(HZM)
 .;
 .I $D(P1HZHB1) D
 ..I P1HZHB1="M",$G(@$$^W4PRM@("MSPYOM")) S %SCV("MS1",58)=$$^W4MSPYOM(HZM)
 ..N ORDNOM S ORDNOM=$$HZM^W4ORD(HZM)
 ..S %SCV("MS","NDOC")=$S(P1HZHB1="M":$S($D(P1HZHB1("R")):"glynl mihixt fekix",1:"glynl"),1:ORDNOM_" dpnfd mekiq")
 ..I $$ENG,%SCV("MS","NDOC")["dpnfd mekiq" S %SCV("MS","NDOC")="Bill to Order "_ORDNOM Q
 ..I $$ENG S %SCV("MS","NDOC")=$S(P1HZHB1="M":$S($D(P1HZHB1("R")):"Item concentration to Dispatcher",1:"To Dispatcher"),1:"Bill to Order "_ORDNOM)
 .
 .S %SCV("MS1",32)=$$DLG($$COMP^W4HZMST(HZM),19)
 .
 .I $D(P1HZHB2)!$D(P1HZHB),'$$SHUL^W4HZMST(HZM),$$SHULA^W4HZMST(HZM) D  Q
 ..S %SCV("MS1",33)=""
 ..S %SCV("MS","MISPAR")=""
 ..I '$$ENG S %SCV("MS","NDOC")="i`xy` oeayg"
 ..I $$ENG S %SCV("MS","NDOC")="Credit Bill"
 ..I $G(TMASR) D NDOCTMASR
 ..S %SCV("MS1",31)=$$TOCUSNAME^W4HZMST(HZM)
 .
 .I $D(P1HZHB2),$G(TMASR) D NDOCTMASR Q
 .
 .I $D(P1HZHB2),$$SHUL^W4HZMST(HZM) D  Q
 ..I '$$ENG S %SCV("MS","NDOC")="dlaw/qn zipeayg"
 ..I $$ENG S %SCV("MS","NDOC")="Tax Invoice/Receipt"
 .
 .I $D(P1HZHB3) D
 ..I '$$ENG S %SCV("MS","NDOC")=$S($$ITRA^W4HZMST(HZM):"zipeayg",1:"dlaw/qn zipeayg")
 ..I $$ENG S %SCV("MS","NDOC")=$S($$ITRA^W4HZMST(HZM):"Invoice",1:"Tax Invoice/Receipt")
 ;
 I $G(P1HZHB1)="M"&($L(NMB)<4) D
 .I '$$ENG S %SCV("MS","NDOC")="xw'vl"
 .I $$ENG S %SCV("MS","NDOC")="To Dispatcher"
 ;
TM1 ;
 F IJ="TRH","NMB","NAME","KTV","BAIT","DIRA","KOMA","CNISA","SHAA","CMNT" D
 .S %SCV("MS",IJ)=$G(@IJ)
 ;
 S %SCV("MS","HZM")=$$HZM^W4ORD(HZM)
 ;
 N MKRDLV S MKRDLV=$$MKRDLV^W4HZMST(HZM)
 S %SCV("MS1",44)=$$MKR1^W3MKR(MKRDLV)
 N ASM S ASM=$$HZMLAKNOM^W4HZMST(HZM)
 I ASM["/" S ASM=$P(ASM,"/",2)
 I ASM["^" S ASM=$P(ASM,"^")
 I $$NEW^W4TRICKR(HZM) S ASM=$$HZLAKNOM2^W4HZMST(HZM)
 S %SCV("MS1",45)=ASM
 ;
 S %SCV("MS1",46)=""
 I $$SAHHZMLK^W4PRM,$$HZM^W4MSL(HZM) D
 .N SHZ Q:$G(NMB)=""
 .S SHZ=0
 .N N S N="" F  S N=$O(@$$^W4GL("W4LINKI")@(NMB,1,N)) Q:N=""  D
 ..I $$DEL^W4DEL(N) Q
 ..I $$^W4HZMH(N) Q
 ..S SHZ=SHZ+1
 .S %SCV("MS1",46)=SHZ
 ;
 S %SCV("MS1",51)=$$NMB^W4HZMST(HZM)
 S %SCV("MS1",52)=""
 N NMTBL S NMTBL=$$^W4SHULHN($$NMB^W4HZMST(HZM))
 I $L(NMTBL) S %SCV("MS1",52)=NMTBL
 S %SCV("MS1",53)=$$SOAD^W4HZMST(HZM)
 ;
 S %SCV("MS1",55)=$$DLG($$LKHN1^W4HZMST(HZM),19)
 I $$HZM^W4MSL(HZM) D
 .S %SCV("MS1",55)=$$DLG($$LKHNM^W4HZMST(HZM),19)
 ;
 I $P($G(@$$^W4ORD@(HZM,"HR2")),"\\",8),$$MSL^W4HZMST(HZM) D
 .I '$$ENG S %SCV("MS1",56)=$$HBR^%L1FRM($P($G(@$$^W4ORD@(HZM,"HR2")),"\\",8),5)_" : meid zligzn" ;-- MIS HAZMANA MI THILAT HAJOM
 .I $$ENG S %SCV("MS1",56)="From start day : "_$$ENG^%L1FRM($P($G(@$$^W4ORD@(HZM,"HR2")),"\\",8),5) ;-- MIS HAZMANA MI THILAT HAJOM
 ;
 I $$HZM^W4MSL(HZM) D
 .S %SCV("MS1",59)=$$MAZMIN^W4HZTH(HZM)
 .S %SCV("MS1",75)="",%SCV("MS1",77)=""
 .I $$NOTEL S %SCV("MS1",51)=""
 .I '$$NOTEL D
 ..S %SCV("MS1",75)=$$TEL($S($$TELB^W4HZMST(HZM):$$TELB^W4HZMST(HZM),$$TELA^W4L(NMB):$$TELA^W4L(NMB),$$TELB^W4L(NMB):$$TELB^W4L(NMB),1:NMB))
 ..S %SCV("MS1",77)=""
 ..I $$PELE^W4HZMST(HZM)'=$$NMBKSK^W4KIOSKO S %SCV("MS1",77)=$$TEL($$PELE^W4HZMST(HZM)) ;-- PELE
 .
 .I '$$NOADR D
 ..S %SCV("MS1",62)=$$SPA^%L1FRM($$KOMA^W4HZMST(HZM))
 ..S %SCV("MS1",64)=$$SPA^%L1FRM($$CNISA^W4HZMST(HZM))
 ..S (IR,%SCV("MS1",65))=$$SPA^%L1FRM($$IR^W4HZMST(HZM))
 ..S %SCV("MS1",67)="" I $L(IR) S %SCV("MS1",67)=$$AZOR(HZM)
 ..D
 ...N TX S TX=$$KTVM^W4HZMST(HZM,2)
 ...I $$BAITDIRA^W4PRM!$$SHORTPC^W4PRM D
 ....S TX=$$KTV^W4HZMST(HZM)
 ....I $$ENG S TX="St' "_TX
 ....I '$$ENG S TX=TX_" 'gx"
 ....S %SCV("MS1",61)=$$BAIT^W4HZMST(HZM)
 ....S %SCV("MS1",63)=$$DIRA^W4HZMST(HZM)
 ...S %SCV("MS1",60)=$$DLG(TX,19)
 .
 .I $$NOADR,'$$TAKEAWAY^W4HZMST(HZM) D
 ..S %SCV("MS1",60)=$$DLG("gelyn",19)
 ;
 ;
 N CMNT S CMNT=$$CMNT^W4HZMST(HZM)
 S %SCV("MS1",83)=""
 S %SCV("MS1",84)=""
 I '$D(P1HZTM)&'($G(P1HZHB1)="M"),'($$NOTM^W4PRM&$$HZM^W4MSL(HZM)) D
 .S %SCV("MS1",83)=$E(CMNT,$L(CMNT)-37,$L(CMNT))
 .S %SCV("MS1",84)=$E(CMNT,$L(CMNT)-75,$L(CMNT)-38)
 ;
 S HRAED=$$HRAED^W4HZMST(HZM)
 S HRAED=$$SPA^%L1FRM(HRAED) ; --- 08.11.22
 ;
 I $$HZM^W4MSD(HZM) S HRAED=""
 S %SCV("MS1",81)=$E(HRAED,$L(HRAED)-37,$L(HRAED))
 S %SCV("MS1",82)=$E(HRAED,$L(HRAED)-75,$L(HRAED)-38)
 ;
 I $$MSPYOM^W4PRM D
 .N GW S GW=$G(%MDP("GWPC"),40)
 .N MSPYOM S MSPYOM=$J($$^W4MSPYOM(HZM),2)
 .N WOLTNMB S WOLTNMB=$$WOLTNMB^W4HZMST(HZM)
 .I WOLTNMB S MSPYOM=WOLTNMB_" WL"
 .S %SCV("MS1",85)=MSPYOM
 ;
 I $D(P1HZHB),$$SHUL^W4HZMST(HZM) D
 .N SUM S SUM=$$TSHL^W4HZMST(HZM)
 .N HB S HB=$$NCAB^W4HZMST(HZM) Q:'HB
 .D ^W4HSBGET(HB,"HMK")
 .N SUML S SUML=$G(W4HSB("LMAM"))
 .I SUML>0,$$USSUM^W4HBMAS(SUML) D
 ..N NOM S NOM=$$GETNOM^W4HBMAS(HB,"HMK")
 ..S NOM=$E(NOM,$L(NOM)-8,$L(NOM))
 ..N TX S TX=""
 ..I 'NOM S TX="ef zipeayg oiba zeneyz qn zekpl oi`"
 ..I NOM S TX=NOM_" : d`vwd xtqn"
 ..S %SCV("MS1",36)=TX
 ;
 ; -------------- NOT FROM ^SHP !!!!!!!!!!!!!!!!!!!!!!!! ---------------------
 ;;M ^AA=%SCV
 D ^W4SHPORD(SHP)
 ;
 D SCH^W4SCV
 S I=$ZP(@$$^W4MAIN("TMPS111")@(99999)) K %SCV
 Q
 ;
 ;
NDOCTMASR ;
 S %SCV("MS","NDOC")=$S($$ENG:"Delivery Sertificate",1:"gelyn zcerz")
 Q
 ;
KOTPRM ; --> %SCV("MS","NESEK"),%SCV("MS","KTESEK"),%SCV("MS","TESEK")
 ;           %SCV("MS1",3) , %SCV("MS1",12), %SCV("MS1",16)
 ;           
 N GW,GW1 S GW=40,GW1=20
 N NESEK S NESEK=$$SPA^%L1FRM($TR($G(@$$^W4PL@("ESEK",1)),"#_",""))
 S NESEK=$$PREP(NESEK)
 ;
 N NIK S NIK=$$SPA^%L1FRM($TR($G(@$$^W4PL@("ESEK",1.5)),"#_",""))
 D
 .I $L(NIK)<GW1 S NIK=$$CENTRB^%L1FRM(NIK,GW) Q
 .I $L(NIK)>(GW1-1),$E(NIK)'?1U S NIK=$E(NIK,$L(NIK)-19,$L(NIK)) Q
 .I $L(NIK)>(GW1-1),$E(NIK)?1U S NIK=$E(NIK,1,GW1)
 ;
 I $L(NIK) D
 .S NIK=$$PREP(NIK)
 .S %SCV("MS1",3)=$G(%MDP("BB"))_NIK_$G(%MDP("N"))
 .S %SCV("MS","NESEK")=$$CENTR^%L1FRM(NESEK,GW)
 ;
 I '$L(NIK) D
 .I $L(NESEK)<GW1 S %SCV("MS","NESEK")=$G(%MDP("BB"))_$$CENTRB^%L1FRM(NESEK,GW)_$G(%MDP("N"))
 .I $L(NESEK)>(GW1-1) S %SCV("MS","NESEK")=$$CENTR^%L1FRM(NESEK,GW)
 ;
 I '$$ENG S %SCV("MS1",12)=$S(NESEK["n""ra":".t.g",1:".n.r")
 ;
 S %SCV("MS1",16)=$$MEUHAD^W4PRM
 ;
 S %SCV("MS","KTESEK")=$$PREP($G(@$$^W4PL@("ESEK",2)))
 S %SCV("MS","TESEK")=$G(@$$^W4PL@("ESEK",3))
 S %SCV("MS","MESEK")=$G(@$$^W4PL@("ESEK",4))
 Q
 ;
 ;
KOTT ;
 N GW S GW=$G(%MDP("GWPC")) I GW<40 S GW=40
 ;
 I $G(@$$^W4PRM@("MM")),$G(P1HZHB1)="M" D
 .I '$$ENG S TXT=$TR($J("",14)," ","-")_" zecrqn "_$TR($J("",14)," ","-")_" _" D S1
 .I $$ENG S TXT=$TR($J("",14)," ","-")_" Restaurants "_$TR($J("",14)," ","-") D S1
 .I $$MSD1(HZM,$$^W4ORD_"(HZM)")
 .N N S N="" F  S N=$O(MMSD(N)) Q:N=""  S TXT=%CLI_$J(MMSD(N),18)_%CCL D S1
 .K MMSD
 ;
 D
 .N LKHN S LKHN=$$LKHN^W4HZMST(HZM)
 .I LKHN,$L(LKHN)>3,$$HZM^W4MSD(HZM),'$$SHULA^W4HZMST(HZM) D
 ..I '$$ENG D
 ...S TXT="<B>"_$J($$LKHN^W4HZMST(HZM)_" : gewl 'qn",GW-2\2)_"<N>" D S1
 ...S TXT="<B>"_$J($$LKHN1^W4HZMST(HZM)_" : gewl my",GW-2\2)_"<N>" D S1
 ..I $$ENG D
 ...S TXT="<B>"_"Cust. No. :"_$J($$LKHN^W4HZMST(HZM),GW-2\2)_"<N>" D S1
 ...S TXT="<B>"_"Cust.Name :"_$J($$LKHN1^W4HZMST(HZM),GW-2\2)_"<N>" D S1
 ;
 I $D(P1HZTM)!($G(P1HZHB1)="M")!($$NOTM^W4PRM&($D(P1HZHB)!$D(P1HZHB2)!$D(P1HZHB3))&$$HZM^W4MSL(HZM)) D
 .N CMNT,HRAED
 .N GW1 S GW1=GW-2
 .S CMNT=$$CMNT^W4HZMST(HZM)
 .
 .I CMNT'="" D  D KAV
 ..I '$$ENG S TXT="<B>"_$J(": zaezkl zexrd",GW1\2)_"<N>" D S1
 ..I $$ENG S TXT="<B>"_$J("Comments to address :",GW1\2)_"<N>" D S1
 ..S TXT="" D S1
 ..I $G(@$$^W4PRM@("HRKTVBIG")) D  Q
 ...D DLG^%L1FRM(CMNT,GW1\2)
 ...N J F J=1:1 Q:'$D(%CHAST(1,J))  D
 ....S TXT="<B>"_%CHAST(1,J)_"<N>" D S1
 ...S TXT="" D S1
 ..
 ..D DLG^%L1FRM(CMNT,GW1)
 ..N J F J=1:1 Q:'$D(%CHAST(1,J))  D
 ...S TXT=%CHAST(1,J) D S1
 ..S TXT="" D S1
 . 
 .N CMNTIN S CMNTIN=$$CMNTIN^W4L(NMB)
 .
 .I $$SPA^%L1FRM(CMNTIN)'="" D  D KAV
 ..I '$$ENG S TXT="<B>"_$J(": gewl lr zexrd",GW1\2)_"<N>" D S1
 ..I $$ENG S TXT="<B>"_$J("Comments about customer :",GW1\2)_"<N>" D S1
 ..S TXT="" D S1
 ..D DLG^%L1FRM("!! "_CMNTIN,GW1\2)
 ..N J F J=1:1 Q:'$D(%CHAST(1,J))  D
 ...S TXT="<B>"_%CHAST(1,J)_"<N>" D S1
 ..S TXT="" D S1
 . 
 .I $$DELIS^W4PRM,$G(P1HZHB1)="M"!$D(P1HZTM) Q
 .
 .S HRAED=$$HRAED^W4HZMST(HZM)
 .S HRAED=$$SPA^%L1FRM(HRAED)
 .;;I HRAED[": WOLT " S HRAED=$P(HRAED,": WOLT") ; -- 13/10/23 --> COMMENT
 .
 .I $L(HRAED) D  D KAV
 ..I '$$ENG S TXT="<B>"_$J(": dpnfdl zexrd",GW1\2)_"<N>" D S1
 ..I $$ENG S TXT="<B>"_$J("Comments to order :",GW1\2)_"<N>" D S1
 ..S TXT="" D S1
 ..
 ..I $G(@$$^W4PRM@("HRKTVBIG")) D  Q
 ...D DLG^%L1FRM(HRAED,GW1\2)
 ...N J F J=1:1 Q:'$D(%CHAST(1,J))  D
 ....S TXT=$G(%MDP("B"))_%CHAST(1,J)_$G(%MDP("N")) D S1
 ...S TXT="" D S1
 ..
 ..D DLG^%L1FRM(HRAED,GW1)
 ..N J F J=1:1 Q:'$D(%CHAST(1,J))  D
 ...S TXT=%CHAST(1,J) D S1
 ;
 Q
 ;
 ;
KAV ;
 N SM,TXT S SM=0 S TXT=$TR($J("",39)," ","-") D S1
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
 ;;I SHUL'>CA,$G(@$$^W4PRM@("NOPTCA"))=1 Q 0
 I $G(@$$^W4PRM@("NOPTCA"))=1 Q 0
 Q 1
 ;
W(TXT,PR) ;
 Q:$D(P1TNOPR)
 S PR=$G(PR)
 I '$G(GWPC) S GWPC=40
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
 D KOT
 I $$NOTM^W4PRM,$$HZM^W4MSL(HZM) D KOTT
 D ^W4HZTH
 Q
 ;
TOCUSNAME ;
 I $$CUSTNAMES^W4PAYFN Q
 N TOCUS,VT S TOCUS=$P($G(@$$^W4ORD@(HZM,"TOCUSNAME")),"\")
 ;;N TOCUS,VT S TOCUS=""
 ;
 N TO S TO=" 'akl"
 I $$ENG S TO="To "
 I TOCUS'?.P D  Q
 .I '$$ENG S %SCV("MS1",80)=TOCUS_TO
 .I $$ENG S %SCV("MS1",80)=TO_TOCUS
 ;
 S TOCUS=$S($$HRA2^W4HZMST(HZM)[TO:$$HRA2^W4HZMST(HZM),1:"")
 ;
 I TOCUS?.P,$$LKHN1^W4HZMST(HZM)'?.P D
 .S TOCUS=$$LKHN1^W4HZMST(HZM)
 ;
 S %SCV("MS1",80)=$$RPL^%L1FRM(TOCUS,TO,"")
 I $L(%SCV("MS1",80)) D
 .I '$$ENG S %SCV("MS1",80)=%SCV("MS1",80)_TO
 .I $$ENG S %SCV("MS1",80)=TO_%SCV("MS1",80)
 Q
 ;
 ;
PCHB ; 
 ;;S ^AA("W4HZTM","PCHB")=""
 I '$D(%MDP) D MDPPC
  ;---- HADP HMK ----
 N IET,ITS,SHM,FRST,%FNAME,%GETIN,I,P1HZTM,P1HZHB,P1HZHB2,P1HZHB3,MAKOR
 N P1TNOPR,BLIPR
 S IET="ETHB",ITS=2,SHM="HB",SHET=1,MAKOR=0
 I '$$ITRA^W4HZMST(HZM) S P1HZHB=""
 I $$ITRA^W4HZMST(HZM) S P1HZHB3=""
 S HB=$S($G(@$$^W4ORD@(HZM,IET)):^(IET),1:$O(@$$^W4GL("P1HB")@(9999999),-1)+1)
 I HB<1 S HB=1
 ;;Q:$D(@$$^W4ORD@(HZM,IET,"PC")) ; -- 13/12/20 --> COMMENT
 I '$D(@$$^W4ORD@(HZM,IET)) S MAKOR=1
 I $D(@$$^W4ORD@(HZM,IET)),'$D(@$$^W4ORD@(HZM,IET,"PC")) S MAKOR=2
 ;
 D KOT,KOTT
 D ^W4HZTH
 I '$D(P1HZHB3),$G(@$$^W4ORD@(HZM,IET)) S @$$^W4ORD@(HZM,IET,"PC")=""
 K P1HZHB3
 Q
 ;
ENG(STAM) ; 
 I $D(HSBENG) Q 1
 I $$^W6,$G(@$$^W4PRM@("HBHBR")) Q 0
 I $$^%W1LNG="E" Q 1 
 Q 0 
 ;
PREP(TX) ; 
 I $$^%W1HB,$D(HSBENG),TX'="<H>" S TX="<H>"_$$SPA^%L1FRM(TX)
 Q TX 
 ;
MDPPC ; 
 N %BIGFONT S %BIGFONT=$G(@$$^W4PRM@("BIGFONT"))
 I %BIGFONT=2 G MDPPCE
 I $D(P1HZHB)!$D(P1HZHB1)!$D(P1HZHB2)!$D(P1HZHB3) S %BIGFONT=0
 I $D(P1HZTM) S %BIGFONT=$S(%BIGFONT=3:3,1:0)
MDPPCE ;
 D ^W4MDPPC 
 Q 
 ;
TEL(TEL) ; 
 S TEL=$$SPA^%L1FRM($G(TEL))
 I $G(TEL)="" Q TEL 
 I TEL["-" Q TEL 
 I $E(TEL)'=0 Q TEL 
 I $E(TEL,1,2)="05" Q $E(TEL,1,3)_"-"_$E(TEL,4,14) 
 Q $E(TEL,1,2)_"-"_$E(TEL,3,14) 
 ;
AZOR(HZM) ; 
 Q $$AZOR^W4HZMST(HZM)
 ;
DLG(TX,DL) ;
 I $G(SHP)'["KOTTM" Q TX
 D DLG^%L1FRM(TX,DL) 
 N ST,J
 I '$D(%CHAST(1,2)) Q $C(10)_%CHAST(1,1)_$C(10)
 S ST=$C(10)
 F J=1:1 Q:'$D(%CHAST(1,J))  D
 .S ST=ST_%CHAST(1,J)_$C(10) 
 Q ST 
 ;
DAHUI(HZM) ; 
 I $$HZM^W4MSL(HZM),$$DAHUY^W4HZPCHD(HZM) D
 .N TXT S TXT=$$MDP("BB")_"!!! diegc dpnfd !!!"_$$MDP("N") D S1
 .S TXT="" D S1
 Q
 ;
MDP(IND) ;
 I $G(IND)="" Q ""
 Q $G(%MDP(IND))
 ;
TAIMAN(STAM) ; 
 I $G(@$$^W4PRM@("ASH","MASOF"))=1410996 Q 1
 Q 0 
 ;
ETEK(HZM) ; 
 I $D(P1HZHB),$D(@$$^W4ORD@(HZM,"ETHB")) Q 1
 I $D(P1HZHB2),$D(@$$^W4ORD@(HZM,"ETHB2")) Q 1
 Q 0 
 ;
NOPCWOLT() ; 
 I $G(@$$^W4PRM@("NOPCWOLT")) Q 1 
 I $G(@$$^W4PRM@("NOHBWOLT")) Q 1 
 Q 0 
 ;
NOADR() ; 
 I $G(@$$^W4PRM@("NOPCADR")) Q 1 
 Q 0 
 ; 
NOTEL() ; 
 I $G(@$$^W4PRM@("NOPCTEL")) Q 1 
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
