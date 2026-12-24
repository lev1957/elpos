P1IR1(PORT) ;NEW PROGRAM       [ 29.09.06 14:43 ] [ 07.09.06 15:28 ] [ 06.09.06 16:27 ]
 ;;;I $D(^STLOOP("PC")) K ^flag(253) Q
 ;;;
 S HZSCR="P1HZMS",ZT=$ZT,BEGIN=1
 S (HZM,HZMOLD)="" ;;^zms($P)="^P1POP"
BG N (BEGIN,ZT,HZM,HZMOLD,PATH,PATHM,PORT,TS0,TSS,DGLE,PORT1) D ^%L1C,^P1IN,^%L1TS
 S ^P1PRM("HZM",$P)="P1HZMS",PORT1=@$$^W4DEV@(PORT)
 S IRN=240+PORT
 S $ZT="G ERR"
 I $G(^flag(IRN)) Q
 O PORT1::2  ;E  Q
 U PORT1
 S MLZR0="",%SC("ST")="",%SC("ER")="",(%OLDTO,%MOLD)="",SH=1
 S BL=" " F I=1:1:23 S BL=BL_" "
 S LIN=24,LIN1=2 S:PORT=1 LIN=10,LIN1=11
 I '$G(^flag(IRN)) S ^flag(IRN)=$J
 D EXEC
 Q
EXEC ;
 W $C(24) D MLZR01
1 I '$D(P1HZOP) D
 .N N S N="" F  S N=$O(^FLAG(N)) Q:N=""  I ^(N)=IRN K ^(N)
 U PORT1
 I $G(NMB),$G(^FLAG(NMB))=IRN K ^FLAG(NMB)
 S (%S,MLZR0,MLZR1,MKBL,TXT,NMB,PAR,FLGT,TSHL,ODEF,RZN,SOAD,KAM,HRP)=""
 I PORT=1 D W1(LIN),W1(LIN1)
 S TXT=": xvln" D W(TXT,LIN)
 D R(TXT,LIN,5) G:(%S="") 1
 S MLZR0=%S
 D MLZR0 I TXT'="" G 1
 S MLZR1=$RE($E($RE(MLZR1),1,8-$L(%S)))
 S TXT=MLZR1_" "_%S_" : xvln" D W(TXT,LIN)
 I $D(^P1TKT("KP",MLZR0)) G 5
2 S TXT=":ogley",%S="" D W(TXT,LIN1)
 D R(TXT,LIN1,3)
 I %S="" D  G:(%S=52) 2
 .D ^P1IRNM N II
 .F II=1:1:52 Q:'$D(^VRM($J,II))
 .S %S=II I %S=52 D  Q
 ..S TXT1="zeiept     ",TXT="zepgley oi`  "
 ..D W(TXT,LIN),W(TXT1,LIN1) H 1
 S NMB=%S I $L(%S)>3 G 2
 I %S,'$D(^LKH(%S)) G 2
 D NMB I %SC("ST")=1!(%SC("ER")=1) G 2
 I $G(HZM),$L($$NMB^P3HZMST(HZM))>3 G 2
 K %SC("ST"),%SC("ER")
 S ^FLAG(NMB)=IRN
 I MLZR0'=MKBL,HZM'="ycg",MKBL'="" D  ;G:HZM="ycg" 3 ;*** LEV ???
 .S MLZR0=MKBL,MLZR1=$G(^NAME(MLZR0,1))
 .S MLZR1=$RE($E($RE(MLZR1),1,9-$L(%S)))
 I HZM="ycg" S MKBL=MLZR0,$P(^THZ(IRN,HZM),"\",18)=MKBL,SOAD=1 G 3
 G A211
 ;
A2 U PORT1
 I +$G(^PLUK(PORT,"HSB"))=0 G A21
 S TXT="B-oeayg,A-siqedl" D W(TXT,LIN)
 S TXT="D-minelyz" D W(TXT,LIN1)
 S CD=1
 D R(TXT,LIN1,CD)
 I %S="" G 1
 I '$F("ABD",%S) G A2
 S OPT=%S
 I OPT="B" D PUTHSB G 1
 I OPT="D",HZM'="ycg" S (MZM,CA,ODEF,ITRA)="" D P1T G:(FLGT>0) 1 G A2
A211 I HZM,$L(NMB)<4,$D(^P1HZ(HZM))=11,($G(^P1HZ(HZM,"S"))'>1) D HEADPR
 G 3
A21 U PORT1
 S TXT=$J(TSHL,2,2)_" :melyzl" D W(TXT,LIN)
 S TXT="B-oeayg,A-siqedl" D W(TXT,LIN1)
 S CD=1
 D R(TXT,LIN1,CD)
 I %S="" G 1
 I '$F("AB",%S) G A21
 S OPT=%S
 I OPT="B" D PUTHSB G A21
 I HZM,$L(NMB)<4,$D(^P1HZ(HZM))=11,($G(^P1HZ(HZM,"S"))'>1) D HEADPR
3 ;
 S SOAD=1
 S TXT=HZM_"  "_NMB_" :ogley" D W(TXT,LIN)
 S TXT=": hixt" D W(TXT,LIN1)
A3 S CD=8
 D RP(TXT,LIN1,CD)
 I %S="",$D(^THZ1(IRN)) D PUT,HZMPR G 1
 I %S="",'$D(^THZ1(IRN)) D:DGLB=1 HEADEP,CUT G 1
 I %S="D" D BITULP G A3
 S PAR=$P(%S,"*",1),KAM=+$P(%S,"*",2)
 I PAR="A" D 3^P1POP G A3
 D PAR S TXT=": hixt"
 I %SC("ER")=1 W *7 S TXTE="* "_TXTE_PAR_" *",TXTE=$RE($E($RE(TXTE),1,16)) D W(TXTE,LIN),W(": hixt",LIN1)
 I %SC("ER")=2 W *7 S TXTE=$RE($E($RE(TXTE),1,16)) D W(TXTE,LIN),W(": hixt",LIN1) S %SC("ER")=1
 G A3
5 ;
 K ^THZ(IRN),^THZ1(IRN)
 S NMB=^P1TKT("NMB"),SOAD=1,HZM="ycg",MKBL=MLZR0,TSHL="",SH=1
 I $G(ZMANK)?.P S %TIM=$ZD($H,"24:60") S ZMANK=$$^%L1DC($H,1)_"  "_%TIM
 I '$G(DATK) S DATK=$$^%L1DC(P1DZ,1)
 S ^THZ(IRN,HZM)=NMB_"\\\"_ZMANK_"\\\\\"_"0"_"\\\\\\\\\"_MKBL_"\\\\\\"_1_"\\\\\"_DATK
 S ^THZ(IRN,HZM,"HR2")="\\"
 S SOAD=1,PAR1=$P(^PAR(^P1TKT("PAR")),"*"),PAR=^P1TKT("PAR")
 S TXT=$E(PAR1,1,16) D W(TXT,LIN)
 S TXT=" :mekq" D W(TXT,LIN1)
 S CD=7
 D RP(TXT,LIN1,CD)
 I %S="" G 1
 S SHUM=$P(%S,"*",1),KAM=+$P(%S,"*",2),MH=SHUM S:KAM<1 KAM=1
 S ^THZ1(IRN,1)=^P1TKT("PAR")_"\\"_PAR1_"\"_$J(MH,2,2)_"\"_KAM_"\\"_$J(SHUM*KAM,2,2)_"\\\\"     ;"_"@@"
 S ITRA=SHUM*KAM,TSHL=ITRA,CA=0   ;D PUT
 S $P(^THZ(IRN,HZM),"\",11)=$J(TSHL,2,2) D PUT
A5 S TXT=$J(ITRA,2,2)_" :melyzl" D W(TXT,LIN)
 U PORT1 D MEZUMAN
 I RZN>0,MZM>0 S TXT=" ! witqn `l " D W(TXT,LIN1) H 1 S MZM=0,RZN=0 G A5
 S LAB="TLTKT" D ^P1PCTKT(ITRA)
 G 5
 Q
PUTHSB ; - HOZAAT HESHBON
 K HSBENG
 S TXT=" glyp oeayg"
 S P1HZHB1=1,SHM="HB1",ITS=3,IET="ETHB1" K P1HZTM,P1HZHB D P1^P1HZTMI K P1HZHB1
 S ^P1HZ(HZM,"HSBENG")=""
 Q
P1T ;
 I '$D(^PLUK(PORT,"HSB")),'$G(^P1HZ(HZM,"S")) D W("! mlyl oi`",LIN1) H 1 Q
 S FLGT=""
 S ITRA=TSHL-MZM-CA
 U PORT1
 S TXT=$J(ITRA,2,2)_" :melyzl" D W(TXT,LIN)
 S TXT="B-`""k ,A-dtwd"
 D W(TXT,LIN1),R(TXT,LIN1,1)
 I %S="" Q
 I '$F("AB",%S) G P1T
 S OPT1=%S
 I OPT1="A" D HAKAFA Q:(FLGT=1)  G P1T
 I OPT1="B" D CA Q:(FLGT=2)  G P1T
 Q
MEZUMAN ;
 S TXT=" : onefn" D W(TXT,LIN1)
 S CD=$L(ITRA)+2,TXT=" : onefn"
 D R(TXT,LIN1,CD)
 I %S="" Q
 S MZM=%S
 S MZMN1=$J(MZM,2,2),TXT=MZMN1_" : onefn"
 D W(TXT,LIN1)
 S ODEF=0,TIP=0
 S SHUL=$G(MZM)+$G(CHK)+$G(CA)+$G(TL)
 I MZM<ITRA S RZN=ITRA-MZM S:(RZN<.3) RZN=0 Q:(RZN>0)
 I MZM>ITRA,ITRA>0 D
 .S ODEF=$J(MZM-ITRA,2,2)
 .S TXT=MZMN1_" :onefn"
 .D W(TXT,LIN)
 .S TXT=ODEF_" :scer"
 .D W(TXT,LIN1) H 1
 .S SHUL=SHUL-ODEF
 D ^P1IN S DAT=$$^%L1DC($$^%L1DC(P1DZ,1),2)
 I '$G(NCAB),$G(^P1HZ(HZM,"S"))'>1,$G(SHUL)+$G(SHULA)'<TSHL S NCAB=$P($G(^P1HZ),"\",2)+1 D
 .I $D(^P1HZ(HZM,"ETHBL")),$G(^P1HZ(HZM,"S"))'>1 S NCAB=$G(^P1CB,1000000)+1
 .I $D(^P1HZ(HZM,"ETHB")) S NCAB=^("ETHB")
 S:'SHUL NCAB=""
 S ^P1HZ(HZM,"CB")=NCAB_"\"_$S(ODEF>0:ITRA,1:MZM)_"\"_$G(CHK)_"\"_$G(CA)_"\"_$G(SHULA)_"\"_P1DZ_"\"_$H_"\"_$J(ODEF,2,2)_"\"_$G(TL)_"\"_$G(TIP)_"\"_$G(ODEFTL)_"\"_$G(TLN)_"\"_$G(HNHTL)
 S ^THZ(IRN,HZM,"CB")=^P1HZ(HZM,"CB")
 S $P(^P1HZ(HZM),"\",12)=SHUL
 I 'CA D PRINT I 1
PZ1 E  D CA1   ;S %S=4 D PZ1^P1TI
 S FLGT=1
 Q
HAKAFA ;
 S (LKHN,ASRN,ASR,ITRAS,HZMLK)=""
 S TXT=" :gewl" D W(TXT,LIN)
 S CD=10
 D R(TXT,LIN,CD)
 I %S="" Q
 S LKHN=%S
 I '$D(^LKH(LKHN)) S TXT="! miiw `l gewl" D W(TXT,LIN1) H 2 Q
 S TXT=$E($$LKH^P1L(LKHN),1,16) D W(TXT,LIN)
 I '$$ISCR^P1L(LKHN) S TXT=" ! dtwdl xey` oi` " D W(TXT,LIN1) H 2 Q
 S ITRAS=$S('$D(^P1EZL(LKHN))!'$G(^P1PRM("LIMIT")):$$ITRA^P1L(LKHN),1:$G(^P1LIM(LKHN,$$YYMM^P1HZ(P1DZ))))
 S TXT=$J(ITRA,2,2)_" : dtwd" D W(TXT,LIN1)
 S CD=$L(ITRA)+2,TXT=" : dtwd"
 D R(TXT,LIN1,CD)
 I %S=0 Q
 S:%S="" %S=ITRA S ASR=%S
AS1 I $G(LKHN),$D(^P1EZL(LKHN)),$G(^P1PRM("LIMIT")),$$GDCR^P1L(LKHN)>.1 D  Q:$G(%SC("ST"))
 .N YYMM S YYMM=$$YYMM^P1HZ(P1DZ)
 .I ASR+$G(^P1LIM(LKHN,YYMM))>$$GDCR^P1L(LKHN) S TXT=" ! dxwz lrn " D W(TXT,LIN1) H 1 S %SC("ST")=1 Q
 I $$GDCR^P1L(LKHN)>.1,'$D(^P1EZL(LKHN)),$$ITRA^P1L(LKHN)+ASR>$$GDCR^P1L(LKHN) S TXT=" ! dxwiz lrn " D W(TXT,LIN1) H 1 S %SC("ST")=1 Q
 I $G(^P1EZL(LKHN)),$$GDCR^P1L(^P1EZL(LKHN))>.1,ASR+$$ITRA^P1L(^P1EZL(LKHN))>$$GDCR^P1L(^P1EZL(LKHN)) D  S %SC("ST")=1 Q
 .S TXT=" ! dxwz lrn " D W(TXT,LIN1) H 1 S %SC("ST")=1 Q
 S ASR1=$J(ASR,2,2),TXT=ASR1_" : dtwd"
 D W(TXT,LIN1)
 I ASR<ITRA S RZN=ITRA-ASR S:(RZN<.3) RZN=0 Q:(RZN>0)
 ;I ASR>(TSHL-SHUL-SHULA-LKHNH+$G(TIP)),$G(^P1PRM("ASRIGUL")) S HNH1=-$J(ASR-TSHL+SHUL+SHULA+LKHNH-$G(TIP),2,2),TSHL=TSHL0-HNH-HNH1 D V Q
 ;I ASR>(TSHL-SHUL-SHULA-LKHNH) D  Q
 .S %GET="<ESC> - lhal , 2 - xign ztqezl , 1 - tihl "_$J(ASR-TSHL+SHUL+SHULA+LKHNH,7,2)_" scer xiardl " D N^%L1GET I %S'=1,%S'=2 Q
 .I %S=1 S TIP=ASR+SHUL+SHULA-TSHL+LKHNH Q
 .S HNH1=-$J(ASR-TSHL+SHUL+SHULA+LKHNH-$G(TIP),2,2),TSHL=TSHL0-HNH-HNH1 D V Q
 S ODEF=0,TIP=0,HNH1=0
 S SHUL=$G(MZM)+$G(CHK)+$G(CA)+$G(TL)+$G(ASR)
 I ASR>ITRA,ITRA>0 D  I %SC("ST")=1 Q
 .;S TXT="icn lecb mekq " D W(TXT,LIN1) H 1 S %SC("ST")=1 Q
 .S ODEF=$J(ASR-ITRA,2,2),TXT=ODEF_" :scer" D W(TXT,LIN)
 .S TXT=" 2-xignl,1-tihl" D W(TXT,LIN1),R(TXT,LIN1,1) I %S=1 S TIP=ODEF,ODEF="" Q
 .I %S=2 S HNH1=-ODEF,ODEF="" Q
 .S SHUL=SHUL-ODEF,MZM=-ODEF Q
 ;I $$MZM^P1L(LKHN) S TXT=" :oinfn",CD=7 D W(TXT,LIN),R(TXT,LIN,CD) S HZMLK=%S
 D ^P1IN S DAT=$$^%L1DC($$^%L1DC(P1DZ,1),2)
 ;I '$G(NCAB),$G(^P1HZ(HZM,"S"))'>1,$G(SHUL)+$G(SHULA)'<TSHL S NCAB=$P($G(^P1HZ),"\",2)+1 D
 .I $D(^P1HZ(HZM,"ETHBL")),$G(^P1HZ(HZM,"S"))'>1 S NCAB=$G(^P1CB,1000000)+1
 .I $D(^P1HZ(HZM,"ETHB")) S NCAB=^("ETHB")
 S:'SHUL NCAB=""
 S ^P1HZ(HZM,"CB")=NCAB_"\"_MZM_"\"_$G(CHK)_"\"_$G(CA)_"\"_$G(ASR)_"\"_P1DZ_"\"_$H_"\"_$J(ODEF,2,2)_"\"_$G(TL)_"\"_$G(TIP)_"\"_$G(ODEFTL)_"\"_$G(TLN)_"\"_$G(HNHTL)
 S ^P1HZ(HZM,"CB","ASR",1)=LKHN_"***"_$G(ASR)_"***"_HZMLK_"*****"_$$LKH^P1L(LKHN)_"*"
 S ^THZ(IRN,HZM,"CB")=^P1HZ(HZM,"CB")
 S ^P1HZ(HZM,"AN")=$G(^P1HZ(HZM,"AN"))+1,$P(^P1HZ(HZM),"\",17)=$G(ASR) I $G(HNH1) S $P(^P1HZ(HZM),"\",11)=ASR,$P(^P1HZ(HZM),"\",8)=$G(HNH1)  ;,^P1HZ(HZM,"S")=4
 I $G(ODEF) S $P(^P1HZ(HZM),"\",11)=ASR-ODEF,$P(^P1HZ(HZM),"\",12)=-ODEF D  D PRINT S ^P1HZ(HZM,"S")=2
 .I '$G(NCAB) S NCAB=$P($G(^P1HZ),"\",2)+1 D
 ..I $D(^P1HZ(HZM,"ETHBL")),$G(^P1HZ(HZM,"S"))'>1 S NCAB=$G(^P1CB,1000000)+1
 ..I $D(^P1HZ(HZM,"ETHB")) S NCAB=^("ETHB")
 D MDP^P1PCI,^P1ASRI S FLGT=1
 Q
CA ;
 S SHVAMR="",%BS=""
 S TXT=$J(ITRA,2,2)_" :  mley" D W(TXT,LIN1)
 S CD=$L(ITRA)+2,TXT=" :  mley"
 D R(TXT,LIN1,CD)
 I %S=0  Q
 I %S="" S %S=ITRA
 S CA=%S
 S CA1=$J(CA,2,2),TXT=CA1_":`""ka mley"
 D W(TXT,LIN1)
 S RZN=CA-(TSHL-MZM) I RZN<.03,RZN>-.03 S RZN=0
 S TIP=""
 S:RZN>0 TIP=$J(RZN,2,2)
 I (TIP>0) D  I %S'=9 S (TIP,CA,CA1)="" Q
 .S TXT=$J(CA,2,2)_": `""ka mley"
 .S TXT="9-xey`l "_TIP_"tih" D W(TXT,LIN1)
 .R %S#1
 S CAOLD=0,SUGT=3
 D  I 'CA,%BS Q
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%MBG,%MSC,CA,NCAB,S21,STA,NMB,BICUA,SHVAMR,P1HZHB51,BL,LIN,LIN1,TIP,PORT,FLGCA) D ^%L1C
 .S (RZN,RZN1,SUMH)=CA,KUP=901,CABN=NCAB,P1TCA=CA
 .D ^A1DAT S DATE=^COMP(1),S21="",%L1MBSC=1
 .D @$S($G(^PL("ASH96")):"START^IRTRANWI",1:"START^I1TRANWI")
 .I FLGCA="NO" S CA=0 Q
 .S CA=P1TCA I STA!'$L(S21) S CA=0
 .I CA S BICUA="" S P1HZHB51($O(P1HZHB51(9999),-1)+1)=CA_","_3
 I FLGCA="NO" S FLGT=0 Q
 S RZN=CA-TIP-(TSHL-MZM) I RZN<.03,RZN>-.03 S RZN=0
 I RZN'<0 S FLGT=2 ;Q
 I RZN'=0 Q
CA1 S INDV=$O(^THZ(IRN,"CB","V",999),-1)+1
 S ^THZ(IRN,"CB","V",INDV)=S21
 S $P(^THZ(IRN,"CB"),"\",10)=TIP
 D
 .S MAC1="^THZ(IRN,""CB"",""V"")",MAC2="^P1HZ(HZM,""CB"",""V"")" D ^%S1GC1
 .S MAC1="^THZ(IRN,""CB"",""V"")",MAC2="^THZ(IRN,HZM,""CB"",""V"")" D ^%S1GC1
 S PAY=CA
 S %S=4 D PZ1^P1TI
 I (MZM+CA)'<TSHL S FLGT=2
 Q
PAR ;
 S %SC("ST")="",%SC("ER")="",HRP="",TXTE=""
 I PAR="" S %SC("ST")=1 Q
 S TXT=PAR_" : hixt" D W(TXT,LIN)
 ;I PAR'?N.N S TXT="! ieby cew",%SC("ER")=1,TXTE="ieby  " Q
 I '$D(^PAR(PAR)) S TXT="! miiw `l hixt",%SC("ER")=1,TXTE="miiw `l " Q
 N KUPM S KUPM=$P(^PAR(PAR),"*",21)
 I KUPM'?1N.N.E S TXT="zxcben `l zqtcn",TXTE="zxcben `l zqtcn",%SC("ER")=2 Q
 I KUPM D ^P1MDP(KUPM) I '$D(%MDP)!'$G(PRINT) S TXT="zxcben `l zqtcn",TXTE="zxcben `l zqtcn",%SC("ER")=2 Q
 ;I $D(^P1EZA(PAR))!$D(^P1EZR(PAR))!$D(^P1EZT(PAR))!($G(^P1EZI(PAR))=1) S %SC("ER")=1,TXTE="akxen ",TXT="! akxen" Q  ;D W(TXT,LIN1) Q
 S MH=$P(^PAR(PAR),"*",3) I MH<0 S %SC("ER")=1 Q
 S:KAM<2 KAM=1 ;S:PAR="*" KAM=-1,MH=-MH,SUM=-SUM,PAR=$P(^THZ1(IRN,SH),"\",1)
 S SUM=MH*KAM
 S TXT=$J(PAR,5)_" : hixt",TXTO=TXT
 S:KAM>1 TXT=KAM_" "_TXT,TXTO=TXT
 D W(TXT,LIN)
 I KUPM?1"0".E,PAR,PAR'=$G(^P1PRM("SHEMZ")) D
 .Q:KUPM'=0
 .S HRP=" ! dqtcd `ll" I $L($G(HZM)),$D(^THZ(IRN,HZM,"SHEMZ")) S HRP=HRP_^("SHEMZ")
 S PAR1=$P(^PAR(PAR),"*",1),TXT=PAR1 D W(TXT,LIN1)
 S SH=$ZP(^THZ1(IRN,""))+1
 S ^THZ1(IRN,SH)=PAR_"\\"_PAR1_"\"_$J(MH,2,2)_"\"_KAM_"\\"_$J(SUM,2,2)_"\"_$G(HRP)_"\\\"     ;"_"@@"
 S TSHL=TSHL+SUM
 S $P(^THZ(IRN,HZM),"\",11)=$J(TSHL,2,2)
 D
 .N ST,SM,NP,NOMH
 .S (NOMH,NP,SM)=1
 .I SH=1,DGLB="" D HEADPR1
 .S ST=^THZ1(IRN,SH)
 .D MDP^P1PCI,LINE^P1HZTHI
 Q
PUT S HZMS=""
 I '$D(^THZ1(IRN,1)) S TXT="!!! mihixt oi`" D W(TXT,LIN1) W *7,*7,*7 Q
 I '$D(^THZ1(IRN,2)),HZM'="ycg" D CUT Q
 S HZMS=HZM
 I HZM="ycg" D
BDMS0 .S HZMS=$O(^P1HZ(99999999),-1) I 'HZMS S HZMS=1 G BDMS
 .I '$D(^P1HZ(HZMS,1)) S MAC1="^P1HZ(HZMS)",MAC2="^P1HZER(""KFZ"",HZMS)" D ^%S1GC1 K ^P1HZ(HZMS) G BDMS0
 .S HZMS=HZMS+1
BDMS .I $D(^P1HZ(HZMS)) S HZMS=HZMS+1 G BDMS
 .S P1DZ=$G(^P1DZ,+$H) D ^P1NEWDAY
 .S ^P1H(P1DZ,HZMS)="",^P1HI(HZMS,P1DZ)=""
 .S ^P1HL(NMB,HZMS)=P1DZ
 .S ^P1H0(P1DZ,HZMS)="",^P1HI0(HZMS,P1DZ)="",^P1HZ(HZMS)=""
 .S ^P1HL0(NMB,HZMS)=P1DZ
 N H I $D(^P1HZ(HZMS,"H")) S H=^("H")
 I $D(^THZ(IRN,HZM))>0,$D(^THZ1(IRN))>9 K ^P1HZ(HZMS) S ^P1HZ(HZMS)=""
 F I=1:1 Q:'$D(^THZ1(IRN,I))  D
 .I $P(^(I),"\",5)'<0,$D(^THZ(IRN,HZM,"BIT",I)) K ^(I) Q
 S MAC2="^P1HZ(HZMS)",MAC1="^THZ(IRN,HZM)" D ^%S1GC1 K ^THZ(IRN,HZM) ;-- KOTERET
 N I,I1,J S J=0 K ^THZ(IRN,HZM,"BIT")
 F I=1:1 Q:'$D(^THZ1(IRN,I))  I $P(^(I),"\")'?.P S J=J+1 S MAC2="^P1HZ(HZMS,J)",MAC1="^THZ1(IRN,I)" D ^%S1GC1  ;--- TOHEN (COLEL TOSAFOT)
 I $G(^P1PRM("BLRD")) S HZM=HZMS D BLRD^P1HZOP
 S LASTU=$P($H,",",2)
 D PUT^%L1SCREF("^P1HZ(HZMS)","P1HZMS",1,"LASTU")
 I $E($G(^START),1,7)="2520275" D ^P1SDPAR(HZMS) ;-- PAPAGAYO
 S ^P1HZ(HZMS,"H")=$G(H)+1
 I HZM'="ycg" S ^P1MLZ(HZMS)=MLZR0 D
 .S K1="" F  S K1=$O(^THZ1(IRN,K1)) Q:K1=""  D
 ..S THZ1=^THZ1(IRN,K1)
 ..S PAR=$P(THZ1,"\",1)
 ..S KAM=$P(THZ1,"\",5),MH=$P($P(THZ1,"\",4),".",1),SUM=+MH*KAM
 ..I $D(^P1MLZ(HZM,MLZR0,PAR)) D  Q
 ...S P1MLZ=^P1MLZ(HZM,MLZR0,PAR)
 ...S $P(P1MLZ,"*",1)=$P(P1MLZ,"*",1)+1
 ...S $P(P1MLZ,"*",2)=$P(P1MLZ,"*",2)+MH
 ..S ^P1MLZ(HZM,MLZR0,PAR)=KAM_"*"_SUM_"*"_MH_"*"_"0"
 S HZM=HZMS
 I $D(^P1TKT("KP",MLZR0)) Q
 D PR1
 L  Q
KHZ D KHZ^P1HZNM
 Q
HRL D HRL^P1HZNM
 Q
MLZR0 ;
 I $G(MLZR0)="" S %SC("ST")=1 Q
 K %SC
 N FILE S FILE="^NAME"
 I MLZR0,+MLZR0'=$G(^P1PRM("PSW")),+MLZR0'=$G(^P1PRM("PSW2")),$G(^P1PRM("BDNOCH")),$G(^FILE(MLZR0,"CIO"))'="I" S TXT=" !gkep `l caerd " W *7,*7,*7 D W(TXT,LIN1) S %SC("ER")=1 H 1 Q
 I $L(MLZR0)<5 S MLZR0=$E("00000",1,5-$L(MLZR0))_MLZR0
 S TXT="" I '$D(^NAME(MLZR0)) S TXT="! miiw `l caerd" W *7,*7,*7 D W(TXT,LIN1) H 1 Q
 S MLZR1=$G(^NAME(MLZR0,1)),MKBL=MLZR0
 Q
MLZR01 ;
 D P1TIME
 S %ZMSL=""
 I $D(^P1PRM("MLZCARD")) S %ZMSL("bf")=^P1PRM("MLZCARD"),%ZMSL("bf","MUST")=""
 S %ZMSL("TIME")=30,%ZMSL("SS")="TV^P1PRTEND"
 Q
NMB K ^THZ(IRN),^THZ1(IRN),HEAD
 S %SC("ST")="",%SC("ER")=""
 I $G(ZMANK)?.P S %TIM=$ZD($H,"24:60") S ZMANK=$$^%L1DC($H,1)_"  "_%TIM
 I '$G(DATK) S DATK=$$^%L1DC(P1DZ,1)
 S HZM=""
 S FLAG="" N %FNAME S %FNAME="NMB"
NMBEG I 'HZM S BEGIN=1
 I NMB="" S %SC("ST")=1 Q
 S NMB=$TR(NMB,"\/.,;|","------")
 I $L(NMB)<4,'$D(^LKH(NMB)) S %SC("ER")=1 Q
 S DGLB=""
 I $D(HSBZIC) G NMB1           ; ??????????
 I HZM'="",'$D(^P1HL(NMB,HZM)) S HZM=$ZP(^P1HL(NMB,9999999)) ;?????
 I HZM="" S HZM=$ZP(^P1HL(NMB,9999999))
 I HZM'="",$G(NMB),$D(^P1HL(NMB,HZM))#2,$D(^P1HZ(HZM))=11,$P(^P1HZ(HZM),"\")="" S $P(^P1HZ(HZM),"\")=NMB
 I HZM,$L(NMB)<4,$D(^P1HZ(HZM))=11,($G(^P1HZ(HZM,"S"))'>1) D BDNMB Q:%SC("ER")=1  D HZMPR Q
 I HZM,$G(BEGIN)<2 G NMB1
 I HZM,$L(NMB)<4 D  Q:HZPRINT  G:$G(BEGIN)<2 NMB1
 .S HZPRINT=""
 .I $D(^P1HZ(HZM))=11&($G(^P1HZ(HZM,"S"))'>1) S NZPRINT=1 D ^HZPRINT
 I HZM'="",$D(^P1HL(NMB,HZM))#2,BEGIN,$D(^P1HZ(HZM)),$G(^P1HZ(HZM,"S"))<2!(BEGIN=2) S BEGIN=0 Q
 I HZM'="",$D(^P1HL(NMB,HZM)),'BEGIN S BEGIN=1
 ;--------------  HAZMANA HADASHA
NMB1 K ^THZ(IRN),^THZ1(IRN)
 I NMB,MLZR0,$D(^P1MLZSHI(NMB)),'$D(^P1MLZSHI(NMB,MLZR0)),'$$^P1ADM(MLZR0) S TXT="!"_$G(^NAME($O(^P1MLZSHI(NMB,"")),1))_"l jiiy ogley" D W(TXT,LIN1) S %SC("ST")=1 Q
 S HZM="ycg",TSHL="",SH=1,^IR1($P,HZM)="" Q:$D(P1HZOP)  D BDNMB Q:%SC("ER")=1
NMB12 S ^THZ(IRN,HZM)=NMB_"\\\"_ZMANK_"\\\\\"_"0"_"\\\\\\\\\"_MKBL_"\\\\\\"_1_"\\\\\"_DATK
 S ^THZ(IRN,HZM,"HR2")="\\"
 D HEAD
 Q
BDNMB S %SC("ER")="" I $G(NMB),$D(^FLAG(NMB))#2,^FLAG(NMB)'=IRN,$L($G(HZM)),$G(^P1HZ(HZM,"S"))<2 D  Q
 .W *7,*7,*7
 .S TXT1="xg` seqnn z`fd",TXT="dpnfd mr micaer",%SC("ER")=1
 .D W(TXT,LIN),W(TXT1,LIN1) H 5
 .S TXT=MLZR1_" "_+MLZR0_" : xvln" D W(TXT,LIN)
 Q
W(TXT,LNW) ;W $C(27,14),$C(CD),$TR($J(TXT,16),TS0,TSS),$C(13)
 G:PORT<2 W2
 W $C(27,14),$C(LNW),$J($TR(TXT,TS0,TSS),16),$C(13)
 Q
W2 ;
 D W1(LNW)
 S CD=16-$L(TXT)
 W /CUP(LNW,CD),$TR(TXT,TS0,TSS)
 Q
W1(LNW) ;
 W /CUP(LNW,1),BL
 Q
HZMPR ;
 S THSL=""
 M ^THZ(IRN,HZM)=^P1HZ(HZM)
 F II=1:1 Q:'$D(^P1HZ(HZM,II))  M ^THZ1(IRN,II)=^P1HZ(HZM,II) K ^THZ(IRN,HZM,II)
 S SH=II
 N P1HZMET,I,P1HZMET0 I $G(^P1PRM("HZMDBL")) D
 .S P1HZMET0=1
 S (GLBV,GLBV1)="^P1HZ(HZM)" S:$D(^THZ(IRN,"NOPC")) P1HZOP="NOPC"
 S P1HZMET="",P1IR1=1,^IR1($P,HZM)="",^IR1($P,HZM,1)=""
 I $G(^P1PRM("HZMDBL")) S P1HZMET=$G(P1HZMET0) D ^P1HZTHI
 D GA^%L1SCREF(HZSCR,"^THZ(IRN,HZM)")
 D HEAD
 Q
PR1 ;
 N P1HZMET,I,P1HZMET0 I $G(^P1PRM("HZMDBL")) D
 .S P1HZMET0=1
 S (GLBV,GLBV1)="^P1HZ(HZM)" S:$D(^THZ(IRN,"NOPC")) P1HZOP="NOPC"
 K P1HZMET
 D HEADEP
 D CUT
 K P1HZMET
 S %SCRN=HZSCR I $G(P1HZOP)="NOPC" K P1HZOP Q ;;D ^P1HZMI gahn 'cnl dgely-dlghda
 I $G(^P1PRM("HZMDBL")) S P1HZMET=$G(P1HZMET0) D ^P1HZTHI
 Q
R(TXT,LNW,CD) ;
 G:PORT<2 R2
 S (%S,IJ,AA)="",TX1=TXT
 F IJ=1:1:CD R AA#1 Q:AA=""  S %S=%S_AA D
 .I $A(AA)=8 S %S=$E(%S,1,$L(%S)-1) Q
 .I IJ=1 S TXT=AA_" "_TX1 D W(TXT,LNW) Q
 .I AA="C" D  Q
 ..S %S=$E(%S,1,$L(%S)-2)
 ..S TXT=%S_" "_TX1
 ..D W(TXT,LNW)
 ..S IJ=IJ-2
 .I $A(AA)=8 S %S=$E(%S,1,$L(%S)-1)_"*"
 .S TXT=%S_" "_TX1
 .D W(TXT,LNW)
 .Q
 Q
R2 S (%S,IJ,AA)="",TX1=TXT
 R /CUP(LNW,2),AA#CD
 S %S=AA
 Q
RCA ;
 G:PORT<2 RCA2
 S (%S,IJ,AA)="",TX1=TXT
 F IJ=1:1:99 R AA#1 Q:AA=""  S %S=%S_AA Q:AA="B"  D
 Q
RCA2 S (%S,IJ,AA)="",TX1=TXT
 R /CUP(11,2),AA#1
 S %S=AA I %S="B" D W1(11) Q
 Q:$E(%S,1)'="a"
 F IJ=1:1:99 R AA#1 Q:AA=""  S %S=%S_AA Q:AA="B"
 Q
RR(TXT,LNW,CD) ;
 S (%S,IJ,AA)="",TX1=TXT
 F IJ=1:1:CD R AA#1:1 Q:'$T  Q:AA=""  S %S=%S_AA D
 .I IJ=1,AA=0 S IJ=5 Q
 .I IJ=1 S TXT=AA_"     "_TX1 D W(TXT,LNW) Q
 .I $A(AA)=8 D  Q
 ..S %S=$E(%S,1,$L(%S)-2)
 ..S TXT=%S_$E("     ",1,CD-$L(%S))_" "_TX1
 ..D W(TXT,LNW)
 ..S IJ=IJ-2
 .S TXT=%S_$E("     ",1,CD-$L(%S))_" "_TX1
 .D W(TXT,LNW)
 .Q
 Q
RCAN ;
 S %S="" R %S
 Q
RP(TXT,LNW,CD) ;
 G:PORT<2 R2
 S (%S,IJ,AA)="",TX1=TXT
 F IJ=1:1:CD R AA#1 Q:AA=""  S %S=%S_AA D
 .I IJ=1,(AA="D"!(AA="A")) S IJ=CD Q   ;0108
 .I IJ=1 S TXT=AA_" "_TX1 D W(TXT,LNW) Q
 .I AA="C" D  Q
 ..S %S=$E(%S,1,$L(%S)-2)
 ..S TXT=%S_" "_TX1
 ..D W(TXT,LNW)
 ..S IJ=IJ-2
 .I $A(AA)=8 S %S=$E(%S,1,$L(%S)-1)_"*"
 .S TXT=%S_" "_TX1
 .D W(TXT,LNW)
 .Q
 Q
PRINT ;
 Q:'$G(SHUL)  N LKHN
 N IET,ITS,SHM,FRST,%FNAME,%GETIN,I
 S IET="ETHB",ITS=2,SHM="NCAB",P1HZHB="",SHET=1 K P1HZTM
 D MDP^P1PCI Q:'$D(%MDP)
 D P1^P1HZTMI K P1HZHB
 I $G(^P1HZ(HZM,"S"))<2 S ^P1HZ(HZM,"S")=2,^THZ(IRN,HZM,"S")=2 D ^P1HZSHAA
 Q
CUT D MDP^P1PCI Q:'$D(%MDP)
 D ^P1CUT(PRINT,%MDP("CUT"))
 Q
HEAD ;
 N MON
 S MON=1,SM1=""
 D MDP^P1PCI Q:'$D(%MDP)
 S HEAD(MON)=$S(HZM'="ycg":%MDP("B")_"wzrd  "_%MDP("N"),1:$J("",12))_$S('$G(^P1PRM("HEADSH")):%MDP("B"),1:$J("",5))_$J(HZM,5)_%MDP("N")_" 'qn dpnfd",MON=MON+1
 S:(HZM'="ycg") HEAD(MON)=$J(ZMANK,20)_" :dpnfd zlaw onf",MON=MON+1
 S HEAD(MON)=$J("",16-($L(NMB)*2))_%MDP("R")_%MDP("B")_$J(NMB,3)_" : "_$S($L(NMB)>3:" gewl",1:"ogley")_%MDP("N"),HEAD(98)=HEAD(MON),MON=MON+1
 Q:$E($G(^START),1,7)=2520333  ;---- GIRAF
 S %TIM=$ZD($H,"24:60") S HEAD(MON)=$J("",5)_%MDP("B")_%TIM_" dqtcd onf"_%MDP("N"),MON=MON+1
 S HEAD(MON)="",MON=MON+1
 I '$$MSKL^P1SCANER(IRN) D
 .S HEAD(MON)=":zenk:             hixt xe`z          :",MON=MON+1
 .S HEAD(MON)=":----:--------------------------------:",MON=MON+1
 .S HEAD(97)="---------------------------------------"
 I $$MSKL^P1SCANER(IRN) D
 .S HEAD(MON)=":   zenk   :             hixt xe`z          :",MON=MON+1
 .S HEAD(MON)=":----------:--------------------------------:",MON=MON+1
 .S HEAD(97)="---------------------------------------------"
 S HEAD(21)="",HEAD(23)=""
 S HEAD(22)=%MDP("B")_"jynd"_%MDP("N")
 Q
HEADPR ;
 N ST,SM,NP,NOMH
 S (NOMH,NP,SM)=1
HEADPR1 D MDP^P1PCI Q:'$D(%MDP)
 S I1=""
 F  S I1=$O(HEAD(I1)) Q:I1=""!(I1>20)  S TXT=HEAD(I1) D S1
 Q:'$D(^THZ1(IRN))
 Q:HZM="ycg"
 S I1=""
 F  S I1=$O(^THZ1(IRN,I1)) Q:I1=""  D
 .S ST=^THZ1(IRN,I1)
 .D LINE^P1HZTHI
 F I1=21:1:23 S TXT=HEAD(I1) D S1
 Q
S1 Q:'$G(PRINT)
 S:$D(TXT("R")) TXT=%MDP("R")_TXT_%MDP("RL")
 I '$D(TXT("NOTR")) S TXT=$TR(TXT,TS0,TSS)
 I $D(%MDP("B")),$D(%MDP("N")),$D(TS0),$D(TSS) D
 .S TXT=$$RPL^%L1FRM(TXT,$TR(%MDP("B"),TS0,TSS),%MDP("B"))
 .S TXT=$$RPL^%L1FRM(TXT,$TR(%MDP("N"),TS0,TSS),%MDP("N"))
 S ^[^UCI("MGG")]pc(PRINT,$ZP(^[^UCI("MGG")]pc(PRINT,999999))+1)=$J("",SM)_TXT
ES1 K TXT Q
DEFMDP(PRINT) ;
 D TV^P1MDP(MDPSUG)
 Q
P1TIME ;
 I $G(P1HZOP) S TXT=P1HZOP_" ogleyn dxard " D W(TXT,LIN1) Q
 S %TIM=$ZD($H,"24:60") I '$D(P1DZ) D ^P1IN
 Q
BITULP ;
 S TXTB="9-lehia xey`l" D W(TXTB,LIN1)
 R %S#1
 I %S'=9 G BITULP1
 S TXT="!!! lhea" W *7,*7,*7 D W(TXT,LIN1)
 D
 .N ST,SM,NP,NOMH
 .S (NOMH,NP,SM)=1
 .S ST=$G(^THZ1(IRN,SH))
 .S KAM=$P(ST,"\",5)
 .S $P(ST,"\",5)=-KAM
 .D LINE^P1HZTHI
 S DGLB=1
 S ^IRBITUL(IRN,SH)=$G(^THZ1(IRN,SH))
 K ^THZ1(IRN,SH)
 H 1
 S TXT=KAM_" lhea "_PAR D W(TXT,LIN)
BITULP1 S TXT=": hixt" D W(TXT,LIN1)
 Q
HEADEP ;
 D
 .N ST,SM,NP,NOMH,MDP
 .S (NOMH,NP,SM)=1
 .D MDP^P1PCI
 .F I1=97,98 S TXT=$G(HEAD(I1)) D S1^P1HZMI
 Q
V ;
  Q
ERR ;
   K ^flag(IRN)
   S $ZT="",zr=$R ZG "_$ZL_":SVER^%L1X
   ;;;S $ZT="k ^flag("_IRN_") S $ZT="""",zr=$R ZG "_$ZL_":SVER^%L1X"
   Q
