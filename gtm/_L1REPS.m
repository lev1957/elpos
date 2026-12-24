%L1REPS ; [ 23.08.00  1:50 PM ] [
  N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY)
ZD  K  D ^%L1C X %chista
  S %SAY=" xeciyl mipken zeg""ec zniyx " X %XMSGV
  K ^VRM($J)
  S MRKTO="" F  S MRKTO=$O(^SPOOLSND(MRKTO)) Q:MRKTO=""  D
  .S MRKFROM="" F  S MRKFROM=$O(^SPOOLSND(MRKTO,MRKFROM)) Q:MRKFROM=""  D
  ..S MAC2="^VRM($J,MRKTO)",MAC1="^SPOOLSND(MRKTO,MRKFROM)" D ^%S1GC1
  ;
  S MAC="^VRM($J)"
  S %L1("BE",2)=6,%L1("BE",3)=8,%L1("EU")=3
  S %L1("T1",2)="                  fkxn my                  | fkxn 'qn "  S %L1("T1",1)="                  fkxn my                  | fkxn 'qn "
  S %L1("T1",3)="          dxrd          |        g""ec xe`z       |  jix`z  "
  S %L1("TXT1",2)="$$NAME^%L1MRK(%NXN)<>\/%NXN"
  S %L1("TXT1",3)="$P(%NXS,""\"",5)\/$P(%NXS,""\"",3)\/$$^%L1DC($P(%NXS,""\""),1)"
  S %L1("T2")="D T2^%L1REPS"
  D ^%L1NU
  K ^VRM($J) Q
Z(GLB) ;
Z1 X %chista
  S MRK=$$^%L1IND(%L1("MAC"),2) Q:MRK=""  Q:$G(INDEX)=""
  I '$D(@GLB@(MRK,INDEX)) S %SAY=" ! lhea " X %XMSGV(1) Q
  S %SAY=" "_$P(@GLB@(MRK,INDEX),"\",3)_" " X %XMSGV
  W !! F I=1:1 Q:'$D(@GLB@(MRK,INDEX,"KOT",I))  W ^(I),!
  W $TR($J("",78)," ","."),!
  W $TR($J("",78)," ","."),!
  W $TR($J("",78)," ","."),!
Z11 S %GETIN=1,%GET=" 0 - lhal , 3 - zqtcnl , 2- hwqicl , 1 - jqnl g""ec bivdl " D N^%L1GET Q:%S=""!(%TO="END")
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
  I %S=3!(%S=2) D  G Z1
  .S OTB=%S
  .N MDPSO,%L1OUT,A,%N,I,PRT
  .S MDPSO=$P(@GLB@(MRK,INDEX),"\",4) I 'MDPSO S MDPSO=5
  .D DEFMDP^%L1OUT(MDPSO)
  .K MDPO S MAC1="%L1OUT(""MDP"")",MAC2="MDPO" D ^%S1GC1
  .K %L1OUT
  .I OTB=3 D ^%L1LPT Q:$G(%EROP)
  .I OTB=2 D KONAN Q:DEV=""  D  Q:FL=""
   ..S FL=""
ZK ..S %GET=": uaewd my++20,60,HH,,R#++30,E,I" D ^%L1GET S:%TO="END" %S="" S FL=%S Q:FL=""
  ..S FILE=DEV_":\"_$TR(FL," ","")
  ..I $$^%L1ZOS(10,FILE)>0 S %GET="<F9> - xey`l . miiw xak dfd uaew" D N^%L1GET S:%TO="F9" %S=99 I %S'=99 S FL="" Q
  ..S %GET="2 - HP ,1 - OKI e` CITIZEN/90-240 ly hnxeta uaew xenyl "
  ..D N^%L1GET I %S=""!(%TO="END") G ZK
  ..S %MDPSUG=$S(%S=1:5,1:7) D DEFMDP^%L1OUT(%MDPSUG)
  ..O 54:(FILE:"W"):2 E  S %SAY=" ! qetz 54 hxet " X %XMSGV(1) Q
  ..U 54
  .K ^TMPS111($J)
  .S N="",I=0 F  S N=$O(@GLB@(MRK,INDEX,"PC",N)) Q:N=""  D
  ..S A=$G(^(N))
  ..I %MDPSUG'=MDPSO S %N="" F  S %N=$O(MDPO(%N)) Q:%N=""  I %N'="GWPC",A[MDPO(%N) D
  ...I $D(%L1OUT("MDP",%N)) S A=$$RPL^%L1FRM(A,MDPO(%N),%L1OUT("MDP",%N))
  ..W A,!
  .I OTB=3 D CLOSE^%L1LPT
  .I OTB=2 W # C 54
  .K ^TMPS111($J)
  ;
  Q
DO ;
 I $$^%L1IND(%L1("MAC"),2) D Z^%L1REPS("^VRM($J)") Q
 S %L1OLD("DO")="Q"
 Q
T2 ;
 I '$G(INDEX) S %SAY=" : mi`ad mifkxnl xeciyl mipken zeg""ec ++2,60,HH,I" X %XMSG Q
 N A S A=" : "_$$NAME^%L1MRK(INDEX)_" "_INDEX_" fkxnl xeciyl mipken ze""ec zniyx"
 I $G(INDEX) S %SAY=A_" ++2,"_(80-(80-$L(A)\2))_",HH,I" X %XMSG
 S %L1("DO")="D DO^%L1REPS"
 Q
KONAN ;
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
