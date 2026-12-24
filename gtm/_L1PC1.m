%L1PC1 ;NEW PROGRAM                                       [ 20.09.07 15:17 ] [ 01.07.07 10:08 ] [ 12.06.07 12:12 ]
 ;INPUT: ---%L1PC("COD"),%L1PC("RZD"),%L1PC("FILE")
 ;          %L1PC("F9"),%L1PC("F9","HELP")
 ;--------------------------------------
 N A,COL1,COLRKV,DL,FLDNUM,FRSTFL,I,ID,LASTFL,POZ,TAB,TB0,TB,TB1,TB2,SMY,XX,XX0
 N MK,MKIN1,MON,RR,RGS,RKV,PRITOG,SOF,VGR,RSTR,PRTN,FL,FLDNUM1,RKV1O,LASTRKV,LASTRKVN
 S PRTN=$P
 N GLOB,DLD S GLOB="^"_%L1PC("FILE")_"(PRTN,",%PG=1
 K ^TREPK0(PRTN) S MAC1="^TREPK(PRTN)",MAC2="^TREPK0(PRTN)" D ^%S1GC1
A0 I $D(^rep(%REPN,"SHP","KOD")) S %L1PC("SHP","PAGE")=1,%L1PC("SHP","KOD")=^("KOD"),%L1PC("SHP","PROG")=$G(^("PROG"))
 S %L1PC("SHP","PRPC")=1
A S KOLM=1 S FLDNUM=$L(%L1PC("COD"),"*"),%HBRY=""
 S KOTNUM=1
 S FRSTFL=1+$G(COL01)
 ;---- FORM. MAKETA
 S TAB="",RGS="",KOT(1)="",OK=1,DLD=0
 F I=1:1:$L(%L1PC("COD"),"*") S ID=$P(%L1PC("COD"),"*",I) I ID'="" S:'$D(^rep(%REPN,0,ID)) OK=0 Q:'OK  D
 .S DL=$P(^rep(%REPN,0,ID),";",2)
 .S TAB=TAB_DL_"*" I I'<FRSTFL S DLD=DLD+DL+1
 .S RGS=RGS_$S(DL["H":"H",DL[",":"N",1:"E")_"*"
 .S KOT(1)=KOT(1)_$P(^rep(%REPN,0,ID),";")_"*"
 I 'OK S %SAY="( "_ID_"-l zexcbd xqeg ) ieby %L1PC " X %XMSGV(1) G END
 S TAB=$E(TAB,1,$L(TAB)-1),RGS=$E(RGS,1,$L(RGS)-1)
 I $$^%L1DISP(USTR) W %HBR U $P:(NOECHO:NOWRAP) N %ECHO
 F I=FRSTFL:1:FLDNUM S A=$P(%L1PC("COD"),"*",I) Q:A?1"x"1N.N
 S COLRKV=I-1
 S LASTRKV="",LASTRKVN=0 F I=1:1:FLDNUM I $P(%L1PC("FLD"),"*",I)?1"x"1N.N,I>1 S LASTRKV=$P(%L1PC("FLD"),"*",I-1) Q
 I LASTRKV'="" F I=1:1:FLDNUM I LASTRKV=$P(%L1PC("COD"),"*",I) S LASTRKVN=I Q
 D MASAH
 S VGR=0 I $D(%L1PC("VGR")) S VGR=%L1PC("VGR")
 S SMY0=VGR+1 I $G(COL0) S VGR=VGR+3
 S RSTR=21-VGR U 0 I '$$^%L1DISP(USTR) S RSTR=52-VGR
 I '$$^%L1DISP(USTR) S GW=$S(DLD>75:122,1:75) ;$$^%L1PCGW(%REPN)
 ;------------ OPR-E KOL REKV NA 1-J STR
 S MON=0 F I=FRSTFL:1:FLDNUM S A=$P(TAB,"*",I) Q:(MON+A+1>GW)  S MON=MON+A+1,COL1=I
 ;I MON<75 S GW=75
 I COLRKV<COL1,COL1<FLDNUM S COL1=COLRKV
 ;------------  OPR-E SMESH.
 S TB0=0 I $G(COL0) F I=1:1:COL0 S TB0=TB0+$P(TAB,"*",I)+1 ;---- SHAPKA
 S TB1=0 F I=FRSTFL:1:COL1 S TB1=TB1+$P(TAB,"*",I)+1 ;---- 1-ST LINE
 K POZ S POZ(FRSTFL)=GW+1
 F I=FRSTFL+1:1:COL1 S POZ(I)=POZ(I-1)-$P(TAB,"*",I-1)-1
 S TB2=0 F I=COL1+1:1:FLDNUM S TB2=TB2+$P(TAB,"*",I)+1 ;***LEV 30.03
 I $$^%L1DISP(USTR) S TB1=GW-TB1,TB2=GW-TB2-2
 I '$$^%L1DISP(USTR) S TB1=GW-TB1\2,TB2=GW-TB2-2\2
 S TB0=GW-TB0\2 F I=0:1:2 S:@("TB"_I)<0 @("TB"_I)=0
 K POZ0
 S POZ0(COL0)=TB0+$P(TAB,"*",COL0)+2
 F I=1:1:COL0-1 S POZ0(COL0-I)=POZ0(COL0-I+1)+$P(TAB,"*",COL0-I)+1
 S LASTFL=COL1,TB=TB1
 S SMY=2+VGR+(COL1<FLDNUM)
001 U 0
 S SOF=$O(@(GLOB_"999999)"),-1) ;---- SOF - CSLO ZAP V FILE
 S MKIN1=GLOB_"RR)",MK=1 ;--- MK1 - N ZAP V FILE=N 1-J ZAP NA EKR
 S LNT=$S(LASTFL<FLDNUM:(RSTR\2)-KOTNUM,1:RSTR-KOTNUM) ; 2 STR ILI 1 STR
 I '$$^%L1DISP(USTR) S LNT=LNT-1 S %L1PC("SHP","PRPC")=1 D ^%L1PC2 G:$D(%L1PC("END")) END U 0 S %GET="<DONE>" D N^%L1GET S %S=0 G 10 ;G END
01 ;
 ;;I '$D(%L1PC("SHP","KOD")) D KOT^%L1PC
 D KOT^%L1PC
 D 11 K GL
 S FRST=""
1 S %GET=": {}0{}-d`ivi {}F10{}-oein {}F8{}-yetig {}END{}-oexg` {}HOME{}-oey`x {}PGDW{}-`ad {}PGUP{}-mcew jqn#1"
 I $G(%CVET) S %CL00=$G(%CL0),%CL0=%CL1
 S %ZMSF="" D N^%L1GET
 I $D(%CL00) S %CL0=%CL00 K %CL00
10 X %XCL I %S=0!($G(%TO)="END") D  G:%S=1 01 G:'$$^%L1DISP(USTR)&'$G(%EROP) A0 G:'$G(%EROP) END I $G(%EROP) G END
 .W *27,"[;24r"
 .I $D(%L1PC("END")) D @%L1PC("END") Q  ;--- PRINT PROGRAMM
ZP .S USTR=0,%EROP="",%GET="99-qitcdl ,97-EXCEL -l uaew oikdl ,96-xenyl ,95-xeciyl oikdl ,1-dbvdl xefgl"
 .I $D(^r($J)),%L1PC("COD")["LKH" S %GET="99-qitcdl, 98-zewacn qitcdl ,97-EXCEL -l uaew oikdl,1-dbvdl xefgl"
 .D N^%L1GET
 .
 .I %S=99 S USTR=3 D LPT^%L1PC Q
 .
 .I %S=1 S %PG=%PG+1 D PGUP Q
 .
 .I %S=97 D EX G ZP
 .
 .I %S=96!(%S=95) D  Q
 ..N OTB S OTB=%S N %S
 ..F  S %GETHB="" S %GET=": dxrd #30" D N^%L1GET S HEARA=%S Q:$L(HEARA)
 ..K %GETHB
 ..N SUGM S @("SUGM="_%L1SUG)
 ..I OTB=95 K %L1LPT("SND") D  Q:'$G(%L1LPT("SND"))
ZM ...S %GET=": fkxnl xeciyl oikdl ++13,60,HH,,R#++4,E,I++++++^MRKZ\\\\VP" D ^%L1GET Q:%S=""!(%TO="END")
 ...S %L1LPT("SND")=%S I %L1LPT("SND")=$$^%L1MRK S %SAY=" ! jnvrl xcyl mrh oi` " X %XMSGV(1) G ZM
 ...S %L1LPT("SND","ARX")=^rep(%REPN)_"\"_SUGM_"\"_HEARA
 ..I OTB=96 K %L1("ARX") S %L1LPT("ARX")=^rep(%REPN)_"\"_SUGM_"\"_HEARA
 ..S %L1LPT("DEV")=54,USTR=3 D LPT^%L1PC
 .
 .I $D(^r($J)),%L1PC("COD")["LKH",%S=98 K ^TEMP(PRTN),^VRM($J) D  D 11 G ZP
 ..S %S=1 ;N %S F  S %GET="2 - SMS xcyl , 1 - zewacn qitcdl " D N^%L1GET Q:"12"[%S
 ..Q:'%S
 ..N IND,LKH,I S IND=$$^%L1FP(%L1PC("COD"),"*","LKH",1)
 ..F RR=1:1 Q:'$D(@MKIN1)  S LKH=$P(@MKIN1,"*",IND) I LKH'="" S ^VRM($J,LKH)=""
 ..S LKH="" F I=1:1 S LKH=$O(^VRM($J,LKH)) Q:LKH=""  S ^TEMPL(PRTN,I)=LKH
 ..I %S=1 D ^P1MDB K ^TEMPL(PRTN),^VRM($J) Q
 ..
 ..N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 ..K ^TMPL(PRTN) S I=0
 ..N N S N="" F  S N=$O(^VRM($J,N)) Q:N=""  D
 ...S PEL=$$PELE^P1L(N) I 'PEL,$$PEL^%L1TRSNS(N) S PEL=N
 ...Q:'PEL
 ...S I=I+1,^TMPL(PRTN,I)=N_"\"_$G(^LKH(N))_"\"_PEL
 ..K ^TMPR(PRTN) S ^TMPR(PRTN)="" D SEND^%L1TRSNS
 ;
 I $G(%TO)="F9",'$D(%L1PC("F9")),$$^%L1UCI="MLY" D  D MASAH,PG G 01
 .I '$D(PLSPK) N (%UPRCOD,%XMSGV,%XMSGN,%XMSG,MSP,PARIT,%MBG) D ^L2PARIT Q
 .S %GET=": zipeayg xtqn #8" D N^%L1GET Q:%S=""!($G(%TO)="END")
 .S HBNT=%S
 .N STR,TSTR,ISKA,SPK S STR=^YZRN($G(^MRK($P),1000),10),TSTR=$P(STR,"*",4),STR=$P(STR,"*",3) D  D:ISKA HB^PLSPKCHI I 'ISKA Q:$G(FLAG)'=""  S %SAY=" zkxrna zniiw `l dfk xtqn mr zipeayg " X %XMSGV(1)
  ..S SPK=$O(^MHSBI(HBNT,"")) I SPK="" S ISKA="" Q
  ..I $O(^MHSBI(HBNT,SPK))="" S ISKA=$G(^MHSBI(HBNT,SPK)) Q
  ..S MAC="^MHSBI(HBNT)" K %L1 S %L1("EU")=2,%L1("BE")=7
  ..S %L1("T1")="    wtq my          | wtq | zipeayg "
  ..S %L1("TXT1")="$G(^YZRN(%NXN))<>20H\/%NXN<>5\/HBNT<>9"
  ..D ^%L1NU I FLAG'="" S ISKA="" Q
  ..S ISKA=$G(^MHSBI(HBNT,INDEX))
 .Q
 I $G(%TO)="F9",$D(%L1PC("F9"))#2 D  D PG S %TO="" G 01
 .N N S N="" F  S N=$O(%L1PC("F9",N)) Q:N=""  S @N=$G(%L1PC("F9",N))
 .D @%L1PC("F9")
 .D MASAH
 ;
 I $G(%TO)="UP" D UP G 01
 I $G(%TO)="DW" D DW G 01
 I $G(%TO)="PGUP" D PGUP G 01
 I $G(%TO)="PGDW" D PGDOWN G 01
 I $G(%TO)="ENDS" S %PG=%PG+1,MK=SOF-$S(LASTFL=FLDNUM:8,1:4) S:MK<1 MK=1 S %PG(%PG)=MK S %SAY=" mcew ziid eay jqnl jze` xifgi <PGUP> " X %XMSGV(1) G 01
 I $G(%TO)="HOME" G 001
 ;
 I $G(%TO)="F8" S OK=0 D  X:'OK "S %SAY="" mipezp oi` "" W *7 X %XMSGV(1) " S:'OK MK=%PG(%PG) G:'OK 01 I OK S MK=RR-1 G 01
F8 .K JJ,RKV S JJ=0 F I=1:1:COL0 S A=$P(%L1PC("COD"),"*",I) I A?1U.U S JJ=JJ+1,JJ(JJ)=I D  Q:I<0
 ..S %GET="++"_(SMY0+2)_","_POZ0(I)_",HH#"
 ..S %GET=%GET_$P($G(@(GLOB_MK_")")),"*",I)
 ..S %GET=%GET_"++"_$P(TAB,"*",I)_",E,I"_$S($D(^rep(%REPN,0,A,"FILE"))&($E($G(^("FILE")))'="+"):"++++ F6 - my yetig ,F7 - dbvd ++"_^rep(%REPN,0,A,"FILE")_"++"_$S(A="PRT":"S %S=$TR($J(%S,8),"" "",0)",1:""),1:"")
 ..S %GET("REST")="D 11^%L1PC1" D ^%L1GET I $G(%TO)="END" D  Q
 ...I I=1 S I=-1 Q
 ...I $D(JJ(JJ-2)) S JJ=JJ-2,I=JJ(JJ) Q
 ...S I=0,JJ=0 Q
 ..I $P(TAB,"*",I)["." S %S=$TR($J(%S,$P(TAB,"*",I))," ",0)
 ..I %S S RKV(I)=%S
 .Q:I'>0
 .S %YY=(3+VGR),%XX=0 X %POSIC W %chists
 .K JJ S JJ=0 F I=FRSTFL:1:COL1 S A=$P(%L1PC("COD"),"*",I) I A?1U.U S JJ=JJ+1,JJ(JJ)=I D  Q:I<0
 ..S %GET="++"_(3+VGR)_","_POZ(I)_",HH#++"_$P(TAB,"*",I)_",E,I"_$S($D(^rep(%REPN,0,A,"FILE"))&($E($G(^("FILE")))'="+"):"++++ F6 - my yetig ,F7 - dbvd ++"_^rep(%REPN,0,A,"FILE")_"++"_$S(A="PRT":"S %S=$TR($J(%S,8),"" "",0)",1:""),1:"")
 ..S %GET("REST")="D 11^%L1PC1" D ^%L1GET I $G(%TO)="END" D  Q
 ...I I=FRSTFL S I=-1 Q
 ...I $D(JJ(JJ-2)) S JJ=JJ-2,I=JJ(JJ) Q
 ...S I=FRSTFL-1,JJ=0 Q
 ..I %S S RKV(I)=%S
 .I I<0 G F8
 .Q:'$D(RKV)  S OK=0 F RR=%PG(%PG)+1:1 Q:'$D(@MKIN1)  Q:OK  S N="" F  S N=$O(RKV(N)) S:N="" OK=1 Q:OK  I RKV(N)'=$P(@MKIN1,"*",N) Q
 I $G(%TO)="F10",LASTRKVN D  G A0 ;--- MIUN NOSAF
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,LASTRKVN,COLRKV,%REPN,%L1PC,COL0,COL01,PRTN) D ^%L1C
 .N %L1,MAC
 .K ^TREPK1(PRTN) S ^TREPK1(PRTN,1)=" iqiqa oein " S J=1
 .F JJ=1:1:$L(%L1PC("FLD"),"*") I $P(%L1PC("FLD"),"*",JJ)?1"x"1N.N,$P($G(%L1PC("FLD0")),"*",JJ)'="-" S J=J+1,^TREPK1(PRTN,J)=$P(^rep(%REPN,0,$P(%L1PC("FLD"),"*",JJ)),";")
 .S MAC="^TREPK1(PRTN)"
 .S %L1("EU")=2,%L1("BE")=7,%L1("T1")=" : itl oein "
 .S %L1("TXT1")="%NXS<>16H"
 .D ^%L1NU K ^TREPK1(PRTN) I FLAG'="" Q
 .I INDEX=1 K ^TREPK(PRTN) S MAC1="^TREPK0(PRTN)",MAC2="^TREPK(PRTN)" D ^%S1GC1 Q
 .N I,I1,FL,A,IJ,IND S I=0,I1=0,FL=0
F101 .S I=I+1 I '$D(^TREPK(PRTN,I)) D VOZVR Q
 .S A=^TREPK(PRTN,I)
 .I A="" S I1=I,FL=0 G F101
 .I A?1"#"."#" D VOZVR S FL=0,I1=I G F101
 .I A?1"="."="1"*".E D VOZVR S FL=1 G F101
 .I 'FL,$G(^TREPK(PRTN,I-1))'?.P,$G(^TREPK(PRTN,I))'?.P F IJ=COL01:-1:1 I $P(^TREPK(PRTN,I),"*",IJ)'=$P(^TREPK(PRTN,I-1),"*",IJ) D VOZVR S I1=I-1 Q
 .I 'FL D  G F101
 ..S IND=$P(A,"*",COLRKV+INDEX-1)
 ..;;S IND=$E($J(IND*100,12,0),1,12)
 ..I IND?.E1A.E S IND=$$INV^%L1FRM(IND),IND=$E(IND_$J("",12-$L(IND)),1,12)
 ..I IND'?.E1A.E S IND=$E($J(99999900000-$P(IND,"."),12,0),1,12)
 ..S IND=IND_$J(I,5) ;$P(A,"*",1,LASTRKVN)
 ..S ^TREPK1(PRTN,IND)=A
 .G F101
 G 1
END I %TYPCRT["VT5" W %MODE80 ;$C(27),"[?3l"
 U 0 Q
 ;
VOZVR N II,N S N="",II=I1 F  S N=$O(^TREPK1(PRTN,N)) Q:N=""  D
 .S II=II+1,^TREPK(PRTN,II)=$G(^TREPK1(PRTN,N))
 K ^TREPK1(PRTN)
 Q
UP I %PG(%PG)<2 S %SAY=" dligz " X %XMSGV(1) S MK=%PG(%PG) Q
 S XX=$G(@(GLOB_(%PG(%PG)-1)_")")) S MK=%PG(%PG)-1
 I XX?."#",MK>1 S MK=MK-1
 Q
DW I MK'<SOF S %SAY=" seq " X %XMSGV(1) S MK=%PG(%PG) Q
 S XX=$G(@(GLOB_(%PG(%PG)+1)_")")) S MK=%PG(%PG)+1
 I XX?."#",MK<SOF S MK=MK+1
 Q
PGUP ;
 K %PG(%PG) S %PG=%PG-1
 I %PG<1 S %SAY=" dligz " X %XMSGV(1) S %PG=1,MK=1,%PG(1)=1 W *7 Q
 S MK=$G(%PG(%PG),1) S XX=$G(@(GLOB_MK_")")) I XX?1"#"."#",MK>1 S MK=MK-1
 Q
PGDOWN ;
 ;;F RR=MK+1:+1:MK+LNT S XX=$G(@(GLOB_RR_")"))
 ;;S MK=RR+(XX?1"#"."#")
 S %PG=%PG+1
 I MK>SOF S %SAY=" mipezp seq " X %XMSGV(1) G PGUP
 Q
11 ;  -------------------- DAF
 U $P:(NOECHO:NOWRAP) N XX
111 S XX=$G(@(GLOB_MK_")"))
 I XX?."#" S MK=MK+1
 K RKV1O D KOT
 W *27,"["_(KOTNUM+SMY)_";1H" S %COKR=0
 S %PG(%PG)=MK
 F RR=MK:1 Q:RR>(MK+LNT-1-%COKR)  S XX=$G(@(GLOB_RR_")")),XX0=$G(^(RR-1)) Q:XX?1"#"."#"  S:XX0?.P&(XX0["==") PRITOG="" D:$G(COL01)>$G(COL0)&'$D(PRITOG)  D PRT K PRITOG
 .Q:XX?.P
 .N %STR,%OKR,JJ S %OKR=0 S %STR=""
 .F JJ=COL01:-1:COL0+1 D VF D  ;--- SHAPKA MEJDU STROK
 ..S %STR=%STR_RKV1_":"_$P(KOT(1),"*",JJ)_"   "
 ..;;I RKV'?.P,RKV'?."0"1"."."0",RKV'=$G(RKV1O(JJ)) S %OKR=1,RKV1O(JJ)=RKV
 ..I RKV'=$G(RKV1O(JJ)) S %OKR=1,RKV1O(JJ)=RKV
 .I %OKR W !?(GW-$L(%STR)) W %CLI,$TR($TR(%STR,%TES1,%TES2),%TEN,%THB) S %COKR=%COKR+1
 .X %XCL
 S MK=RR
 I XX?1"#"."#" D
 .F JJ=FRSTFL:1:COL1 S $P(XX,"*",JJ)="-----------------"
 .D PRT
 I $D(%L1PC("F9","HELP")) S %SAY=%L1PC("F9","HELP") X %XMSGV
 Q
 ;-------------------- LINE
PRT ;
 U $P:(NOECHO:NOWRAP)
 X %XCL W !?TB I XX?.P&(LASTFL<FLDNUM) N XX S XX=$TR($J("",FLDNUM)," ","*")
 F JJ=LASTFL:-1:FRSTFL D:$D(KOTFL) FG("CF") D VSV
PRT1 U $P:(NOECHO:NOWRAP) S $X=0 D:%CVET FG("RF")
 W ":",$J($E(RR,$L(RR)-3,10),4) I LASTFL=FLDNUM G PRTE
 W !?TB2
 F JJ=FLDNUM:-1:LASTFL+1 X %LIGHT D FG("YF") D VSV
PRTE X %XCL
 Q
VSV N RKV1 D VF I RKV'?.P&$D(PRITOG),JJ'>LASTFL W %LIGHT1 ;%CLI
 I RKV1?.P1"="."=".P!(RKV1?.P1"-"."-".P) D FG("CF")
 W $TR($TR(RKV1,%TES1,%TES2),%TEN,%THB) X %XCL W " "
 Q
VF S RKV=$P(XX,"*",JJ)
 S RKV1=RKV
 N DL,DR,TB,SIGN
 S TB=$P(TAB,"*",JJ)
 S DL=+TB,DR=+$P(TB,",",2)
 S SIGN=TB["S"!(TB["+")
 ;
 I DR?1N.N,TB'[".",RKV?."+"."-"1N.N.".".N D  Q
 .I 'DR,$P(RKV,".",2) S DR=2
 .I 'SIGN S RKV1=$J(RKV,DL,DR)
 .I SIGN S RKV1=$J($FN(RKV,"+",DR),DL)
 .I $TR(RKV1," ","")="" S RKV1=$J($J("",DL\2)_"-",DL)
 ;
 S RKV1=$J($E(RKV,$L(RKV)-$P(TAB,"*",JJ)+1,255),$P(TAB,"*",JJ))
 Q
KOT ;-- INPUT: MK
 X %XCL
 N RR,JJ,XX,KOTFL W *27,"["_SMY0_";1H",*27,"[J" X %chiste
 S KOTFL=""
 I $G(COL0) D  ;----------------- PECHAT SHAPKI
 .N XX
 .W *27,"["_SMY0_";1H" S XX=KOT(1)
 .W !?TB0 F JJ=COL0:-1:1 D FG("CF"),VSV
 .F JJ=1:1:COL0 S $P(XX,"*",JJ)="================="
 .W !?TB0 F JJ=COL0:-1:1 D FG("CF"),VSV
 .S XX=$G(@(GLOB_MK_")"))
 .W !?TB0 F JJ=COL0:-1:1 X %LIGHT D FG("YF"),VSV
 S RR=$$^%L1HB("dxey") W *27,"["_(SMY-2+(COL1=FLDNUM))_";1H" S XX=KOT(1) D PRT
 S RR="-----" F JJ=FLDNUM:-1:FRSTFL S $P(XX,"*",JJ)="-----------------"
 I $$^%L1UCI="MLY",'$D(%L1PC("F9","HELP")) S %SAY=" F9 - "_$S('$D(PLSPK):"hixt qihxk bivdl ",1:" zipeayg bivdl ") X %XMSGV
 W *27,"["_SMY_";1H" D PRTK
 W *27,"["_(KOTNUM+SMY)_";1H"
 X %XCL
 Q
FG(FG) I %CVET,$$^%L1DISP(USTR) W %LIGHT1,%CV(FG)
 Q
PRTK ;
 I LASTFL'=FLDNUM G PRTK1
 X %XCL W !?TB F JJ=LASTFL:-1:FRSTFL D:$D(KOTFL) FG("CF") D VSV
 I $$^%L1DISP(USTR) U $P:(NOECHO:NOWRAP)
 W $J($E(RR,$L(RR)-3,10),4) Q
PRTK1 W !?TB2
 F JJ=FLDNUM:-1:LASTFL+1 X %LIGHT D VSV
 X %XCL
 Q
PG ;
 S MK=%PG(%PG) S XX=$G(@(GLOB_MK_")")) I XX?1"#"."#",MK>1 S MK=MK-1
 Q
MASAH I $$^%L1DISP(USTR) S GW=75 I $E(%TYPCRT,1,3)="VT5",DLD>GW,DLD<123 U $P:(NOECHO:NOWRAP) S GW=122 W %MODE132 S %L1PC("SHP","SM")=20
 D SHAP
 Q
SHAP I '$$^%L1DISP(USTR) S %L1PC("SHP","PRPC")=0,USTR=3 D ^%L3SHAP Q
 S USTR=0 D FG("YF") D ^%L3SHAP
 S %L1PC("VGR")=$G(%L1PC("SHP","SC"),1) X %XCL
 Q
EX ;
 N PRM,I,DL,RGS,DOT,%S S PRM(1)="~"
 F I=1:1:$L(%L1PC("COD"),"*") S ID=$P(%L1PC("COD"),"*",I) I ID'="" I $D(^rep(%REPN,0,ID)) D
 .S DL=$P(^rep(%REPN,0,ID),";",2)
 .S RGS=$S(DL["H":"H",DL[",":"N",1:"E")
 .S DOT=$P(DL,",",2),DL=+DL
 .S PRM(1)=$G(PRM(1))_RGS_","_DL_","_DOT_"*"
 S PRM(1)=$E(PRM(1),1,$L(PRM(1))-1)
 S PRM(2)="!*"_$G(^rep(%REPN))_"*"_$S($G(^rep(%REPN,"LPT"))="S":"Y",1:"N")
 S PRM(3)="#*"_COL0_"*"_COL01_"*"
 N RR S RR=3 D
 .N I,A,ST,L,NM,R0,%ME,%AD,IND
 .F I=1:1:$L(^rep(%REPN,"FLD"),"*") S A=$P(^rep(%REPN,"FLD"),"*",I) I $L(A) D
 ..Q:'$D(@("ME"_A))  Q:'$D(@("AD"_A))
 ..S %ME=$G(@("ME"_A)),%AD=$G(@("AD"_A))
 ..Q:%ME?1"-9"."9"&(%AD?1"9"."9")
 ..Q:%ME=""&(%AD="")
 ..Q:+%ME=0&(%AD?1"9"."9")
 ..S R0=$G(^rep(%REPN,0,A)),NM=$P(R0,";"),L=$P(R0,";",2)
 ..I L["D" D
 ...I %ME?6N S %ME=$$^%L1DC(%ME,1),%AD=$$^%L1DC(%AD,1) Q
 ...I %ME?5N S %ME=$ZD(%ME,"DD/MM/YY"),%AD=$ZD(%AD,"DD/MM/YY") Q
 ..S %ME=%ME_" "_NM_"n",%AD=%AD_" "_NM_" cr"
 ..S ST=%AD_"  "_%ME S RR=RR+1,PRM(RR)="?*"_ST
 D ^%L1PCEX
 Q
