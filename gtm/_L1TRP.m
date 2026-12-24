%L1TRP ;     [ 05.02.06 10:27 ] [ 31.01.06 11:50 ] [ 01.02.04 14:08 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%L1TRG) D ^%L1C
 L ^L1TRPRG:1 E  S %SAY=" WORKING WITH A JOB FROM OTHER TERMINAL ! " X %XMSGV(1) Q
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
 I $D(^TEMPL($P)),$D(^TEMPR($P)) D  G:%S=0 END G:%S=1 Z1
 .S %S=1
 .I '$D(%L1TRG) S %SCRN="L1TRP" D ^%L1SC I %BS S %S=0 Q
 .S %SCRN="L1TRPL" D ^%L1SC
 .S %GETIN=1,%GET=" 2 - ycg xeciy ligzdl ,1 - xeciya jiyndl " D N^%L1GET
 ;
 K ^L1TRPRG,^TEMPL($P)
 I $D(%L1TRG) D  G LAK
 .K ^UTILITY($J) X %chista
 .W %ENG U $P:(ECHO:WRAP) K %ZG D ^%GSEL U $P:(NOECHO:NOWRAP)
 .M ^UTILITY($J)=%ZG
 .M ^L1TRPRG=%ZG
 ;
 K ^TEMPR($P) D GET
PRG S %SCRN="L1TRP",%SC("A")="" D ^%L1SC G:%BS END
 I '$D(^TEMPR($P)) G END
LAK K ^TEMPL($P)
 I $D(^LAK) D
 .K %Q S %Q("Z")="AUTOANSWER mr zegewld lk xegal" D N^%S2ASK I YES D
 ..S N="",I=0 F  S N=$O(^LAK(N)) Q:N=""  D
 ...S MODEM=$P($G(^(N,1)),"\",3) Q:'MODEM  Q:$P($G(^LAK(N,1)),"\",7)'="k"
 ...S I=I+1,^TEMPL($P,I)=N_"\"_$G(^LAK(N))_"\"_MODEM_"\"
 S %SCRN="L1TRPL" D ^%L1SC I %BS G PRG
Z1 ;
 S %GET="TARGET UCI :++22,10,EE#++18,E,I" D ^%L1GET Q:%S=""!(%TO="END")  S UCI=%S
 N $ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":ERR"
 I $D(%L1TRG) G Z2
 F %I=1:1 Q:'$D(^TEMPR($P,%I))  D
 .S SHEM=$TR($P($G(^(%I)),"\")," ","") Q:'$L(SHEM)
 .I '$D(%ZR(SHEM)) Q
 .D RED1^%L1ED(SHEM)
 .M ^L1TRPRG(SHEM)=^S000($P) K ^S000($P)
 .U 0 W "."
 I $D(^L1TRPRG)<10 S %SAY=" ! xeciyl mipezp oi`" X %XMSGV(1) G END
 K %Q S %Q("Z")="xcyl " D N^%S2ASK I 'YES G END
Z2 ;
 I '$D(^TEMPL($P)) G END
 F I=$O(^TEMPL($P,99999),-1):-1:1 Q:$P(^(I),"\",4)["OK"
 S:I<1 I=1
 X %chista S ^l2md($P)=3,INTR=0
 F L1TRPRGL=I:1 Q:'$D(^TEMPL($P,L1TRPRGL))  D  G:INTR END
 .S A=$G(^(L1TRPRGL))
 .D G^%L1SCV("L1TRPL",A) Q:SIMAN="OK"
 .D MODEM I INTR K %Q S %Q("Z")="CONTINUE",%Q("X")=10,%Q("Y")=24 D ^%S1ASK I YES S INTR=0
END0 S IND=$P($H,",",1)_$TR($J($P($H,",",2),5)," ",0)
 I '$D(%L1TRG) S MAC1="^TEMPR($P)",MAC2="^L1TRPROT(IND,""R"")" D ^%S1GC1
 I $D(%L1TRG) S MAC1="^UTILITY($J)",MAC2="^L1TRPROT(IND,""G"")" D ^%S1GC1 S ^L1TRPROT(IND)="G"
 S MAC1="^TEMPL($P)",MAC2="^L1TRPROT(IND,""L"")" D ^%S1GC1
 K ^L1TRPRG,^TEMPR($P),^TEMPL($P),^UTILITY($J)
END L  Q
 ;
GET ;
 U 0 W %ENG
 X %chista
 U 0 K ^TEMPR($P) U $P:(ECHO:WRAP)
 K %ZR D ^%RSEL I '$D(%ZR) W !,"No routines selected" Q
 S %SAY=" ... oznd `p` " X %XMSGN
 S N="",I=0 F  S N=$O(%ZR(N)) Q:N=""  D
 .S I=I+1,^TEMPR($P,I)=N_"\"_$$HRA(N)
 U $P:(NOECHO:NOWRAP)
 Q
PROG ;
 I %OLDTO="F7" D  S %SC("ST")=1 Q
 .N N,NR,%ZR K ^L1TRP($P)
 .D ^%RSEL Q:'$D(%ZR)
 .S N="" F  S N=$O(%ZR(N)) Q:N=""  S ^L1TRP($P,N)=""
 .S MAC="^L1TRP($P)"
 .S %L1("BE")=6
 .S %L1("EU")=2
 .S %L1("T1")="                        dxrd                        |    dpkez  "
 .S %L1("TXT1")="%ENG_$$HRA^%L1TRP(%NXN)\/$$ENG^%L1FRM(%NXN,8)<>8"
 .D ^%L1NU Q:FLAG'=""
 .S PROG=INDEX,HRA=$$HRA(PROG),%SC("TO")="PL"
 Q:PROG=""
 I %OLDTO="F9" D ^%L1CALL("VIEW^%L1TRP(PROG)",%SCRN,"PROG") S %SC("ST")=1 Q
 I '$D(%ZR(PROG)) S %SC("ER")=1 Q
 S HRA=$$HRA(PROG)
 Q
HRA(PROG) ;
 N HRA
 S HRA="" D RED1^%L1ED(PROG)
 S HRA=$$ENG^%L1FRM($E($$SPA^%L1FRM($P(^S000($P,1),";",2,40)),1,55),55)
 Q HRA
VIEW(%RNAME) ;
 D M1^%L1RV
 Q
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
MODEM ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%L1TRG,MDPHONE,LKH1,L1TRPRGL,UCI,INTR) D ^%L1C
 I $D(%L1TRG) D
 .K ^UTILITY($J)
 .N GLB,GLB1
 .S N1="" F  S GLB="^UTILITY($J,""",N1=$O(^L1TRPRG(N1)) Q:N1=""  D  I $E(GLB,$L(GLB))'=")" S GLB=GLB_""")",@GLB=""
 ..S GLB=GLB_N1,GLB1=GLB
 ..S N2="",N2O=N2 F  S N2=$O(^L1TRPRG(N1,N2)) Q:N2=""  D
 ...S GLB=GLB1
 ...S N3="" F  S N3=$O(^L1TRPRG(N1,N2,N3)) Q:N3=""  I N3=1 D  Q
 ....S GLB=GLB_"("""""_^L1TRPRG(N1,N2,N3,2)_""""")"")" S @GLB=""
 S USERPORT=$$^%L1PORT Q:USERPORT=""
 S USERGLOB="",INTR=0
 S USERMOD=1,MDTRANS=""
 I $D(%L1TRG) S PROG="%L2GTR1"
 E  S PROG="%L1RCPRG"
 S MDMOD=1
 S PORTN=USERPORT
 S MDTON="T"
 S US="O PORTN U PORTN:(NOECHO:NOWRAP:PASTHRU:TERM=$C(13,10))"
 S %L1RBCL=%CV("CF")
 W %LIGHT1 D TV^%L1RBUA(20,5,24,76) X %XCL
 D ^%L2MD(PORTN,MDMOD,$G(MDPHONE),MDTON,US,$$XON^%L1PORT,LKH1)
 I $G(%L1MDOK)["INTR" S INTR=1
 S OK=$G(%L1MDOK)
 I $G(OK)'=1 G ENDM
 S PORTN=USERPORT
 O PORTN::2 E  U 0 S %SAY=" qetz hxet " X %XMSGV(1) G ENDM
 X US F I=1:1:%DELAY R *A:0 E  Q
 W $C(13) H 1 W UCI_":"_PROG_":90",$C(13) H 1
 F I=1:1:3 R A:1 I A["UCI" W $C(13) H 3 W UCI_":"_PROG_":90",$C(13) H 1
 I '$D(%L1TRG) D
 .K ^UTILITY($J)
 .S ^UTILITY($J,"L1TRPRG")=""
 K ^GTR000($P)
 D ^%L3GTR I '$D(^%L1GTER) D
 .S $P(^TEMPL($P,L1TRPRGL),"\",4)="OK"
 .S %YY=17,%XX=33 X %POSIC W "OK"
 I $D(^%L1GTER) D
 .S $P(^TEMPL($P,L1TRPRGL),"\",4)="NOK"
 .I $G(^%L1GTER)["INTR" S INTR=1
 D ^%L1HANG K ^UTILITY($J)
 C:PORTN>3&(PORTN'=$P) PORTN
ENDM Q
 ;
ERR L  S %NOASKEXIT="" G ER^%L1X
 ;
PROT ;
 S MAC="^L1TRPROT"
 S %L1("BE")=5,%L1("T1")=" mixeciy lewehext "
 S %L1("TXT1")="$$^%L1DC($E(%NXN,1,5),1)_""  ""_$$T^%L1TIME($E(%NXN,6,10))"
 S %L1("DO")="D PROTV^%L1TRP"
 S %L1("US")="I '$D(%L1TRG)&(%NXS'=""G"")!($D(%L1TRG)&(%NXS=""G""))"
 S %L1("REV")=""
 x %chista
 D ^%L1NU
 Q
PROTV ;
 S UCI=$P($$^%L1ZU(0),",")
 K ^TEMPR($P),^TEMPL($P)
 I '$D(%L1TRG) S MAC1="^L1TRPROT(INDEX,""R"")",MAC2="^TEMPR($P)" D ^%S1GC1
 I $D(%L1TRG) K ^L1TRPRG S MAC1="^L1TRPROT(INDEX,""G"")",MAC2="^L1TRPRG" D ^%S1GC1
 S MAC1="^L1TRPROT(INDEX,""L"")",MAC2="^TEMPL($P)" D ^%S1GC1
 S TRH=$$^%L1DC($E(INDEX,1,5),1)
 I '$D(%L1TRG) S %SCRN="L1TRP",%SC("VIEW")=1 D A^%L1SC
 S %SCRN="L1TRPL",%SC("VIEW")=1 D ^%L1SC K %SC
 S %GET="<ESC> - z`vl , 2 - xeciy jiyndl ,1 - ycgn lkd xcyl " D N^%L1GET Q:%S=""!(%TO="END")
 I %S=2 D  G Z1
 .K %SC
 .I '$D(%L1TRG) S %SCRN="L1TRP" D ^%L1SC
 .S %SCRN="L1TRPL" D ^%L1SC
 I %S=1 D  G Z1
 .K ^TEMP0($P)
 .F I=1:1 Q:'$D(^TEMPL($P,I))  S $P(^(I),"\",4)=""
 .K %SC
 .I '$D(%L1TRG) S %SCRN="L1TRP" D ^%L1SC
 .S %SCRN="L1TRPL" D ^%L1SC
 Q
