P1EZR ;KARTIS TOSAFOT RAV-BRERA  [ 01.09.02 11:17 AM ] [ 25.01.01  8:01 AM ] [ 12.01.01 10:54 AM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,P1EZR)
 D CREZRI
BEG G:$D(PARDEL) END K (P1EZR) D ^%L1C,^P1IN
BEG0 S %SCRN="P1EZR",(%SCVA,%SCVG)=1 D A^%L1SC K %SCVA,%SCVG
 I $D(P1EZR("TVX")) S %L1SC(%SCRN,"MUZAR")=P1EZR("TVX")
BEG1 S FRST=0,%FNAME="MUZAR" D GETF^%L1SC G:%BS END
 I '$D(PARDEL),$D(^P1EZT(MUZAR)) S %GET=" <F9> - xey`l . zetqez zeveaw mr hixtk xcbed xak dfd xven " D N^%L1GET S:%TO="F9" %S=99 I %S'=99 Q:$D(P1EZR("TVX"))  G BEG1
 I '$D(PARDEL),$D(^P1EZA(MUZAR)) S %GET=" <F9> - xey`l . ziwqr dgex`kk xcbed xak dfd xven " D N^%L1GET S:%TO="F9" %S=99 I %S'=99 Q:$D(P1EZR("TVX"))  G BEG1
 I '$D(PARDEL),$D(^P1EZI(MUZAR)) S %GET=" <F9> - xey`l . zelibx zetqez mr hixtk xcbed xak dfd xven " D N^%L1GET S:%TO="F9" %S=99 I %S'=99 Q:$D(P1EZR("TVX"))  G BEG1
 I $D(^P1EZR(MUZAR)) D  G @LAB
 .D REST
 .D V^%L1SC,VG^%L1SC
ZB .S %GETIN=$S($G(PARDEL):0,1:1) S %GET=" 0 - lhal, 2 - qitcdl ,1 - okcrl#1" D N^%L1GET
 .I $G(%TO)="PGUP"!($G(%TO)="PGDW") S %SC("VIEW")=%TO S %L1SCBEG=1 D VG^%L1SC K %L1SCBEG G ZB
 .I %S=""!($G(%TO)="END") S LAB=$S($D(PARDEL)!$D(P1EZR("TVX")):"END",1:"BEG1") Q
 .I %S=0 D DS K ^TEMP($P,"EZR") S LAB=$S($D(PARDEL)!$D(P1EZR("TVX")):"END",1:"BEG") Q
 .I %S=1 S LAB="BEG2" Q
 .I %S=2 D ^%L1SCPC S LAB=$S($D(P1EZR("TVX")):"END",1:"BEG") Q
 D V^%L1SC,VG^%L1SC
 S %GET=" 99 - xg` qihxkn wizrdl " D N^%L1GET S:%TO="F9" %S=99 I %S=99 D
 .N MUZARNEW S MUZARNEW=MUZAR N MUZAR
ZP .S %GET=":(F7 - dbvd) dwzrdl hixt cew#5" D N^%L1GET Q:(%TO="END")
 .I %TO="F7" D HZG G:FLAG'="" ZP G BDK
 .Q:%S=""  S MUZAR=%S
BDK .I '$D(^PAR(MUZAR)) S %SAY=" ! dfk hixt oi` " X %XMSGV(1) G ZP
 .I '$D(^P1EZR(MUZAR)) S %SAY=" dfk xven qihxk oi` " X %XMSGV(1) G ZP
 .D REST
BEG2 S %FNAME="MUST",FRST=1 D GETF^%L1SC Q:$D(P1EZR("TVX"))&%BS  G:%BS BEG
 S %L1SCBEG=1,%SC("MOVE")=1 D GETFG^%L1SC
 D IS2^%L1GET I 'YES K ^TEMP($P) Q:$D(P1EZR("TVX"))  G BEG
 D SAVE Q:$D(P1EZR("TVX"))  G BEG1
 ;
REST ;
 I %OLDTO="F9" D HZG S %OLDTO="" Q
 N N,I,EM,NOK Q:$G(MUZAR)=""
 S N="",NOK=0 F  S N=$O(^P1EZR(MUZAR,N)) Q:N=""  I ^(N)'?1N.N S NOK=1
 S I=0 K ^TEMP($P,"EZR")
 S N="" F  S N=$O(^P1EZR(MUZAR,N)) Q:N=""  D
 .S I=$S('NOK:^(N),1:I+1)
 .S ^TEMP($P,"EZR",I)=N_"\"_$$SHEM^P1P(N) ;***
 S MUST=$S($G(^P1EZR(MUZAR)):"k",1:"l")
 Q
BDIKA ;
 N PRTSF
 I %OLDTO="F9" N PAR S PAR=PARIT D ^%L1CALL("P1PARI",%SCRN,"PAR") S %SC("ST")=1 Q
 I %OLDTO="F6"!(%OLDTO="F7") S PRTSF=1 D VIEW^P1EZM("^TEMP($P,""EZR"")") Q
 Q:PARIT=""
 N I F I=1:1 Q:'$D(^TEMP($P,"EZR",I))  I PARIT=$P(^(I),"\"),I'=SH S %SAY=" qihxka zniiw xak ztqez " X %XMSGV(1) S %SC("ER")=1 Q
 I PARIT=MUZAR S %SAY=" hixt = xven " X %XMSGV(1) S %SC("ST")=1 Q
 I $D(^P1EZA(PARIT)) S %SAY=" ! ziwqr dgex`k xcbed xak "_PARIT_" hixt " X %XMSGV(1) S %SC("ST")="ER" Q
 I $D(^P1EZT(PARIT)) S %SAY=" ! zetqez zeveaw mr hixtk xcbed xak "_PARIT_" hixt " X %XMSGV(1) S %SC("ST")="ER" Q
 I $D(^P1EZI(PARIT)) S %SAY=" ! zetqez mr hixtk xcbed xak "_PARIT_" hixt " X %XMSGV(1) S %SC("ST")="ER" Q
 I $D(^P1EZR(PARIT)) S %SAY=" ! dxixa-ax zetqez mr hixtk xcbed xak "_PARIT_" hixt " X %XMSGV(1) S %SC("ST")="ER" Q
 Q
SAVE ;
 N MH,PARIT,I
 D DS S ^P1EZR(MUZAR)=(MUST="k")
 F I=1:1 Q:'$D(^TEMP($P,"EZR",I))  D
 .S PARIT=$P(^(I),"\") Q:PARIT=""
 .S MH=$P(^(I),"\",3)
 .S ^P1EZR(MUZAR,PARIT)=I,^P1EZRI(PARIT,MUZAR)=I
 Q
DS N N S N="" F  S N=$O(^P1EZR(MUZAR,N)) Q:N=""  K ^P1EZRI(N,MUZAR)
 K ^P1EZR(MUZAR)
 Q
HZG S FLAG="" S MAC="^P1EZR" K %L1 S %L1("EU")=1,%L1("BE")=6
 S %L1("TXT1")="$$SHEM^P1P(%NXN)<>20\/%NXN<>8"
 D ^%L1NU I FLAG'="" S %SC("ST")=1 Q
 S MUZAR=INDEX,MUZAR1=$$SHEM^P1P(MUZAR)
 Q
CREZRI ;
 I $D(^P1EZRI)<10 D
 .N N,N1 S N=""  F  S N=$O(^P1EZR(N)) Q:N=""  D
 ..S N1="" F  S N1=$O(^P1EZR(N,N1)) Q:N1=""  S ^P1EZRI(N1,N)=""
 Q
END K ^TEMP($P,"EZR")
 Q
