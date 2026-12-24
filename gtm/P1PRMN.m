P1PRMN ;         [ 28.10.09 16:14 ] [ 13.08.08 09:37 ] [ 26.12.07 16:17 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC)
B D ^%L1C S ^P1HZMS(%L3MYDVN)=""
 D ^P1IN K MM S J=0 F I=1:1 S T=$T(MENU+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" zexy zeipkez "
 S MAC="MM" D ^%L2MENU
 I %I=1 S ^P1HZMS(%L3MYDVN)="" Q
 S P1PRMi=%I
 K ^P1HZMS(%L3MYDVN)
 D @MM1(%I) K (P1PRMi) S:$D(P1PRMi) %L2MN("IND")=P1PRMi G B
1 ;
 D ^P1PRMS
 M ^P1PRM0=^P1PRM
 M ^PL0=^PL
 M ^PLUK0=^PLUK
 M ^DEV0=^DEV
 ;M ^SYS0=^SYS
 Q
2 ; dqtcdl xez lehia
 N PORT
 S %GETIN="",%GET="(ENTER - mlek) hxet 'qn" D N^%L1GET S PORT=%S
 D IS1^%L1GET Q:'YES
 I PORT="" K ^[$$^%L1GLD]pc Q
 K ^[$$^%L1GLD]pc(PORT)
 Q
6 X %chista I '$D(^P1NORING) S %SAY=" * - zepnfdd lkl sevtv ieaik "
 E  S %SAY=" * - sevtv xefgy "
 X %XMSGN
 S %GET=":dpnfd 'qn++3,70,HH#++7,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
 I %S="*",$D(^P1NORING) K ^P1NORING S %SAY=" sevtiv yi " X %XMSGV(1) Q
 I %S="*",'$D(^P1NORING) S ^P1NORING="" S %SAY=" sevtv oi` " X %XMSGV(1) Q
 S HZM=%S
 S N="" F  S N=$O(^P1HM(N)) Q:N=""  I $D(^(N,HZM)) K ^(HZM) D ^%S2GLSV("^P1HM("_N_","_HZM_")",$$^P1FGIB,"K")
 I N="" S %SAY=" ! dpekp `l dpnfd " X %XMSGV(1) G 6
 S %SAY=" ! daekn " X %XMSGN(1)
 G 6
7 D ^P1KTOV
 Q
8 D ^P1JRN
 Q
9 D ^P1GS
 Q
10 U $P:(ECHO:WRAP) D ^%GR
 U $P:(NOECHO:NOWRAP)
 Q
14 ;
 S J=0 K MM F I=1:1 S T=$T(MENU1+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3)
 S MM(0)=" mirvan "
 S MAC="MM" D ^%L2MENU I %I=1 Q
 S %SCRN=$S(%I=2:"P1MVC",%I=3:"P1MVC2",%I=4:"P1MVCH")
 S MVC=%I-1
 D
 .N DAT1,DAT2,I
 .S DAT1=$P($G(^P1MVC(MVC)),"\"),DAT2=$P($G(^P1MVC(MVC)),"\",2)
 .K ^TEMP($P) I '$D(^P1MVC(MVC)) Q
 .F I=1:1 Q:'$D(^P1MVC(MVC,I))  S ^TEMP($P,I)=^P1MVC(MVC,I)
 .S %SC("VIEW")=1
 .D A^%L1SC K %SC("VIEW")
140 S %GET=" dxey xtqn " D N^%L1GET Q:'%S!($G(%TO)="END")
 S SHURA=%S
 I '$D(^P1MVC(MVC,SHURA)) W *7 G 140
 D IS^%L1GET Q:'YES
 S N="" F  S N=$O(^P1MVCL(MVC,N)) Q:N=""  K ^P1MVCL(MVC,N,SHURA),^P1MVCL(MVC,N,99999),^P1MVCL1(MVC,N,SHURA)
 S %GET="<ENTER> . dnlyed dlert " D N^%L1GET
 Q
15 D ^P1KTOV1 Q
17 D:$$^P1SSM(4) ^P1TST Q
18 S ^P1NOSG(P1DZ)=1 S %GET="<DONE>" D N^%L1GET Q
19 ; zkxrn avn ;
 D SPACE
 U 0 R !!?40,"<ENTER>",Y
 ;;W %ENG D ^%SS W %HBR
 ;;U 0 R !!?40,"<ENTER>",Y
 Q
20 D VV^%L1TIP Q
25 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 X %chista S %SAY=" xg` aygn mr zxeywz " X %XMSGV
 S MAC="^MSPMOD"
 S %L1("EU")=1,%L1("BE")=6
 D ^%L1NU Q:FLAG'=""
 S %SAY=" SORRY , PROGRAMM IN DEVELOPMENT ..." X %XMSGV(1) Q
 D ^PLCON(INDEX)
 Q
28 D ^P1TIPMZ Q
 Q
29 ;
 D IS^%L1GET Q:'YES
 X %chista D ^%L3VLD
 Q:$D(QUIT)  Q:$$^%L1ZOS(10,"VALOK")<0
291 D ^%L1DOS("MSMGIB.BAT",$G(^PATHDOS))
 D ^%L1C
 S %GET=" DONE " D N^%L1GET
 Q
30 ;
 Q
 ;
31 S SUGSHD="M" D ^P1TR
 Q
32 D ^P1TR2M Q
33 D ^P1REPTR Q
34 D ^P1RCVD Q
35 D ^P1HVMLY Q
36 D ^P1TIPM Q
37 D REP^P1TIPM Q
38 D ^P1MDLDSK Q
39 I '$$^P1SSM(2) Q
 D ^%L1SDAT
 Q
40 I '$D(P3LOADPC) S %SAY=" ... oznd `p` " X %XMSGN
 S ^STLOOP("PC")=1 H 3 K ^flag D ^P1JOB
 Q
41 D 7^%L1TSTCH
 Q
42 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 D SRV
421 X %chista
 S %SAY=" seqn mr zxeywz xefgy "
 I $D(%ENGFL) S %SAY=" RESTORING CONNECTION TO TERMINAL "
 S MAC="^dev"
 S %L1("EU")=1,%L1("BE")=4
 S %L1("US")="%NXS[""/dev/pts""!($G(^%TYPCRT(%NXN))[""PC"")!($G(^%TYPCRT(%NXN))[""VT"")"
 S %L1("T1")=" : seqn 'qn xegal `p "
 I $D(%ENGFL) S %L1("T1")=" CHOOSE TERMINAL NUMBER : "
 S %L1("TXT1")="$$FUNC^%UCASE($G(@$$^W4DEV@(%NXN,""H"")))<>20\/%NXN<>10"
 D ^%L1NU Q:FLAG'=""
 S %GET=" <F9> ugl xey`l . "_INDEX_" seqn xgap "
 I $D(%ENGFL) S %GET=" TERMINAL NUMBER IS "_INDEX_" . TO CONFIRM PRESS <F9> "
 D N^%L1GET I %S'=99,%TO'="F9" G 421
 I INDEX<50 D
 .N N1 S N1=""
 .F  S N1=$O(^devi3(N1)) Q:N1=""  I ^devi3(N1)=INDEX S ^%TYPCRT(INDEX)="PC" Q
TV42 S FN="%l1"_$J
 ZSY "rm -f "_FN
 ZSY "ps -t "_@$$^W4DEV@(INDEX)_" > "_FN
 D GET^%L1OS(FN)
 C FN:DELETE
 F I=1:1 Q:'$D(^S111($J,I))  I ^(I)_" "[" bash " D
 .S PID=$TR($E(^(I),1,5)," ")
 .I PID ZSY "kill -9 "_PID
 S %GET="<ENTER> dnlyed dlert "
 I $D(%ENGFL) S %GET=" <DONE> "
 D N^%L1GET
 Q
43 D ^%L1TCHLD Q:'$G(%TCHOK)
 D 5^%L1TSTCH
 Q
44 I '$$^P1SSM(2) Q
 S %SAY=" ... zeipkez zwqtdl oznd `p` " X %XMSGN
441 O "msmreboot":(REWIND:NEWVERSION:WRITE) u "msmreboot" w $H c "msmreboot"
 D KMSF^P1STOP
 D ^%L1STOP H 2
 ZSY "killall gtcm_gnp_server"
 H
45 I $$^P1SSM(3) D ^P1DBREST
 Q
46 I '$$^P1SSM(2) Q
 U 0 W #
 D 461
 zsy "df"
 S %GET="<ENTER> ugl . dnlyed dlert " D N^%L1GET
 Q
461 ;
 ZSY "rm -f *.mjl_*"
 ZSY "rm -f GTM_JOBEXAM.*"
 ZSY "rm -f GTM_FATAL*"
 zsy "rm -f l1lj*"
 zsy "rm -f s1j*"
 zsy "rm -f l1sp*"
 zsy "rm -f l1ss*"
 Q
47 D ^P1START
 Q
48 D ^P1BDMDP
 Q
49 D ^P1BDMOD
 Q
50 I '$$^P1SSM(2) Q
 S %SAY=" ... zeipkez zwqtdl oznd `p` " X %XMSGN
 O "msmhalt":(REWIND:NEWVERSION:WRITE) u "msmhalt" w $H c "msmhalt"
 D KMSF^P1STOP
 D ^%L1STOP H 1
 ZSY "killall gtcm_gnp_server" H 1
 H
51 I '$$^P1SSM(2) Q
 S %SAY=" ... zeipkez zwqtdl oznd `p` " X %XMSGN
 O "msmusb":(REWIND:NEWVERSION:WRITE) u "msmusb"
 N ZGBLDIRO,PATH S ZGBLDIRO=$ZGBLDIR
 S PATH=$P(ZGBLDIRO,"/",1,$L(ZGBLDIRO,"/")-1)
 ;
 I $ZGBLDIR["/mumps.gld" D
 .W $$^%L1ENVAR("gtm_dist")_"/mumpsb.dat",!
 ;
 I $ZGBLDIR["/esiobjects.gld" D
 .W PATH_"/userb.dat",!
 .W PATH_"/esib.dat",!
 .
 W $$^%L1ENVAR("gtm_dist")_"/mly/mlyb.dat",!
 ;
 c "msmusb"
 D KMSF^P1STOP
 D ^%L1STOP H 2
 H
52 D ^P1IN S ^P1NOMDP(P1DZ)=""
 Q
53 D ^P1IN K ^P1NOMDP(P1DZ)
 Q
54 ;
 I $D(^P1HL30)<9 D  Q
 .S %GET=" <ENTER> ugl .xcyl dn oi` " D N^%L1GET
 ;
 S %L2MODEM("GLOB")="^P1HL30"
 S %L2MODEM("FL")="P1HL3_"_$P($H,",")_$TR($J($P($H,",",2),5)," ",0)_"."_$$^%L1MRK
 S %L2MODEM("MRKTO")=1000
 S %L2MODEM("ADDR")=^MRKZ(%L2MODEM("MRKTO"),"ADDR")
 D ^%L2MODEM
 I '$D(%L2MODEM("ER")) D
 .M ^P1HL3A(IND,"ALL")=^P1HL30 K ^P1HL30
 Q
SRV ;
 D ^%S1JOBL
 I $D(^s1job($$^%L3MYDVN,"gtcm_gnp_server")) Q
SRV1 ;
 ZSY $$^%L1ENVAR("gtm_dist")_"/gtcm_gnp_server -log=GTCM.LOG -service=6789"
 Q
MENU ;
 ;1; d ` i v i ;
 ;1; zkxrn ly mixhnxt;1;
 ;1; zkxrn avn;19;
 ;0;"yibx" rbn jqn oewiz;43;
 ;0; zepnfd zwica g""ec;17;
 ;0; onefna mitih zclwd;28;
 ;0; mixvlnl mitih zclwd;36;
 ;0; mixvlnl mitih g"ec;37;MANTE REJ
 ;0; dqtcdl xez lehia;2;
 ;1; "dxebq `l dtew" drced ieaik;18;
 ;MISHL; dcxhd sevtiv ieaik;6;
 ;1; "PRINT ERROR ..." drced ieaik;52;
 ;1; "PRINT ERROR ..." drced xefgy;53;
 ;0; DOS ivawn zegewl ivaw znwd;7
 ;0; DOS ivawn cewin zlzyd;15
 ;MISHL; mei jez exywzdy zegewl ihxt;8
 ;0; mivaw zxiny;9;
 ;0; mivaw xefgiy;10;
 ;$ZV["4.4."; mivaw xeciq;30;
 ;0;ynzynl mitih zclwd;20;
 ;0;xg` aygn mr zxeywz;25;
 ;$$^%L1ZOS(10,$G(^PATHDOS)_"MSMGIB.BAT")>0;zkxrn ieaib;29;
 ;0;zegewl oecren uaew zhilw;38;
 ;0;mifkxnl zerced xeciy;31;
 ;0;mifkxndn fekix zeg"ecl mipezp zxard;34;
 ;0;xg` aygnn mixg` zegec zxard;33;
 ;0;i`lnl mitipqa mihixt zexikn zxard;35;
 ;0;mifkxnn zerced zlaw;32;
 ;1;dry / jix`z oewiz;39;2
 ;1;dqtcd zeipkez zpirh;40;2
 ;0;zxyd ly 'u`h jqn zexcbd oewiz;41;
 ;0;seqn mr zxeywz xefgy;42;
 ;1;aygn legzi`;44;
 ;1;aygn ieaik;50;
 ;1;zeqtcn zwica;48;
 ;0;mcen zwica;49;
 ;1;USB wqicl ieaib;51;
 ;1;ON LINE ieaibn mipezp xefgy;45;3
 ;1;wqica mewn iepit;46;
 ;1;ycgn zkxrn zlrtd;47;
 ;0;dlwz llba exar `ly zepnfd xeciy;54;
 Q  ;
MENU1 ;
 ;1; d ` i v i
 ;1;mihixt itl rvan;1;
 ;1;mekq itl rvan;2;
 ;1;dxiav itl rvan;3;
 Q  ;
SPACE ;
 D ^%FREECNT
 N %RGN,%FTOTBLK S %RGN=$V("GVFIRST")
 S %FTOTBLK=$V("FREEBLOCKS",%RGN)
 I $D(%FTOTBLK),%FTOTBLK<1500 U $P W *7,*7,*7 S %SAY="***** ! icin ohw iept oexkif *****" X %XMSGV(1)
 Q
PATHM S %MBS("O",1)=%S,IOLD=1,I=1 D DIR S:'IOLD %SC("ER")=1 Q
 Q
DIR ;
Q
 S %SSS=%MBS("O",I) S %MBS("NEW",I)=1 I %SSS="" W *7 S IOLD=IOLD-1 Q
 I $E(%SSS,$L(%SSS))'="\" S %SAY="'\' seqa" W *7 X %XMSGV S IOLD=IOLD-1 Q
 S:$E(%SSS,$L(%SSS)-1)'=":" %SSS=$E(%SSS,1,$L(%SSS)-1)
 I $$^%L1ZOS(10,%SSS)<0 D  I %S'=99!(%ER<0) S %S="",IOLD=IOLD-1 Q
 .S %ER=0 S %GET=" 99 - xviil . zniiw `l dvign " D N^%L1GET Q:%S'=99
 .;;S %ER=$$^%L1ZOS(6,%SSS) I %ER'<0 S %SAY=" CREATED ..." X %XMSGV(1)
 S %S=%MBS("O",I)
 Q
