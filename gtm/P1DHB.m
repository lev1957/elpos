P1DHB ; DOCH HESBONIOT                           [ 07.02.06 09:10 ] [ 18.05.04 08:25 ] [ 19.06.03 15:03 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC) D ^%L1C,^P1IN
BG ;
 K  D ^%L1C,^P1IN S M(1)="d ` i v i"
 S M(2)="dlaw / qn zeipeayg"
 S M(3)="qn zeipeayg"
 S MAC="M" D ^%L2MENU G:%I'>1 END
 S REG=%I-1 X %chista D @REG G BG
1 ;-------
 K ^TEMPDH($P) S KOT=" dlaw / qn zeipeayg g""ec "
 S %SCRN="P1HBMK",%FNAME="" D A^%L1SC S FRST=1,%L1SCBEG=1
 S HMK=""
Z D GETF^%L1SC I %BS K ^TEMPDH($P) Q
 K ^VRM($J),^TEMPDH($P) S I=0,SUM=0
 ;------------ HESBONIOT MAS-KABALA
 S DD=D1-1 F  S DD=$O(^P1HBI(DD)) Q:DD=""  Q:DD>D2  D
 .N HZM,NCAB,SHUL,NMB,NAME,%SCRN,MZM,CHK,CA,SHULA,SUGT
 .S HB="" F  S HB=$O(^P1HBI(DD,HB)) Q:HB=""  D
 ..S HZM=+$G(^P1HB(HB)) S (SHUL,NMB,NAME)="" Q:'$D(^P1HZ(HZM))  Q:$G(^P1HZ(HZM,"S"))<2
 ..D GA^%L1SCREF(HZSCR,"^P1HZ(HZM)")
 ..I NMB'="" S NAME=$G(^LKH(NMB))
 ..S SUGT=$S($G(MZM):1,1:"")_$S($G(CHK):2,1:"")_$S($G(CA):3,1:"")_$S(SHULA:4,1:"")_$S($G(TL):5,1:"")
 ..I $G(MESHUM)!$G(ADSHUM),TSHL-SHULA<MESHUM!(TSHL-SHULA>ADSHUM) Q
 ..S I=I+1,^TEMPDH($P,I)=$$^%L1DC(DD,1)_"\"_HB_"\"_$J(TSHL-SHULA,2,2)_"\"_NMB_"\"_NAME_"\"_HZM_"\"_SUGT_"\@@"
 ..S SUM=SUM+(TSHL-SHULA)
 G PRINT
2 ;------------------ HESBONIOT ASHRAI
 K ^TEMPDH($P) S I=0,SUM=0
 S KOT="           zeipeayg g""ec "
 S %SCRN="P1HB",%FNAME="" D A^%L1SC S FRST=1,%L1SCBEG=1
 S HMK=""
 D GETF^%L1SC I %BS K ^TEMPDH($P) Q
HB ;
 S HB="",I=0,SMAM=0 F  S HB=$O(^KLIN("H",HB)) Q:HB=""  D
 .N STRING0,DATHB
 .S (STRING,NMB,STRING0)=$G(^KLIN("H",HB)) N ER S ER=0
 .I $G(MELKH),STRING<MELKH Q
 .I $G(ADLKH),STRING>ADLKH Q
 .;
 .I STRING["+" D  Q:ER  G HB1 ;------ OTOMAT
 ..I $G(VD)=2 S ER=3 Q
 ..N STRING0
 ..S STRING0=STRING,STRING=$P(STRING,"+") I '$D(^P1LHB(STRING,HB)) S ER=1 Q
 ..S DATHB=$P(^P1LHB(STRING,HB),"\",8)
 ..I DATHB<$$^%L1DC(DAT1,3)!(DATHB>$$^%L1DC(DAT2,3)) S ER=2 Q
 ..S SHUM=$P($G(^P1LHB(STRING,HB)),"\",4),NMB=STRING
 ..I STRING0'["+M" D  Q
 ...S RMAM=$$MAM^P1L(STRING,DATHB)
 ...S MAM=$J(RMAM*SHUM/(100+RMAM),2,2) Q
 ..S MAM=$$MAM(STRING,HB)
 .;
 .I STRING'["+",STRING'["^" D  Q:ER  ;------ JAD
 ..I $G(VD)=1 S ER=3 Q
 ..S NMB=STRING
 ..I '$D(^KLF(NMB,"H",HB)) S ER=1 Q
 ..S DATHB=$$^%L1DC($P(^KLF(NMB,"H",HB),"\",4),4)
 ..I DATHB<$$^%L1DC(DAT1,3)!(DATHB>$$^%L1DC(DAT2,3)) S ER=2 Q
 ..S SHUM=$P($G(^KLF(NMB,"H",HB)),"\",2)
 ..S MAM=$J($P($G(^KLF(NMB,"H",HB)),"\",3),2,2)
 .;
 .I STRING'["+",STRING["^MLY" D  Q:ER  ;------ MLY JASHAN
 ..I $G(VD)=1 S ER=3 Q
 ..S SHUM=0,(DATHB,NAME)=""
 ..N A S A=$G(@("^["""_^UCI("MLG")_"""]"_$P(STRING,"^",2))) I A="" S ER=1 Q
 ..S SHUM=$P(A,"*",10)
 ..S DATHB=$$^%L1DC($P(A,"*",15),3)
 ..S NMB=$P(STRING,"^")
 ..I DATHB<$$^%L1DC(DAT1,3)!(DATHB>$$^%L1DC(DAT2,3)) S ER=2 Q
 ..S MAM=$P(A,"*",10)-$P(A,"*",9)
 .;
HB1 .I NMB'="" S NAME=$G(^LKH(NMB))
 .S I=I+1,^TEMPDH($P,I)=$$^%L1DC(DATHB,1)_"\"_HB_$S(STRING0["+M":"M",STRING0["^MLY":"<",STRING0["+":"",1:"+")_"\"_SHUM_"\"_MAM_"\"_NMB_"\"_NAME_"\@@"
 .S SUM=SUM+SHUM,SMAM=SMAM+MAM
 ;
 S SLMAM=SUM-SMAM
 G PRINT
 Q
PRINT I '$D(^TEMPDH($P)) S %FNAME="" S %SAY=" ! mipezp oi` " X %XMSGV(1) Q
 S SUMH=I,SUM=$J(SUM,2,2) S %FNAME="SUMH" D V^%L1SC
 S %SC("MIUN")="" D GETFG^%L1SC K %SC
 S %GET="99 - qitcdl , 97 - EXCEL-l uaew oikdl " D N^%L1GET
 I %S=99!(%S=97) D
 .I %S=97 S %L1SCPC("EXCEL")=""
 .D KOT^KLPCTZ S %L1SCPC("ZLIST")=""
 .D ^%L1SCPC K %L1SCPC
 S %FNAME="" Q
 ;
END K ^TEMPDH($P) L  Q
 ;
HESB ;
 I HESB'=$TR(%MOLD," ","") S %SC("ER")=1 Q
 I %OLDTO="F9",HESB D HESB1 D A^%L1SC S %SC("ST")=1 Q
 Q
HESB1 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,HESB,NMB) D ^%L1C
 I HESB["+" D  Q  ;--- JADANI
 .S NAMEDOC=$TR($TR("qn zipeayg",%TES1,%TES2),%TEN,%THB),NRZD=2
 .S CODDOC="H",%OLDTO="",%SCRN="TZK"
 .S NUMBER=+HESB D ^KLINIT
 .D NUMBER^KLTZ
 ;
 I HESB["<" D  Q
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,HESB) D ^%L1C
 .N A,UCI,TD,HZM,SHANA,STR,TSTR
 .S A=$G(^KLIN("H",+HESB)) Q:A=""  Q:A'["^MLY"
 .S SHANA=$$^%L1IND(A,1),STR=$$^%L1IND(A,2),TSTR=$$^%L1IND(A,3)
 .S TD=$$^%L1IND(A,5) Q:TD=""
 .S UCI=$$^%L1UCI
 .;;D SAVE^%L1SVMEM
 .;;V 2:$J:+$ZU("MLY"):2,108:$J:200000:4
 .;;D REST^%L1SVMEM
 .S $ZROUTINES=^UCI("MLR"),$ZGBLDIR=^UCI("MLG")
 .S MRK=$$MRK^L2MRK(STR,TSTR)
 .I SHANA=""!(MRK="")!(STR="")!(TSTR="") G RST
 .S OPT=""
 .D VW^L2TZ(SHANA,STR,TSTR,2,TD)
RST .S $ZGBLDIR=^UCI("MGG"),$ZROUTINES=^UCI("MGR")
 .;;K  D REST^%L1SVMEM
 .
 ;
 I HESB["M" D  Q
 .N LKH,KLTZHB,HB S LKH=NMB S KLTZHB="",HB=+HESB Q:'$L(LKH)  D ^P1LHBM
 ;
 N LKH,KLTZHB,HB S LKH=NMB S KLTZHB="",HB=+HESB Q:'$L(LKH)  D ^P1LHB
 Q
MAM(STRING,HB) ;
 N MAM S MAM=0
 N N S N="" F  S N=$O(^KLIN("H",HB,STRING,N)) Q:N=""  D
 .N SHANA,MRK,TD,STR,TSTR,A
 .S SHANA=$P(N,"-"),MRK=$P(N,"-",2),TD=$P($G(^(N)),"\",3)
 .Q:SHANA=""  Q:MRK=""  Q:TD=""
 .S STR=$P($G(^[^UCI("MLG")]YZRN(MRK,10)),"*",3) Q:STR=""
 .S TSTR=$P($G(^[^UCI("MLG")]YZRN(MRK,10)),"*",4) Q:TSTR=""
 .S A=$G(^[^UCI("MLG")]MLY(SHANA,STR,TSTR,2,TD))
 .I $J($P(A,"*",9)*1.18,1,0)'=$J($P(A,"*",10),1,0) S ^A(MRK_"-"_TD)=A
 .S MAM=MAM+$P(A,"*",10)-$P(A,"*",9)
 Q MAM
