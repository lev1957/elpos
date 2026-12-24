%L1REP ;-- ARHEON DOHOT                 [ 22.05.03 16:21 ] [ 25.07.01  5:56 PM ] [ 30.04.01  6:58 AM ]
  N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY)
ZD  K  D ^%L1C X %chista
  S %SAY=" zeg""ec oeikx` " X %XMSGV
  S %YY=3 D ^%L1RNG Q:'$D(%L1D1)
  S MAC="^SPOOL"
  S %L1("BE",1)=6,%L1("BE",2)=8,%L1("EU")=2
  S %L1("US",1)=1
  S %L1("US",2)="$P(%NXS,""\"")'<%L1D1&($P(%NXS,""\"")'>%L1D2)"
  S %L1("T1",1)="                  fkxn my                  | fkxn 'qn "
  S %L1("T1",2)="             dxrd            |             g""ec xe`z          |  jix`z  "
  S %L1("TXT1",1)="$$NAME^%L1MRK(%NXN)<>\/%NXN"
  S %L1("TXT1",2)="$P(%NXS,""\"",5)<>,H\/$P(%NXS,""\"",3)<>,H\/$$^%L1DC($P(%NXS,""\""),1)"
  S %L1("T2")="D T2^%L1REP"
  D ^%L1NU G ZD
  Q
Z(GLB) ;
 S %GETIN=1
Z1 X %chista D ^%L1TS
  S MRK=$$^%L1IND(%L1("MAC"),1) Q:MRK=""  Q:$G(INDEX)=""
  I '$D(@GLB@(MRK,INDEX)) S %SAY=" ! lhea " X %XMSGV(1) Q
  S %SAY=" "_$P(@GLB@(MRK,INDEX),"\",3)_" " X %XMSGV
  W !! F I=1:1 Q:'$D(@GLB@(MRK,INDEX,"KOT",I))  D
  .I $G(%XMSG(0))<0 W $TR(^(I),TS0,TSS),! Q
  .W ^(I),!
  W $TR($J("",78)," ","."),!
  W $TR($J("",78)," ","."),!
  W $TR($J("",78)," ","."),!
Z11 ;;S %GETIN=1,%GET=" 0 - lhal , 4 - xeciyl oikdl, 3 - zqtcnl , 2- hwqicl , 1 - jqnl g""ec bivdl " D N^%L1GET Q:%S=""!(%TO="END")
 S %GET="0- lhal, 5 - xeciyl oikdl, 4 - uaew, 3 - zqtcn, 2 - hwqic, 1 - jqn " D N^%L1GET Q:%S=""!(%TO="END")
 S %GETIN=""
  ;
  I %S=0 D IS1^%L1GET G:'YES Z11 D  Q
  .K @GLB@(MRK,INDEX)
  I %S=1 D  G Z1
  .N MDPS,MXLEN,%L1OUT,A,%N,I,PRT
  .S MDPS=$P(@GLB@(MRK,INDEX),"\",4) I 'MDPS S MDPS=5
  .D DEFMDP^%L1OUT(MDPS)
  .K ^TMPS111($J) S MXLEN=0
  .S N="",I=0 F  S N=$O(@GLB@(MRK,INDEX,"PC",N)) Q:N=""  D
  ..S A=$G(^(N))
  ..S I=I+1
  ..S ^TMPS111($J,I)=$$CL^%L1LPT(A)
  ..I $L(^TMPS111($J,I))>MXLEN S MXLEN=$L(^(I))
  .X %chista
  .I MXLEN>80 D
  ..I %TYPCRT["VT5" S %S2V("SMALL")="" Q
  ..S %S2V("HBR")=""
  .D ^%S2VIEW K ^TMPS111($J)
  ;
Z23  I %S=3!(%S=2) D  G Z1
  .S OTB=%S
  .N MDPSO,%L1OUT,A,%N,I,PRT
  .S MDPSO=$P(@GLB@(MRK,INDEX),"\",4) I 'MDPSO S MDPSO=5
  .D DEFMDP^%L1OUT(MDPSO)
  .K MDPO S MAC1="%L1OUT(""MDP"")",MAC2="MDPO" D ^%S1GC1
  .K %L1OUT
  .I OTB=3 D ^%L1LPT Q:$G(%EROP)
  .I OTB=2 D KONAN Q:DEV=""&'$D(FILEDOS)  D  Q:FL=""
   ..S FL=""
ZK ..S %GET=": uaewd my++20,60,HH,,R#++30,E,I" D ^%L1GET S:%TO="END" %S="" S FL=%S Q:FL=""
  ..S FILE=$S('$D(FILEDOS):DEV_":\",1:"")_$TR(FL," ","")
  ..I $$^%L1ZOS(10,FILE)>0 S %GET="<F9> - xey`l . miiw xak dfd uaew" D N^%L1GET S:%TO="F9" %S=99 I %S'=99 S FL="" Q
  ..S %GET="2 - HP ,1 - OKI e` CITIZEN/90-240 ly hnxeta uaew xenyl "
  ..D N^%L1GET I %S=""!(%TO="END") G ZK
  ..S %MDPSUG=$S(%S=1:5,1:7) D DEFMDP^%L1OUT(%MDPSUG)
  ..C FILE:DELETE O FILE:(WRITE:NEWVERSION):2 E  S FL="",%SAY=" ! qetz 54 hxet " X %XMSGV(1) Q
  ..U FILE
  .K ^TMPS111($J)
  .S N="",I=0 F  S N=$O(@GLB@(MRK,INDEX,"PC",N)) Q:N=""  D
  ..S A=$G(^(N))
  ..I %MDPSUG'=MDPSO S %N="" F  S %N=$O(MDPO(%N)) Q:%N=""  I %N'="GWPC",A[MDPO(%N) D
  ...I $D(%L1OUT("MDP",%N)) S A=$$RPL^%L1FRM(A,MDPO(%N),%L1OUT("MDP",%N))
  ..W A,!
  .I OTB=3 D CLOSE^%L1LPT
  .I OTB=2 W # C FILE ZSY "unix2dos "_FILE
  .K ^TMPS111($J)
  ;
  I %S=4 D  G:$D(FILEDOS) Z23 G Z1
  .N M,MAC,%L2MN,%I K FILEDOS
  .S M(1)=" d ` i v i"
  .S M(2)="DOS uaew"
  .S M(3)="WINDOWS uaew"
  .S M(4)="POWER TERM"
  .S %L2MN("NOCLB")=""
  .S MAC="M" D ^%L2MENU Q:%I=1
  .I %I=2 S FILEDOS="",%S=2 Q
  .K ^TMPS111($J) S MXLEN=0
  .S N="",I=0 F  S N=$O(@GLB@(MRK,INDEX,"PC",N)) Q:N=""  D
  ..S A=$G(^(N))
  ..S A=$$CL^%L1LPT(A)
  ..S A=$$CLST^%L1FRM(A)
  ..S I=I+1 S A=$J(A,79)
  ..S ^TMPS111($J,I)=$S(%I=3:$$INVHBW^%L1FRM(A),1:A)
ZK4 .S %GET=": uaewd my++20,60,HH,,R#++30,E,I" D ^%L1GET S:%TO="END" %S="" S FL=%S Q:FL=""
  .S FILE=$TR(FL," ","")
  .I $$^%L1ZOS(10,FILE)>0 S %GET="<F9> - xy`l . miiw xak dfd uaew" D N^%L1GET S:%TO="F9" %S=99 I %S'=99 S FL="" Q
  .C FILE O FILE:(WRITE:NEWVERSION):2 E  S %SAY=" ! yeniya"_FILE_" uaew " X %XMSGV(1) Q
  .U FILE F I=1:1 Q:'$D(^TMPS111($J,I))  D
  ..I %XMSG(0)<0 W $TR(^(I),TS0,TSS),! Q
  ..I %XMSG(0)'>1 W $TR(^(I),TS1,TSS),! Q
  .C FILE
  ;
  I %S=5 D  G Z1
ZM .S %GET=": fkxnl xeciyl jnqn oikdl ++13,60,HH,,R#++4,E,I++++++^MRKZ\\\\VP" D ^%L1GET Q:%S=""!(%TO="END")
  .S MRKN=%S I MRKN=MRK S %SAY=" ! jnvrl xcyl mrh oi` " X %XMSGV(1) G ZM
  .S MAC1=GLB_"(MRK,INDEX)",MAC2="^SPOOLSND(MRKN,MRK,INDEX)"
  .D ^%S1GC1
  .S %GET=" <ENTER> . dnlyed dlert " D N^%L1GET
  Q
DO ;
 I $$^%L1IND(%L1("MAC"),1) D Z^%L1REP("^SPOOL") Q
 S %L1OLD("DO")="Q"
 Q
T2 ;
 N A S A=" "_$$NAME^%L1MRK(INDEX)_" "_INDEX_" "
 I $G(INDEX) S %SAY=A_" ++2,"_(80-(80-$L(A)\2))_",HH,I" X %XMSG
 S %L1("DO")="D DO^%L1REP"
 Q
KONAN ;
  S DEV="" Q:$D(FILEDOS)
  X %chista
  S ERR=0
  S %GET=": opekd my++3,60,HH,,R#A++1,E,I++AB++ <ESC> - z`vl , <F7> - hwqic okez bivdl , B e` A laewn opew my " D ^%L1GET S DEV=%S
  I $G(%TO)="F7" S %X=DEV_":",%L1OS=345 D O13M^%L1OS G KONAN
  S:$G(%TO)="END" DEV="" Q:DEV=""
K1 S ERR=0 U 0 W ! S DER=$$^%L1ZOS(9,DEV) I DER<0 D MSGER G KONAN
  Q
MSGER ;
  D  X %XMSGN(1)
  .I ",15,20,257,"[(","_DER_",") S %SAY=" oekp `l opek my " Q
  .I ",19,256,"[(","_DER_",") S %SAY=" ! hwqicdn dpbd zwacn cixedl jixv " Q
  .S %SAY=" oken `l opek " X %XMSGN(1)
  Q
