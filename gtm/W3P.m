P1P ; PARAMETRIM PARIT                [ 21.10.18 09:13 ] [ 17.10.18 12:49 ] [ 10.10.16 11:42 ] 
PAR ;
 Q:'$D(PAR)
 I $E(PAR,1,2)="A-",$P(PAR,"-",3) S PAR=$P(PAR,"-",3) Q  ;-- AI , PAR+KV.TSF.
 I $E(PAR,1,2)="A-",$P(PAR,"-",3)="",$P(PAR,"-",2) S PAR=$P(PAR,"-",2) Q  ;-- AI , PAR+KV.TSF.
 I PAR?1N.N1"-"1N.N S PAR=$P(PAR,"-") ;-- RAV BRERA
 Q
SHEM(PAR) ;
 N T I PAR="" S T="?????" G ES
 I PAR?1"S"1N!(PAR?1"q"1N) S T=$E(PAR,2)_" rvanl hq " G ES
 D PAR
 S T=$P($G(@$$^W4GL("PAR")@(PAR)),"**")
 ;I T["^" S T=$P(T,"^",2,25)
ES Q T
 ;
SHEML(PAR) ;----- LOASIT --
 N T I PAR="" S T="" G ESL
 I PAR?1"S"1N!(PAR?1"q"1N) S T="SET "_$E(PAR,2) G ES
 D PAR
 S T=$P($G(@$$^W4GL("PAR")@(PAR)),"**",14)
 I T?.P Q $$SHEM(PAR)
ESL Q T
 ;
MH(PAR) ;
 N CODE S CODE=$TR($$GET^%W1PRM("CODE"),"!-","")
 I $G(CODE),$L(CODE)>3 N NMB S NMB=CODE
 N T,HN,MH,OK S OK=0 I PAR="" S T="?????" G EM
 S T=$P($G(@$$^W4GL("PAR")@(PAR)),"**",2)
 ;
 I $G(NMB),$L(NMB)>3 D MHLKH(NMB,1) I OK D EM00 G EM
 ;
 I $L($G(NMB))<4,$L($G(LKHN))>3 D MHLKH(LKHN,0) I OK D EM00 G EM
 ;
 I '$$^W4TCHLL,$G(NMB),$L(NMB)<4,$$TAW^W4DLPK(NMB),$D(@$$^W4GL("PARTA")@(PAR)) S T=@$$^W4GL("PAR") D EM00 G EM
 I $$^W4TCHLL,$G(NMB),$L(NMB)<4,$G(LLTAW),$D(@$$^W4GL("PARTA")@(PAR)) S T=@$$^W4GL("PARTA")@(PAR) D EM00 G EM
 ;
 I $D(@$$^W4GL("PARSHA")),$D(ZMANK) D  D EM00 I OK!(+MH'=-.1) G EM
 .N N,MES,ADS,ZM,TM,DAY,MEJ,ADJ,MET,ADT,A,D
 .S ZM=ZMANK S:ZMANK["  " ZM=$P(ZMANK,"  ",2)
 .I ZM["PM" S ZM=ZM+12_":"_$P(ZM,":",2)
 .S ZM=ZM*60+$P(ZM,":",2) D ^W4IN
 .S DAY=$$^%L1DC(P1DZ,8)
 .S N="",MH=-.1 F  S N=$O(@$$^W4GL("PARSHA")@(N)) Q:N=""  S A=$G(^(N))  I $D(@$$^W4GL("PARSHA")@(N,PAR)) D  I +MH'=-.1 S T=MH Q
 ..D PRS^%L1FRM(A,"MET\ADT\MEJ\ADJ","\")
 ..I DAY<MEJ!(DAY>ADJ) Q
 ..S MES=MET*60+$P(MET,":",2),ADS=ADT*60+$P(ADT,":",2)
 ..I ADS<MES S ADS=ADS+(24*60)
 ..I ZM<(6*60) S ZM=ZM+(24*60)
 ..I ZM'<MES,ZM'>ADS S MH=$G(@$$^W4GL("PARSHA")@(N,PAR))
 ;
 I $L($G(NMB))<4 D EM00 I OK G EM
EM0 I $G(@$$^W4PRM@("MHSHAA")),$G(NMB),$D(HZM),$D(ZMANK) D HNHSTV^W4HNHSHA I $G(HN) S T=$J(T*(100-HN)*.01,2,2)
EM Q T
EM00 S OK=0 I $G(PRMHNMB),$$AH^W3L(PRMHNMB),$L(NMB)<4 S T=$J(T*(100-$$AH^W3L(PRMHNMB))*.01,2,2) S OK=1
 Q
 ;
MHLKH(NMB,PR) ;
 I $G(@$$^W4GL("P1EZL")@(NMB)),$D(@$$^W4GL("PARLKH")@(@$$^W4GL("P1EZL")@(NMB),PAR)) S T=^(PAR),OK=1 G EMHL
 I $D(@$$^W4GL("PARLKH")@(NMB,PAR)) S T=^(PAR),OK=1 G EMHL
 S OK=0 I $G(PRMHNMB),$$AH^W3L(PRMHNMB),$L(NMB)<4 S T=$J(T*(100-$$AH^W3L(PRMHNMB))*.01,2,2) S OK=1
 N SUGL S SUGL=$$SUGL^W4L(NMB) I SUGL?.P G MHLKH1
 I $D(@$$^W4GL("PARSLK")@(SUGL,PAR)) S T=^(PAR),OK=1 G EMHL
MHLKH1 I $L(NMB)>3,$G(PR),$D(@$$^W4GL("PARMS")@(PAR)) S T=$G(^(PAR))
EMHL ;
 Q
 ;
MHD(PAR) ;
 N T I PAR="" S T="?????" G EMD
 S T=$P($G(@$$^W4GL("PAR")@(PAR,"R")),"**")
EMD Q T
 ;
MSK(PAR) ;
 N T I PAR="" S T="?????" G EMS
 S T=$P($G(@$$^W4GL("PAR")@(PAR)),"**",3)
EMS Q T
 ;
AHUZ(PAR) ;
 N T I PAR="" S T="?????" G EA
 S T=$P($G(@$$^W4GL("PAR")@(PAR)),"**",7)
EA Q T
 ;
SPK(PAR) ;
 N T I PAR="" S T="?????" G ESP
 S T=$P($G(@$$^W4GL("PAR")@(PAR)),"**",8)
ESP Q T
 ;
SUG(PAR) ;
 N T I PAR="" S T="?????" G ESU
 D PAR
 S T=$P($G(@$$^W4GL("PAR")@(PAR)),"**",5)
 I T="" S T=0
ESU Q T
 ;
SUG1(PAR) ;
 N SUG,SUG1 S SUG1=""
 S SUG=$$SUG(PAR)
 I 'SUG Q ""
 I $G(PAR)="" Q SUG1
 S SUG1=$G(@$$^W4GL("PARSUG")@(SUG))
 Q SUG1
 ;
PRINT(PAR) ;
 N T I PAR="" S T="?????" G ESPR
 D PAR
 S T=$$SPA^%L1FRM($P($G(@$$^W4GL("PAR")@(PAR)),"**",11))
ESPR Q T
 ;
PRINT1(PAR) ;
 N T,PRINT S T="" S PRINT=$$PRINTPC(PAR)
 I PRINT Q $P($G(@$$^W4PRM@("MDP",+PRINT)),"\",4)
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
 ..I (","_US_",")[(","_$$^%L3MYDVN_",")!(US="") S MDP=MP,OK=1 Q
 Q MDP
 ;
PORT(PRINT) I $G(PRINT)="" Q ""
 Q $P($G(@$$^W4PRM@("MDP",PRINT)),"\",3)
 ;
CEVA(PAR) ;
 N T I PAR="" S T="?????" G ESC
 D PAR
 S T=$P($G(@$$^W4GL("PAR")@(PAR)),"**",12)
ESC Q T
 ;
HRA(PAR) ;
 N T I PAR="" S T="?????" G ESH
 S T=$P($G(@$$^W4GL("PAR")@(PAR)),"**",13)
ESH Q T
 ;
NOPIZA(PAR) ;
 N SUG S SUG=$G(@$$^W4GL("PARSUG")@($$SUG(PAR)))
 Q $S(SUG["dvit":0,1:1)
 ;
DEP(PAR) ;
 Q $G(@$$^W4GL("PARSUG")@($$SUG(PAR),1))
 ;
DEP1(PAR) I $L($$DEP(PAR)) Q $G(^DEP($$DEP(PAR)))
 Q ""
 ;
DESC(PAR) ;
 N DESC S DESC=""
 N NODESC S NODESC=""
 I '$D(@$$^W4GL("L1TIP")@("MTK",PAR,1)) Q NODESC
 ;
 N I F I=1:1 Q:'$D(@$$^W4GL("L1TIP")@("MTK",PAR,I))  D
 .N A S A=$G(^(I)) Q:A=""
 .S DESC=DESC_$$H2U^%L1FRM($$SPA^%L1FRM(A))_" " ;"<br>"
 Q DESC
 ;
PIC(PAR) ;
 N PATH S PATH=$$GETPIC^W3ENTER(PAR)
 Q $P(PATH,"~",2)
 ;
UCI(STAM) ;
 I $G(JB) Q $$^%W1UCI(JB)
 Q $ZG
 
 
 
