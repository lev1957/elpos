 ; [ 02.11.09 10:45 ] [ 28.10.09 14:57 ] [ 16.09.08 00:44 ] [
P1PRMS ;                     [ 13.08.08 09:51 ] [ 12.08.08 18:09 ] [ 24.04.08 14:48 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC)
B D ^%L1C,^P1IN K MM S J=0 F I=1:1 S T=$T(MENU+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" zkxrn ly mixhnxt "
 S MAC="MM" D ^%L2MENU
 I %I=1 Q
 S P1PRMi=%I
 D @MM1(%I) K (P1PRMi) S:$D(P1PRMi) %L2MN("IND")=P1PRMi G B
 Q
MENU ;
 ;1; d ` i v i ;
 ;0; mixhnxtd lk zxcbd;1;
 ;1; ze`nqiq;26;
 ;1; iy`xd hixtzl ze`nqiq ly zebxc;27;
 ;0; miillk mixhnxt;2;
 ;1; minelyze dpnfdl mixhnxt;3;
 ;0; `"ayl mixhnxt;20;
 ;1; oeayga dpezgz zxzekl dxrd;4;
 ;1; itqk g"ecl mixhnxt;15;
 ;1; mitih aeyig g"ecl mixhnxt;31;
 ;$G(^P1PRM("MOADL")); zegewl oecrenl mixhnxt;30;
 ;0; miqihxk `xewe mcenl mixhnxt;5;
 ;1; mipeal zeqtcn zxcbd;6;
 ;0;zepnfd zeqtcn divxebitpew iepiy;28;
 ;0;xg` aygnl dqtcd zxard;35;
 ;0;xg` aygnn dqtcd zxard;36;
 ;1; dcear zecnrl mixhnxt;7;
 ;0; 'u`h zecnrl mixhnxt;42;
 ;1; zillk zeg"ec zqtcn zxcbd;8;
 ;$P'["/tty1"; ef dcnrl zeg"ec zqtcn zxcbd;40;
 ;1; (xw'v) glynl zqtcn zxcbd;32;
 ;1; zegkep oeryl mixnhxt;11;
 ;1; zayaygl mixhnxt;9;
 ;0; 'qeaiq' ly dpgzl mixhnxt;37;
 ;0; 'qeaiq' zkxrnl mixhnxt;38;
 ;$G(^P1PRM("MP"));'qtihlen' zkxrnl mixhnxt;47;
 ;0; zenlvn zkxrnl mixhnxt;44;
 ;0; 'oxehqx'-l mixhnxt;45;
 ;0; 'wihtqpew'-l mixhnxt;46;
 ;1; wqr oeiv;10;
 Q  ;
1 ;
 D 0^P1PRMC,2,3,15,5,6,7,8,20,11
 Q
2 ; miillk mihnxt
 D ^P1PRMC
 ;D IS2^%L1GET I 'YES G 2
 Q
3 ; minelyze dpnfdl mixhnxt
 D ^P1PRMH
 Q
4 ; dpezgz zxzek zxcbd
  D ^P1KOTD
  Q
5 ; miqihxk `xewe mcenl mixhnxt
 D ^P1PRMMD
 Q
6 ; mipeal zeqtcn ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC) D ^%L1C
 K ^TEMP($P)
 S %SCRN="P1MDP",(%SCVA,%SCVG,%L1SCBEG)=1 D A^%L1SC K %SCVA,%SCVG S %FNAME="",FRST=1,%L1SCBEG=1
 F I=1:1 Q:'$D(^P1PRM("MDP",I))  S ^TEMP($P,I)=^P1PRM("MDP",I)
 D GETFG^%L1SC
 S %GETIN="k" D IS1^%L1GET K %GETIN I 'YES K ^TEMP($P) Q
 K ^P1PRM("MDP")
 F I=1:1 Q:'$D(^TEMP($P,I))  S ^P1PRM("MDP",I)=^TEMP($P,I)
 Q
7 D ^INSTPK Q
 ;
8 ; MADPESET DOCHOT
 D ^P1PRMDB("^PL")
 Q
 N PORT,SUG
81 S %GETIN=$G(^PL("LP"),3)
 S %GET=": (-1 ywd PC-l zxaegn `l zqtcn m`) zegec zqtcnl hxet xtqn " D N^%L1GET K %GETIN S PORT=%S Q:PORT=""!(%TO="END")
 S ^PL("LP")=PORT Q:PORT<3
 S %GETIN=$G(^PL("LP","SUG"),5)
 S %GET=": ( 3 - CIT. 3540-41, 4 - SENOR , 5 - CIT.90/240, 7 - HP) zqtcn beq ywd " D N^%L1GET K %GETIN I %TO="END"!(%S="") G 81
 S ^PL("LP","SUG")=%S
 Q
9 D ^INSHSV Q
10 ;wqr oeiv
 X %chista
 D ^INSES Q
11 D ^LEVINIT Q
15 D ^P1PRMD
 Q
20 D ^P1PRMSHV
 Q
26 I $$^P1SSM(3) D ^P1SISDEF
 Q
27 I $$^P1SSM(3) D ^P1MNSIS
 Q
28 ;-- SWITCH
 X %chista K ^TEMP($P)
 S ^P1PRM("SWITCH",1,1)="6\CITIZEN 1000\9\libx\0\0"
 S ^P1PRM("SWITCH",1,2)="6\CITIZEN 1000\64\zewacn\0\0"
 S ^P1PRM("SWITCH",2,1)="6\CITIZEN 1000\65\libx\0\0"
 S ^P1PRM("SWITCH",2,2)="6\CITIZEN 1000\66\zewacn\0\0"
 F I=1:1 Q:'$D(^P1PRM("MDP",I))  S ^TEMP($P,I)=^P1PRM("MDP",I)
 S %SCRN="P1MDP" D A^%L1SC
 S %GETIN=$G(^P1PRM("SWITCH")),%GET=" divxebitpew 'qn"  D N^%L1GET Q:%S=""!(%TO="END")
 S ^P1PRM("SWITCH")=%S
 K ^P1PRM("MDP")
 S MAC1="^P1PRM(""SWITCH"",^P1PRM(""SWITCH""))"
 S MAC2="^P1PRM(""MDP"")"
 D ^%S1GC1
 F I=1:1 Q:'$D(^P1PRM("MDP",I))  S ^TEMP($P,I)=^P1PRM("MDP",I)
 S %SCRN="P1MDP" D A^%L1SC
 S %SAY=" ... oznd `p` " X %XMSGN
 S ^STLOOP("PC")=1 H 2
 D TV^P1JOB
 S %GET="<DONE>" D N^%L1GET
 Q
30 D ^P1PRMML Q
31 D ^P1PRMTD Q
32 ;
 N PORT,SUG
321 S %GETIN=$G(^P1PRM("MDPMSL"),3)
 S %GET=": (wiqt onql diipy zqtcn yi m`) glynl zqtcnl hxet xtqn #5" D N^%L1GET K %GETIN S PORT=%S Q:PORT=""!(%TO="END")
 S ^P1PRM("MDPMSL")=PORT Q:PORT<3
 S %GETIN=$G(^P1PRM("MDPMSL","SUG"),6)
 S %GET=": ( 3 - CIT. 3540-41, 4 - SENOR , 5 - CIT.90/240, 7 - HP) zqtcn beq ywd #3" D N^%L1GET K %GETIN I %TO="END"!(%S="") G 81
 S ^P1PRM("MDPMSL","SUG")=%S
 Q
35 D ^P1MDPRMO Q
36 D ^P1MDPRMI Q
37 D ^E1SETUP Q
38 D ^P1PRMCIB Q
 Q
DIR ;
 S %SSS=%MBS("O",I) S %MBS("NEW",I)=1 I %SSS="" W *7 S IOLD=IOLD-1 Q
 I $E(%SSS,$L(%SSS))'="\" S %SAY="'\' seqa" W *7 X %XMSGV S IOLD=IOLD-1 Q
 S:$E(%SSS,$L(%SSS)-1)'=":" %SSS=$E(%SSS,1,$L(%SSS)-1)
 I $$^%L1ZOS(10,%SSS)<0 D  I %S'=99!(%ER<0) S %S="",IOLD=IOLD-1 Q
 .S %ER=0 S %GET=" 99 - xviil . zniiw `l dvign " D N^%L1GET Q:%S'=99
 .S %ER=$$^%L1ZOS(6,%SSS) I %ER'<0 S %SAY=" CREATED ..." X %XMSGV(1)
 S %S=%MBS("O",I)
 Q
40 ; MADPESET DOCHOT LE MASOF
 N PORT,SUG
41 D ^P1PRMDB("^DEV(%L3MYDVN)")
 Q
42 D ^P1PRMTCH
 Q
44 D ^P1PRMVD
 Q
45 D ^P1PRMRS Q
46 D ^P1PRMCN
 Q
47 D ^M1SETUP Q
