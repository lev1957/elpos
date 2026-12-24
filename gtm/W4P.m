W4P ; PARAMETRIM PARIT                [ 10.08.26 15:12 ] [ 14.08.25 13:49 ] [ 30.06.24 12:42 ] 
D(PAR) ;
 I $G(PAR)="" Q 0
 D PAR
 Q $D(@$$^W4GL("PAR")@(PAR))
 ;
PAR ;
 Q:'$D(PAR)
 I PAR["-T" S PAR=$P(PAR,"-")
 I $E(PAR,1,2)="A-",$P(PAR,"-",3) S PAR=$P(PAR,"-",3) G EPAR  ;-- AI , PAR+KV.TSF.
 I $E(PAR,1,2)="A-",$P(PAR,"-",3)="",$P(PAR,"-",2) S PAR=$P(PAR,"-",2) G EPAR  ;-- AI , PAR+KV.TSF.
 I PAR?1N.N1"-"1N.N S PAR=$P(PAR,"-") ;-- RAV BRERA
EPAR I PAR="" S PAR=0
 I $$NOCD8^W4PRM S PAR=+PAR
 I $$CD8^W4PRM S PAR=$$CD8^W4CDSUPR(PAR)
 Q
 ;
 ;
SHEM1(PAR) ;
 N SHEM1 S SHEM1=$$SHEM(PAR)
 S SHEM1=$$RPL^%L1FRM(SHEM1,"()","")
 S SHEM1=$$RPL^%L1FRM(SHEM1,"[]","")
 Q SHEM1
 ;
SHEM(PAR) ;
 S PAR=$$FUNC^%UCASE(PAR)
 N T I PAR="" S T="" G ES
 I PAR?1"S"1N!(PAR?1"q"1N) S T=$E(PAR,2)_" rvanl hq " G ES
 D PAR
 S T=$P($G(^[$$UCI]PAR(PAR)),"**")
 I $$ENG,'$D(NOPCLOAZ) S T=$$SHEML(PAR)
 ;I T["^" S T=$P(T,"^",2,25)
ES Q T
 ;
SHEML(PAR,PR) ;----- LOASIT --
 N T I PAR="" S T="" G ESL
 I PAR?1"S"1N!(PAR?1"q"1N) S T="SET "_$E(PAR,2) G ES
 D PAR
 S T=$$SPA^%L1FRM($P($G(^[$$UCI]PAR(PAR)),"**",14))
 I T?.P,$G(PR),$$^%W1LNG="H" Q "="_$$SHEM(PAR)
ESL Q T
 ;
MHAL(PAR) ;
 I $G(PAR)="" Q ""
 D PAR
 Q $P($G(^[$$UCI]PAR(PAR)),"**",9)
 ;
 ;
MH(PAR) ;
 I '$G(JB) Q ""
 I $G(PAR)="" Q ""
 D PAR
 ;
 I $D(W4DOC),$$NEWMLY^W3PRM,$$INP^W4DOC Q $$MHAL(PAR)
 ;
 N CODE S CODE=$TR($$GETP^%W1PRM("CODE"),"!-","")
 I $G(CODE),$L(CODE)>3 N NMB S NMB=CODE
 ;
 I $G(PRMHNMB) N NMB S NMB=PRMHNMB
 ;
 N T,HN,MH,OK S OK=0
 ;
 S T=$P($G(^[$$UCI]PAR(PAR)),"**",2)
 ;
 I $G(NMB),$$^W4MSL(NMB) D MHLKH(NMB,1) I OK D EM00 G EM ; -- MISHLOHIM
 ;
 I $G(NMB),$$^W4MSD(NMB) D  I OK D EM00 G EM
 .S OK=0
 .I '$D(LKHN) Q:'$D(@$$^W4TMPORD)  D  Q:'$$^W4ISCDLK($G(LKHN))
 ..S LKHN=$$LKHN^W3HZMST(JB)
 .I $L($G(LKHN))>3 D MHLKH(LKHN,0)
 ;
 I '$$^W4TCHLL,$G(NMB),$$^W4MSD(NMB),$$TAW^W4DLPK(NMB)!$G(TAWABC),$D(^[$$UCI]PARTA(PAR)) S T=^[$$UCI]PARTA(PAR) D EM00 G EM
 I $$^W4TCHLL,$G(NMB),$$^W4MSD(NMB),$G(LLTAW)!$G(TAWABC)!$$TAW^W4DLPK(NMB),$D(^[$$UCI]PARTA(PAR)) S T=^[$$UCI]PARTA(PAR) D EM00 G EM
 ;
 N MH
 I $D(^[$$UCI]PARSHA),$G(NMB) D  D EM00 I +MH'=-.1 G EM
 .N N,MES,ADS,ZM,TM,DAY,MEJ,ADJ,MET,ADT,A,D
 .;;S ZM=ZMANK S:ZMANK["  " ZM=$P(ZMANK,"  ",2)
 .S ZM=$ZD($H,"24:60")
 .I ZM["PM" S ZM=ZM+12_":"_$P(ZM,":",2)
 .S ZM=ZM*60+$P(ZM,":",2) D ^W4IN
 .S DAY=$$^%L1DC(P1DZ,8)
 .S N="",MH=-.1 F  S N=$O(^[$$UCI]PARSHA(N)) Q:N=""  S A=$G(^(N))  I $D(^[$$UCI]PARSHA(N,PAR)) D  I +MH'=-.1 S T=MH Q
 ..I $G(NMB),$$^W4MSD(NMB),'$$RANGE^W3MHPSHA(N,"REST") Q
 ..I $G(NMB),$$^W4MSL(NMB),'$$RANGE^W3MHPSHA(N,"DLV") Q
 ..D PRS^%L1FRM(A,"MET\ADT\MEJ\ADJ","\")
 ..I DAY<MEJ!(DAY>ADJ) Q
 ..S MES=MET*60+$P(MET,":",2),ADS=ADT*60+$P(ADT,":",2)
 ..I ADS<MES S ADS=ADS+(24*60)
 ..I ZM<(6*60),MES>(6*60) S ZM=ZM+(24*60)
 ..I ZM'<MES,ZM'>ADS S MH=$G(^[$$UCI]PARSHA(N,PAR))
 ;
 I $$^W4MSD($G(NMB)) D EM00 I OK G EM
 ;
EM0 I $$DISCPRC^W4PRM,$G(NMB) D
 .I $D(PRTSF),$$NOTSFMVC^W4PRM Q
 .S HN=$$TV^W4HNHSHA(NMB,PAR)
 .I $G(HN) S T=$J(T*(100-HN)*.01,2,2)
 ;
EM Q T
 ;
EM00 S OK=0
 ;
 I $G(PRMHNMB),$$AH^W4L(PRMHNMB),$$^W4MSD(PRMHNMB),$$^W4PRMAHP(PRMHNMB) D
 .S T=$J(T*(100-$$AH^W4L(PRMHNMB))*.01,2,2) S OK=1
 Q
 ;
MHLKH(NMB,PR) ;
 I $G(^[$$UCI]P1EZL(NMB)),$D(^[$$UCI]PARLKH(^[$$UCI]P1EZL(NMB),PAR)) S T=^(PAR),OK=1 G EMHL ; -- MEHIRON LAKOHOT
 I $D(^[$$UCI]PARLKH(NMB,PAR)) S T=^(PAR),OK=1 G EMHL ; -- MEHIRON LAKOHOT
 N SUGL S SUGL=$$SUGL^W4L(NMB) I SUGL?.P G MHLKH1
 I $D(^[$$UCI]PARSLK(SUGL,PAR)) S T=^(PAR),OK=1 G EMHL ;  -- MEHIRON KVUZOT LAKOHOT
MHLKH1 I $$^W4MSL(NMB),$G(PR),$D(^[$$UCI]PARMS(PAR)) S T=$G(^(PAR)),OK=1 ; -- MEHIRON MISHLOHIM
EMHL I $$NOMAM^W4L(NMB) S T=$J(T*100/(100+$G(^[$$UCI]P1PRM("MAM"))),2,2)
 Q
 ;
MHD(PAR) ;
 N T I PAR="" S T="" G EMD
 S T=$P($G(^[$$UCI]PAR(PAR,"R")),"**")
EMD Q T
 ;
MSK(PAR) ;
 N T I PAR="" S T="" G EMS
 D PAR
 S T=$P($G(^[$$UCI]PAR(PAR)),"**",3)
EMS Q T
 ;
AHUZ(PAR) ;
 N T I PAR="" S T="" G EA
 D PAR
 S T=$P($G(^[$$UCI]PAR(PAR)),"**",7)
EA Q T
 ;
SPK(PAR) ;
 N T I PAR="" S T="" G ESP
 D PAR
 S T=$P($G(^[$$UCI]PAR(PAR)),"**",8)
ESP Q T
 ;
SUG(PAR) ;
 N T I $G(PAR)="" S T="" G ESU
 D PAR
 S T=$P($G(^[$$UCI]PAR(PAR)),"**",5)
 I T="" S T=0
ESU Q T
 ;
SUG1(PAR) ;
 N SUG,SUG1 S SUG1=""
 I $$ENG Q $$SUG1L(PAR)
 S SUG=$$SUG(PAR)
 I 'SUG Q ""
 I $G(PAR)="" Q SUG1
 S SUG1=$G(@$$^W4GL("PARSUG")@(SUG))
 Q SUG1
 ;
SUG1L(PAR) ;
 N SUG,SUG1 S SUG1=""
 S SUG=$$SUG(PAR)
 I 'SUG Q ""
 I $G(PAR)="" Q SUG1
 Q $$PARSUGL(SUG)
 ;
PARSUGL(SUG) ;
 S SUG1=$P($G(@$$^W4GL("PARSUG")@(SUG,1)),"\",9)
 Q SUG1
 ;
PARSUGL1(SUG) ;
 N SUGL1 S SUG1=$$SPA^%L1FRM($$PARSUGL(SUG))
 Q $$VWENG^%L1FRM(SUG1)
 ;
TATSUG(PAR) ;
 N T I $G(PAR)="" S T="" G ETSU
 D PAR
 S T=$P($G(^[$$UCI]PAR(PAR)),"**",15)
 I T D
 .N SUG S SUG=$$SUG(PAR)
 .I 'SUG S $P(^[$$UCI]PAR(PAR),"**",15)=0,T=0 Q
 .I '$D(@$$^W4GL("W4TATSUG")@(SUG,T)) S $P(^[$$UCI]PAR(PAR),"**",15)=0,T=0 Q
 I T="" S T=0
ETSU Q T
 ;
TATSUG1(PAR) ;
 I $G(PAR)="" Q ""
 D PAR
 N SUG,SUG1,TATSUG,TATSUG1 S SUG1=""
 S SUG=$$SUG(PAR)
 I 'SUG Q ""
 S TATSUG=$$TATSUG(PAR)
 I 'TATSUG Q ""
 S TATSUG1=$G(@$$^W4GL("W4TATSUG")@(SUG,TATSUG))
 Q TATSUG1
 ;
PRINT(PAR) ;
 I $$SUPER^W3PRM Q 0
 N T I PAR="" S T="" G ESPR
 D PAR
 S T=$$SPA^%L1FRM($P($G(^[$$UCI]PAR(PAR)),"**",11))
ESPR Q T
 ;
PRINT1(PAR) ;
 N T,PRINT S T="" S PRINT=$$PRINTPC(PAR)
 I PRINT Q $P($G(^[$$UCI]P1PRM("MDP",+PRINT)),"\",4)
EP1 Q 0
 ;
PRINTP(PAR) ;
 N PRINT
 D PAR
 N T S T="" S PRINT=$$PRINTPC(PAR)
 I PRINT Q $$PORT(+PRINT)
EPP Q 0
 ;
PRINTPC(PAR) ;
 N MDP S MDP=$$PRINT(PAR)
 I MDP[":",MDP[";" D
 .N MP,US,I,OK S OK=0
 .F I=1:1:$L(MDP,";") D  Q:OK
 ..S MP=$P(MDP,";",I),US=$P($P(MDP,";",I),":",2)
 ..I (","_US_",")[(","_$$^W4MYDVN_",")!(US="") S MDP=MP,OK=1 Q
 Q MDP
 ;
PORT(PRINT) I $G(PRINT)="" Q ""
 Q $P($G(^[$$UCI]P1PRM("MDP",PRINT)),"\",3)
 ;
CEVA(PAR) ;
 N T I PAR="" S T="" G ESC
 D PAR
 S T=$P($G(^[$$UCI]PAR(PAR)),"**",12)
ESC Q T
 ;
BGIT(PAR,DFLT)
 I $G(PAR)="" Q ""
 N BG S BG=$P($$CEVA(PAR),"-")
 I $G(DFLT),BG="" Q "#FFFFFF"
 Q BG
 ;
FGIT(PAR,DFLT)
 I $G(PAR)="" Q ""
 N FG S FG=$P($$CEVA(PAR),"-",2)
 I $G(DFLT),FG="" Q "#000000"
 Q FG
 ;
HRA(PAR) ;
 N T I PAR="" S T="" G ESH
 S T=$P($G(^[$$UCI]PAR(PAR)),"**",13)
ESH Q T
 ;
NOPIZA(PAR) ;
 N SUG S SUG=$G(^[$$UCI]PARSUG($$SUG(PAR)))
 Q $S(SUG["()"!(SUG[")("):0,1:1)
 ;
DEP(PAR,PR) ;
 I $G(PAR),'$G(PR),$G(@$$^W4GL("PARDEP")@(PAR)) Q ^(PAR)
 N SUGP S SUGP=$$SUG(PAR)
 Q $$DEPG(SUGP)
 ;
DEPG(SUGP)
 I $G(SUGP)="" Q ""
 Q $P($G(^[$$UCI]PARSUG(SUGP,1)),"\")
 ;
DEP1(PAR,PR) ;
 N DEP S DEP=$$DEP(PAR,$G(PR)) I DEP="" Q ""
 I $L(DEP) Q $G(@$$^W4GL("DEP")@(DEP))
 Q ""
 ;
DEPG1(SUGP)
 I $G(SUGP)="" Q ""
 I $L($$DEPG(SUGP)) Q $G(@$$^W4GL("DEP")@($$DEPG(SUGP)))
 Q ""
 ;
 ;
DESC(PAR,PRM,NOUTF) ;
 I $G(PAR)="" Q ""
 I $G(PRM)="" S PRM=$S($$ENG:"E",1:"H")
 N GLTIP S GLTIP=$$^W4GL("L1TIP")
 N DESC S DESC=""
 N NODESC S NODESC=""
 N DS
 I '$D(@GLTIP@("MTK",PAR,1)) Q NODESC
 S DESC=$$SPA^%L1FRM(@GLTIP@("MTK",PAR,1))
 I DESC'[" == ",$$ENG,PRM'="H" Q $$HL^W3PRTPC(DESC)
 I DESC'[" == ",$$ENG,PRM="H" Q ""
 I DESC'[" == ",'$$ENG,PRM'="E" Q $$VWTX(DESC,$G(NOUTF))
 I DESC'[" == ",'$$ENG,PRM="E" Q ""
 N TXE,TXH
 S TXE=$$HL^W3PRTPC($P(DESC," == "))
 S TXH=$$VWTX($P(DESC," == ",2),$G(NOUTF))
 ;
 I $G(PRM)="H" Q TXH
 I $G(PRM)="E" Q TXE
 ;
 Q TXH_" == "_$$FUNC^%UCASE(TXE)
 ;
VWTX(DESC,NOUTF)
 Q $S($G(NOUTF):DESC,1:$$H2U^%L1FRM(DESC))
 ;
ENG(STAM) ;
 I $$TMPENG^%W1LNG Q 1
 I $G(%ARG("ENG"))!($G(%W1LNG)="E") Q 1
 Q 0
 ;
PIC(PAR) ;
 N PATH S PATH=$$GETPIC^W3ENTER(PAR)
 I '$G(%ARG("MAIL")) Q $P(PATH,"~",2)
 Q $P(PATH,"~",1)
 ;
PICL(PAR) ;
 N PATH S PATH=$$GETPIC^W3ENTER(PAR)
 Q $P(PATH,"~",1)
 ;
UCI(STAM) ;
 I $$MM^W4PRM Q $$UCIMM^W4GL("PAR")
 I $G(JB) Q $$^%W1UCI(JB)
 Q $ZG
 ;
NOTEX(CD) ;
 I $G(CD)="" Q 1
 I $$SUPER^W3PRM S CD=$$^W4CDSUPR(CD)
 I '$D(@$$^W4GL("PAR")@(CD)) Q 1
 I $$NOPAR^W4PRTVW(CD) Q 1
 Q 0
 ;
DEFMANA(CD) ;
 I $G(CD)="" Q ""
 ;;I $$^W4EZAT(CD) Q ""
 I $$DD^W4EZA(CD) Q ""
 N SUG S SUG=$$SUG(CD) I 'SUG Q ""
 Q $P($G(@$$^W4GL("PARSUG")@(SUG,1)),"\",6)
 ;
 ;
PUT(CODE,RKV,VL) ;
 I $G(CODE)="" Q
 I $G(RKV)="" Q
 N GLPAR S GLPAR=$$^W4GL("PAR")
 S VL=$$SPA^%L1FRM(VL)
 I RKV="NAME" S $P(@GLPAR@(CODE),"**")=VL
 I RKV="MH" S $P(@GLPAR@(CODE),"**",2)=VL
 I RKV="WEIGHT" S $P(@GLPAR@(CODE),"**",3)=VL
 I RKV="SUG" S $P(@GLPAR@(CODE),"**",5)=VL
 I RKV="AHUZ" S $P(@GLPAR@(CODE),"**",7)=VL
 I RKV="PRINTER" S $P(@GLPAR@(CODE),"**",11)=VL
 I RKV="CLR" S $P(@GLPAR@(CODE),"**",12)=VL
 I RKV="SHEML" S $P(@GLPAR@(CODE),"**",14)=VL
 Q
 ;
PRCVAR(PRT) ;
 I $D(@$$^W4GL("P1BLRD")@(PRT)) Q 1
 Q 0
 ;
NOMAM(PRT) ;
 I $$SUPER^W3PRM Q '$$MLMAM^W4MLPRT(PRT)
 ;
 I '$G(PRT) Q ""
 I $D(@$$^W4GL("W4NOMAM")@(PRT)) Q 1
 N DEP S DEP=$$DEP(PRT) I 'DEP Q ""
 I $P($G(@$$^W4GL("DEP")@(DEP,1)),"\")=0 Q 1
 Q 0
 ;
 ;
DELIM(PRT) ; 
 I $G(PRT)="" Q 0
 N SUG S SUG=$$SUG(PRT) I 'SUG Q 0
 I $$DELIMGR^W4PRM=SUG Q 1
 Q 0 
 ;
DLM(PRT) ; 
 I $G(PRT)="" Q 0
 N SUG S SUG=$$SUG(PRT) I 'SUG Q 0
 I $$DLMGR^W4PRM=SUG Q 1
 Q 0 
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
