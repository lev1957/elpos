%L2TRP ;                                       [ 29.07.01 11:33 AM ] [ 19.07.01  9:16 AM ] [ 07.07.01  6:12 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%L1TRG) D ^%L1C
0 K (%L1TRG) D ^%L1C
 S J=0 K MM F I=1:1 S T=$T(MENU+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" zegewll "_$S($D(%L1TRG):"milaelb",1:"dpkez ipekcr")_" xeciy "
 S MAC="MM" D ^%L2MENU I %I=1 Q
 D @MM1(%I) G 0
MENU ;
 ;1; d ` i vi ;
 ;1; mipekcr xeciy;SEND;
 ;1;   mixeciy lewehext;PROT;
 Q  ;
SEND ;
 I $L($G(^%L1MODJ)),$G(^%L1MODJ)'=$$^%L1ZU(0) S %GET="WORKING WITH A JOB FROM OTHER UCI ! " D N^%L1GET Q
 L ^L1TRPRG:1 E  S %SAY=" WORKING WITH A JOB FROM OTHER TERMINAL ! " X %XMSGV(1) Q
 J ^%L1MODJ:90
 S UCI=$P($$^%L1ZU(0),",")
 I $D(^TEMPL($P)),$D(^TEMPR($P)) D  G:%S=0 END G:%S=1 Z1
 .S %S=1
 .I '$D(%L1TRG) S %SCRN="L1TRP" D ^%L1SC I %BS S %S=0 Q
 .S %SCRN="L1TRPL" D ^%L1SC
 .S %GETIN=1,%GET=" 2 - ycg xeciy ligzdl ,1 - xeciya jiyndl " D N^%L1GET
 ;
 K ^L1TRPRG,^TEMPL($P)
 ;
 I $D(%L1TRG) D  G LAK ;---- ^L1TRPRG - LIST OF GLOBALS
 .K ^UTILITY($J)
 .W %ENG U $P:(ECHO:WRAP) D ^%GSEL U $P:(NOECHO:NOWRAP)
 .S MAC1="^UTILITY($J)",MAC2="^L1TRPRG" D ^%S1GC1
 .K ^UTILITY($J)
 ;
 ;--------------------------- ROUTINES
 K ^TEMPR($P) D GET
PRG S %SCRN="L1TRP",%SC("A")="" D ^%L1SC G:%BS END
 I '$D(^TEMPR($P)) G END ;--- ^TEMPR($P - LIST OF PROGRAMMS
LAK K ^TEMPL($P) ;-- ^TEMPL($P LIST OF CLIENTS & MODEMS
 I $D(^LAK) D
 .K %Q S %Q("Z")="AUTOANSWER mr zegewld lk xegal" D N^%S2ASK I YES D
 ..S N="",I=0 F  S N=$O(^LAK(N)) Q:N=""  D
 ...S MODEM=$P($G(^(N,1)),"\",3) Q:'MODEM  Q:$P($G(^LAK(N,1)),"\",7)'="k"
 ...S I=I+1,^TEMPL($P,I)=N_"\"_$G(^LAK(N))_"\"_MODEM_"\"
 ;
 S %SCRN="L1TRPL" D ^%L1SC I %BS G PRG
Z1 ;
 S $ZT="S zr=$R "_^ZT_"ZG "_$ZL_":ERR"
 I $D(%L1TRG) G Z2
 ;-----------------------------  ROUTINES
 F %I=1:1 Q:'$D(^TEMPR($P,%I))  D
 .S SHEM=$TR($P($G(^(%I)),"\")," ","") Q:'$L(SHEM)
 .I '$D(^ (SHEM)) Q
 .X "ZL @SHEM F %I1=1:1 Q:$T(+%I1)=""""  S ^L1TRPRG(SHEM,%I1)=$T(+%I1)"
 .I '(%I#10000) U 0 W "."
 I '$D(^L1TRPRG) S %SAY=" ! xeciyl mipezp oi`" X %XMSGV(1) G END
 K %Q S %Q("Z")="xcyl " D N^%S2ASK I 'YES G END
Z2 ;
 I '$D(^TEMPL($P)) G END
 F I=$O(^TEMPL($P,99999),-1):-1:1 Q:$P(^(I),"\",4)["OK"
 S:I<1 I=1
 X %chista S INTR=0
 ;
 F L1TRPRGL=I:1 Q:'$D(^TEMPL($P,L1TRPRGL))  D  G:INTR END
 .S A=$G(^(L1TRPRGL))
 .D G^%L1SCV("L1TRPL",A) Q:SIMAN="OK"  ;--> LKH,LKH1,MDPHONE,SIMA
 .D MODEM
END0 S IND=$P($H,",",1)_$TR($J($P($H,",",2),5)," ",0)
 S MAC1="^TEMPL($P)",MAC2="^L1TRPROT(IND,""L"")" D ^%S1GC1
 D PROT
 K ^L1TRPRG,^TEMPR($P),^TEMPL($P),^UTILITY($J)
END L  Q
 ;
GET ;
 U 0 W %ENG
 X %chista
 W !?10,$P($P($ZV,","),"-")," - ","FIRST LINE DISPLAY UTILITY"
 W !?16,$ZHL(1,"dd-MON-yy")," ",$ZHL(2,"bh:mm P")
 U 0 K ^TEMPR($P) U $P:(ECHO:WRAP)
 K QUIT D INT^%RSEL I $D(QUIT) W !,"NO ROUTINES SELECTED" Q
 S %SAY=" ... oznd `p` " X %XMSGN
 S N="",I=0 F  S N=$O(^UTILITY($J,N)) Q:N=""  D
 .S I=I+1,^TEMPR($P,I)=N_"\"_$$HRA(N)
 U $P:(NOECHO:NOWRAP)
 Q
PROG ;
 I %OLDTO="F7" D  S %SC("ST")=1 Q
 .N N,NR K ^L1TRP($P)
 .S N="" F  S N=$O(^ (N)) Q:N=""  S ^L1TRP($P,N)=""
 .S MAC="^L1TRP($P)"
 .S %L1("BE")=6
 .S %L1("EU")=2
 .S %L1("T1")="                        dxrd                        |    dpkez  "
 .S %L1("TXT1")="%ENG_$$HRA^%L1TRP(%NXN)\/$$ENG^%L1FRM(%NXN,8)<>8"
 .D ^%L1NU Q:FLAG'=""
 .S PROG=INDEX,HRA=$$HRA(PROG),%SC("TO")="PL"
 Q:PROG=""
 I %OLDTO="F9" D ^%L1CALL("VIEW^%L1TRP(PROG)",%SCRN,"PROG") S %SC("ST")=1 Q
 I '$D(^ (PROG)) S %SC("ER")=1 Q
 S HRA=$$HRA(PROG)
 Q
HRA(PROG) ;
 N HRA
 S HRA="" X "ZL @PROG S HRA=$$ENG^%L1FRM($$SPA^%L1FRM($P($T(+1),"";"",2,40)),55)"
 Q HRA
 ;
VIEW(PROG) ;
 K ^TMPS111($J)
 X "ZL @PROG F I=1:1 Q:$T(+I)=""""  S ^TMPS111($J,I)=$T(+I)"
 D ^%S2VIEW
 K ^TMPS111($J)
 Q
 ;
LKH ;
 I %OLDTO="F7"!(%OLDTO="F6") D  S %SC("ST")=1 Q
 .N SHM,%S,MAC,%L2VIEW S SHM="",GLB="^TEMPL($P)"
 .I %OLDTO="F6" S %GET="my zligz++23,60,HH#++10,H,I" D ^%L1GET Q:%S=""!(%TO="ESC")  S SHM=%S
 .K ^TEMPH($P,"EZ")
 .N N,I S N="" F  S N=$O(^LAK(N)) Q:N=""  D
 ..N OK S OK=1
 ..N I F I=1:1 Q:'$D(@GLB@(I))  I N=$P(^(I),"\") S OK=0 Q
 ..Q:'OK
 ..I $L(SHM),$$HBR^%L1FRM($G(^LAK(N)),$L(SHM))'=SHM Q
 ..I $P($G(^LAK(N,1)),"\",7)'="k" Q
 ..S ^TEMPH($P,"EZ",N)=$J($P($G(^LAK(N,1)),"\",3),10)_" | "_$$HBR^%L1FRM($TR($G(^LAK(N)),"|","/"),22)_"|"_$J(N,10)_" "
 .S MAC="^TEMPH($P,""EZ"")"
 .S %L2VIEW("T1")=": miyexc zegewl , 'geex' ywn zxfra ,oiivl `p"
 .S %L2VIEW("Y1")=6
 .S %L2VIEW("H")=14
 .S %L2VIEW("FIND")=2
 .S %L2VIEW("SORT")=2
 .S %L2VIEW("SORT",2)="H"
 .S %L2VIEW("SORT","MASTER")=1
 .S %L2VIEW("SORT","HEAD")="    mcen    |            my          |    xtqn   "
 .D ^%L2VIEW I $L($G(%L2VIN)),'$D(^L2VMM($J,%L2VIN)),%L2VIN,$G(%I) S ^L2VMM($J,%L2VIN)=%L2VNM
 .I '$D(^L2VMM($J)) D A^%L1SC S %SC("ST")=1 Q
 .S N="",I=0 F  S N=$O(^L2VMM($J,N)) Q:N=""  D
 ..N LKH,MODEM,SHEM
 ..S LKH=$$SPA^%L1FRM($P(^L2VMM($J,N),"|",3))
 ..S SHEM=$$SPA^%L1FRM($P(^L2VMM($J,N),"|",2))
 ..S MODEM=$$SPA^%L1FRM($P(^L2VMM($J,N),"|",1))
 ..D ADD^%L1GSEQ(GLB,SH+I,LKH_"\"_SHEM_"\"_MODEM)
 ..S I=I+1
 .K ^L2VMM($J),^TEMPH($P,"EZ")
 .D GET^%L3MBG
 .D A^%L1SC
 Q:$G(LKH)=""  S LKH1=$G(^LAK(LKH))
 S MDPHONE=$P($G(^LAK(LKH,1)),"\",3)
 S %SC("TO")="PL"
 Q
 ;
MODEM ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%L1TRG,MDPHONE,LKH,LKH1,L1TRPRGL,UCI,INTR) D ^%L1C
 S JOB=$O(^L1TRPRM(999999),-1)+1
 I $D(%L1TRG) S ^L1TRPRM(JOB,"G")=1
 D ^%L1REF("^L1TRPRG")
 M ^L1TRPRM(JOB,"SRC")=^L1TRPRG
 I '$D(%L1TRG) M ^L1TRPRM(JOB,"REF")=%L1REF
 S ^L1TRPRM(JOB,"PORT")=$G(^PL("MDPORT")),INTR=0
 S ^L1TRPRM(JOB,"PHONE")=MDPHONE
 S ^L1TRPRM(JOB,"XON")=$G(^PL("MDXON"))
 S ^L1TRPRM(JOB,"LKH")=$G(LKH)
 S ^L1TRPRM(JOB,"LKH1")=$G(LKH1)
 S ^L1TRPRM(JOB,"UCI")=UCI
 S ^L1TRPRM(JOB,"STAT")="S\"_$P_"\"_$H
ENDM Q
 ;
ERR L  S %NOASKEXIT="" G ER^%L1X
 ;
PROT ;
 K %L1
 S MAC="^L1TRPRM"
 S %L1("BE")=4
 S %L1("EU")=1
 S %L1("T1")=" qehhq |    xcey izn   |xeciyl oken izn|     lawnd my     | lawnd 'qn|xtqn"
 S %L1("TXT1")="$$STAT^%L2TRP(%NXN)\/$$TIMEN^%L2TRP(%NXN)\/$$TIMER^%L2TRP(%NXN)\/$G(^L1TRPRM(%NXN,""LKH1""))\/$G(^L1TRPRM(%NXN,""LKH""))\/%NXN"
 ;S %L1("PLACE")="D PLACE^%L2TRP"
 S %L1("DO")="D DO^%L2TRP"
 S %L1("US")="%NXN?1N.N"
 S %L1("TIME")=20
 S %L1("REV")=""
 D ^%L1NU I FLAG="TIME" G PROT
 Q
DO W *27,7 S %GET=" 3 - zerced, 2 - xcyl , 1 - bivdl "
 D N^%L1GET I %TO="END"!(%S="") W *27,8 Q
 N JOB,STAT S JOB=INDEX
 S STAT=$TR($P(%NXS,"|")," ","")
 ;
 I %S=1,$D(^L1TRPRM(JOB,"G")) D  Q
 .K ^L1ADR($J) M ^L1ADR($J)=^L1TRPRM(JOB,"REF")
 .S %L1GM("VIEW")="" D ^%L1RGR1 K %L1GM
 ;
 I %S=1,'$D(^L1TRPRM(JOB,"G")) D  Q
 .K ^L1ADR($J) M ^L1ADR($J)=^L1TRPRM(JOB,"SRC")
 .S %L1RM("VIEW")="" D ^%L1RGR1 K %L1RM
 ;
 I %S=2 D  Q
 .N A S A=$TR($P($G(^L1TRPRM(JOB,"STAT")),"\",3),",","")
 .I A S ^L1TRPRM(JOB,"STAT",A)=^L1TRPRM(JOB,"STAT")
 .S ^L1TRPRM(JOB,"STAT")="S\"_$P_"\"_$H
 .S %SAY=" aey xcey uaew ++12,48,HH,I,R" X %XMSG H 1
 .S %L1OLD("TIME")=1 J ^%L1MODJ
 ;
 I %S=3 D  Q
 .K ^TMPS111($J) N N,J
 .S J=0,N="" F  S N=$O(^L1TRPRM(JOB,"MSG",N)) Q:N=""  D
 ..S J=J+1,^TMPS111($J,J)=$J(^(N),70)
 .D ^%S2VIEW K ^TMPS111($J)
 Q
STAT(JOB) ;
 N STAT
 S STAT=$P($G(^L1TRPRM(JOB,"STAT")),"\")
 I STAT="S" Q "oken"
 I STAT="M" Q "xywzn"
 I STAT="D" Q "xcyn"
 I STAT="O" Q "OK"
 I STAT="N" Q "NOK"
 Q ""
TIMEN(JOB) N TM S TM=$G(^L1TRPRM(JOB,"END")) I TM="" Q ""
 Q $$^%L1DC(TM,1)_" "_$$T^%L1TIME($P(TM,",",2))
TIMER(JOB) N TM S TM=$P($G(^L1TRPRM(JOB,"STAT")),"\",3) I TM="" Q ""
 Q $$^%L1DC(TM,1)_" "_$$T^%L1TIME($P(TM,",",2))
