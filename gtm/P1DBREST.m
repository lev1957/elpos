P1DBREST ; [ 08.05.18 09:58 ] [ 07.05.18 17:19 ] [ 29.03.11 07:25 ] 
 D ^%L1C K ^P1DZ
 X %chista
 S %SAY=" ON LINE ieaibn mipezp qiqa xefgy " X %XMSGV
ZT S %YY=3 D ^%L1RNG I '$D(%L1D1) G END
 S DEF=$$DGIBDIR^P1NEWDAY
ZP S %GET="ieaib zvignl jxc cilwdl `p++5,70,HH#"_DEF_"++60,E,I"
 D ^%L1GET I %TO="END" G ZT
 S (P1DZ,^P1DZ)=%L1D2
 S DIRGIB=%S
 I $L(DIRGIB),$E(DIRGIB,$L(DIRGIB))'="/" S DIRGIB=DIRGIB_"/"
 ;
 D RESTKLZ(%L1D1)
 D RESTZ(%L1D1,%L1D2)
 D RESTT(%L1D1,P1DZ)
 ;
ZK D ^KLASSD
 ;
 U 0 S %GET=" <ENTER> ugl . dnlyed dlert " D N^%L1GET
END Q
 ;
RESTKLZ(%L1D1) ;
 N FL
 S FL=DIRGIB_"#KLZ"
 I $$^%L1ZOS(10,FL)>0 D
 .N A,DFL S A=$$^%L1FLP(FL),DFL=$P(A,"^",3) Q:DFL<%L1D1
 .S %SAY=" ... ze`lah xefgyl oznd `p " X %XMSGV
 .S A=$$^%L1FLP(FL) Q:'$P(A,"^",2)  Q:$P(A,"^",3)<%L1D1
 .C FL O FL:(READONLY:REWIND)
 .S $ZT="G C1"
 .F  U FL R A D
 ..I $E(A)="^" R B S @A=B Q
 .;
C1 .C FL ;;U 0 S %SAY=" ... mihixt belhw oekcrl oznd `p " X %XMSGV(1)
 .;;U 0 S %SAY=" ... zegewl belhw oekcrl oznd `p " D M6+2^P1KL X %XMSGV(1)
 Q
 ;
RESTZ(%L1D1,%L1D2) ;
 U 0 W " --- RESTZ",!
 N IER S IER=0
 F DT=%L1D1:1:%L1D2 D
 .S FL=DIRGIB_"#J"_$$^%L1DC(DT,2)
 .I $$^%L1ZOS(10,FL)<0 Q
 .U 0 S %SAY=" "_FL_" uaewn mipezp xefgy " X %XMSGV
 .C FL O FL:(READONLY:REWIND)
 .S $ZT="G C2"
 .U 0 W "FL="_FL,!!
CYC .F  U FL R A S ^P1DBREST(FL,"LAST")=A D
 ..I $E(A)="^" R B S @A=B Q  ; I A["P1HZ(",A'["," U 0 W "A="_A_"  B="_B,! Q
 ..I $E(A,1,3)="#K " D
 ...N ST
 ...S ST=$$SPA^%L1FRM($E(A,4,255))
 ...I ST'["(" K @ST Q
 ...I ST["P1HM" ;
 ...N ST1 S ST1="" S ST1=$P(ST,"(")_"("
 ...N ST2 S ST2=$P($P(ST,"(",2),")")
 ...N J F J=1:1:$L(ST2,",") D
 ....N IND S IND=$P(ST2,",",J)
 ....I $E(IND)'="""" S IND=""""_IND_""""
 ....S ST1=ST1_IND_","
 ...S ST1=$E(ST1,1,$L(ST1)-1)_")"
 ...K @ST1
C2 .
 .
 .S ^P1DBREST(FL)=$S($ZS'["-IOEOF"!'$D(^P1DBREST(FL,"LAST")):"ERR\",1:"OK\")_$H
 .I $ZS'["-IOEOF"!'$D(^P1DBREST(FL,"LAST")) S IER=IER+1 U 0 S %SAY=" ! "_IER_" "_FL_" uaewa d`iby" X %XMSGV(1) I IER<20 G CYC
 .C FL
 ;
 N LHB,LHB2,LTM
 S LHB=$O(^P1HB(99999999),-1)
 I $P($G(^P1HZ),"\",2)<LHB S $P(^P1HZ,"\",2)=LHB
 S LHB2=$O(^P1HB2(99999999),-1)
 I $P($G(^P1HZ),"\",4)<LHB2 S $P(^P1HZ,"\",4)=LHB2
 S LTM=$O(^P1TM(99999999),-1)
 I $G(^P1HZ)<LTM S $P(^P1HZ,"\")=LTM
 S LZ=$O(^Z(9999999),-1)
 I LZ S LZ1=$O(^Z(LZ,99999999),-1) I $G(^Z)<LZ1 S ^Z=LZ1
 Q
RESTT(%L1D1,P1DZ) S %GET=" `ay  ivaw ieaib zvignl jxc cilwdl `p++3,70,HH#"_^PATH_"++60,E,I"
 D ^%L1GET I %S=""!(%TO="END") Q
 S DIRSHV=%S
 I $L(DIRSHV),$E(DIRSHV,$L(DIRSHV))'="/" S DIRSHV=DIRSHV_"/"
 ;
ZC1 S %GET="jix`zl `ay ly zerepz xfgyl++9,70,HH#"_$$^%L1DC(P1DZ,1)_"++8,D,I++++ <ESC> - xfgyl `l "
 S DTR="" D ^%L1GET I %TO'="END" S DTR=$$^%L1DC(%S,3)
 K ^TRAN00 M ^TRAN00=^TRAN K ^TRAN
 ;
 F DT=%L1D1:1:P1DZ D RESTTR(DIRSHV,DT)
 Q
 ;
 ;
RESTTR(DIRSHV,DT) ;
 U 0 W "RESTTTR "_$ZD(DT,"DD.MM.YY"),!
 N FL,I,A
 S FL=DIRSHV_"#T"_$$^%L1DC(DT,2)_".901"
 I $$^%L1ZOS(10,FL)<0 Q
 S %SAY=" "_FL_" uaewn mipezp xefgy " X %XMSGV
 C FL O FL:(READONLY:REWIND)
 S $ZT="G C3^P1DBREST"
 N NTL S NTL=$O(^TRANL(9999999),-1)+1
 S I=0
 F  U FL R A I $L(A)>100 D
 .S I=I+1
 .I DT=$G(DTR) S ^TRAN(901,I)=A
 .S ^TRANL(NTL,901,I)=A
 ;
C3 I '$D(P1REST) S ^P1DBREST(FL)="OK\"_$H
 S $ZT=""
 N A2HZGT S A2HZGT("NODISP")="" D ^A2HZGT("^TRANL("_NTL_")")
 S $P(^TRANL(NTL),"^")=DT
 S $P(^TRANL(NTL),"^",2)=$P($G(^TEMP($P,"S","H")),"^")
 S $P(^TRANL(NTL),"^",4)=$P($G(^TEMP($P,"S","Z")),"^")
 K ^TEMP($P,"S")
 C FL
 Q
 ;
RESTASR ; 
 S JB=12206521
 S DT1=$$^%L1DC("030518",3)
 S DT2=$$^%L1DC("070518",3)
 ;
 F DT=DT1:1:DT2 D
 .S HZ="" F  S HZ=$O(^P1H(DT,HZ)) Q:HZ=""  I HZ'<1,$D(^P1HZ(HZ,"CB","ASR")) D
 ..S NOM="" F  S NOM=$O(^P1HZ(HZ,"CB","ASR",NOM)) Q:NOM=""  D
 ...S A=$G(^(NOM))
 ...S HZM=HZ
 ...D ^W4GTVCH(A,"ASR")
 ...S ASR=+$P(A,"*",4)
 ...D ASR
 Q  ;
 ;
 ;
ASR ;
 N (JB,%ARG,%REM,HZM,A,LKAH,LKHN,LKHNH,BLIPR,ASR,TIP,TIPAS,HRA,HZMLK,P1TNOPR,TLUSH,KMTL,CIBVT,CIBCARD,CIBCID,CIBUID,CIBUIC,TSFMH,P3T,PRBIT,TBCARD,TBRECID,DT) D ^W4INP
 Q:'$D(ASR)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^W4IN S DAT=$$^%L1DC(DT,2)
 I $$HZM^W4MSL(HZM) S DAT=$$^%L1DC($$TRH^W4HZMST(HZM),2)
 S KUP=901
 ;
 S %L1SCREF("N")=1,%SCRN=HZSCR,%L1SCREF("S")=$G(@$$^W4ORD@(HZM)) D ^W4SCREF
 S LKHN=$P(A,"*")
 ;
 I '$D(TIP) S TIP=$$TIP^W4HZMST(HZM)
 S TIP=TIP+$G(TIPAS)
 ;
 I '$G(ASR) Q
 ;
 ; ---- WRITE TO CLIENT REPORT
 I $G(LKHN)="" Q
 I $D(^P1EZL(LKHN)) S LKHN=^P1EZL(LKHN)
 I $D(@$$^W4GL("P1HL1")@(LKHN,HZM)) Q
 D
 .N HZM1 S HZM1=+$$HZM^W4ORD(HZM)
 .S @$$^W4GL("P1HL1")@(LKHN,HZM1)=$$^%L1DC(DAT,4)
 .S @$$^W4GL("P1HL2")@(LKHN,HZM1)=$$^%L1DC(DAT,4)
 .S @$$^W4GL("P1HL2I")@(HZM1,LKHN)=""
 .S @$$^W4GL("P1HL1I")@(HZM1,LKHN)=""
 ;
 S CUSN="" D  Q:CUSN=""
 .N (JB,%ARG,%REM,HZSCR,CUSN,DAT,HZM,LKHN,NMB,ASR) D ^W4IN
 .S SUM=ASR N ASR
 .S CODDOC="HZ",DATE=DAT,COD="0H",CUSN="" N DAT
 .I '$D(@$$^W4GL("P1EZL")@(LKHN)) S CUSN=LKHN
 .E  S CUSN=$G(@$$^W4GL("P1EZL")@(LKHN))
 .Q:CUSN=""
 .S NUMBER=HZM D ^W4KLINIT S ER=0 D ^W4KLUP I ER S CUSN="" Q
 .I CUSN'=LKHN D
 ..N GL S GL=$$^W4GL("LKH")
 ..I '$D(@GL@(LKHN)) Q
 ..S $P(@GL@(LKHN,2),"*",4)=$P($G(@GL@(LKHN,2)),"*",4)+SUM
 .Q
 ;
PRINT ;
 Q
 ;
 ;
FULLPAYM(STAM) ;
 I TSHL+TIP-SHUL-SHULA<.01&(TSHL>0)!(TSHL+TIP-SHUL-SHULA>-.01&(TSHL<0)) Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
