P1PRMSI ;   [ 07/24/01  2:36 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC)
B D ^%L1C,^P1IN K MM S J=0 F I=1:1 S T=$T(MENU+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" zkxrn mixhnxt "
 S MAC="MM" D ^%L2MENU
 I %I=1 Q
 S P1PRMi=%I
 D @MM1(%I) K (P1PRMi) S:$D(P1PRMi) %L2MN("IND")=P1PRMi G B
 Q
MENU ;
 ;1; d ` i v i ;
 ;0; mixhnxtd lk zxcbd;1;
 ;1; ze`nqiq;26;
 ;1; iy`x hixtzl ze`nqiq zebxc zxcbd;27;
 ;1; miillk mixhnxt;2;
 ;1; minelyze dpnfdl mixhnxt zxcbd;3;
 ;1; `ayl mixhnxt zxcbd;20;
 ;1; dpezgz zxzek zxcbd;4;
 ;1; itqk g"ec z`vedl mixhnxt zxcbd;15;
 ;1; mitih aeyig g"ecl mixhnxt zxcbd;31;
 ;$G(^P1PRM("MOADL")); zegewl oecrenl mixhnxt;30;
 ;1; miqihxk `xewe mcen mixhnxt zexcbd;5;
 ;1; zepnfd zeqtcn zxcbd;6;
 ;$G(^PL("USER"))="MAFINS";zepnfd zeqtcn divxebitpew iepiy;28;
 ;1; zepeayg zeqtcn zxcbd;7;
 ;1; zegecl zqtcn zxcbd;8;
 ;1; zegkep oeryl mixnhxt;11;
 ;$G(^P1PRM("MAHSHIR")); mixyknl mixhnxt;32;
 ;1; zayaygl mixhnxt;9;
 ;1; wqr oeiv;10;
 Q  ;
1 ;
 D 2,3,15,5,6,7,8,11
 Q
2 ; miillk mihnxt
 D ^P1PRMC
 D IS2^%L1GET I 'YES G 2
 Q
3 ; dpnfd mixhnxt
 D ^P1PRMH
 Q
4 ; dpezgz zxzek zxcbd
  D ^P1KOTD
  Q
5 ; mcen mixhnxt
 D ^P1PRMMD
 Q
6 ; gahn zeqtcn ;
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
 S ^P1PRM("SWITCH",1,1)="3\CITIZEN 3541\14\libx\0\0"
 S ^P1PRM("SWITCH",1,2)="3\CITIZEN 3541\6\zewacn\0\0"
 S ^P1PRM("SWITCH",2,1)="3\CITIZEN 3541\71\libx\0\0"
 S ^P1PRM("SWITCH",2,2)="3\CITIZEN 3541\7\zewacn\0\0"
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
32 D ^P1MDP1 Q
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
