P1SETA(GLOB) ;    [ 20.08.07 19:35 ] [ 05.08.07 16:07 ] [ 13.02.07 15:43 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,NSET,GLOB,%L1SC) D ^%L1C
 D CRSETAI
BG S %SCRN=$E(GLOB,2,9),(%SCVA,%SCVG)=1 D A^%L1SC K %SCVA,%SCVG
M S NSET1="" S %FNAME="NSET",FRST=0 D GETF^%L1SC I %BS D  Q
 .K %Q S %Q("Z")="mihqd lk qitcdl",%Q("Y")=3,%Q("X")=10,%Q("U")="l" D ^%S2ASK Q:'YES  D PRINT
 .K ^TEMPS($P)
 ;;I $G(%TO)="F7" K %L1 D HZGS G M
 I $G(NSET)<1 W *7 G M
 ;;S %FNAME="NSET1,LKH,LKH1",FRST=0 D GETF^%L1SC
 K ^TEMPS($P) ;;I '$D(@GLOB@(NSET)) D A^%L1SC G M0
ZNS ;
 I '$D(@GLOB@(NSET)) D A^%L1SC D  G:'YES M0
 .K %Q S %Q("Z")="xg` hqn hq ly okez wizrdl"
 .D N^%S2ASK Q:'YES
 .S %GET="'qn hqn okez wizrdl#3" D N^%L1GET Q:%S=""!(%TO="END")
 .I '$D(@GLOB@(%S)) S %SAY=" ! miiw `l hq " X %XMSGV(1) Q
 .D HZG(%S)
 .K %Q S %Q("Z")="wizrdl" D N^%S2ASK Q:'YES
 .M @GLOB@(NSET)=@GLOB@(%S)
 D HZG(NSET)
Z0 S %GETIN=1,%GET=" 0 - lhal , "_$S(GLOB["P1SETP":"3 - zetqez siqedl/bivdl",1:"3 - hqa miynzyn dti` ")_", 2 - qitcdl , 1 - owzl "
 D N^%L1GET I %S=""!($G(%TO)="END") G M
 I %S=0 D IS^%L1GET I YES D DS(NSET) K @GLOB@(NSET),^TEMPS($P) G BG
 I %S=2 D ^%L1SCPC G M
 I %S=3,GLOB["P1SETA" D  G Z0
 .K %L1
Z .S %GET=" 2 - zegex` , 1 - mihixt bivdl " D N^%L1GET Q:%S=""!(%TO="END")  I %S'=1,%S'=2 W *7 G Z
 .S OT=$S(%S=1:"T",1:"A")
 .S MAC="^P1EZ"_OT_"I(""A""_NSET)"
 .S %L1("EU")=2,%L1("BE")=6
 .S %L1("TXT1")="$$SHEM^P1P(%NXN)<>24H\/%NXN"
 .S %L1("DO")="S MUZAR=INDEX,%OLDTO="""" D REST^P1EZA S %SCRN=""P1EZA"" S %SC(""VIEW"")=1 D A^%L1SC"
 .S %L1("DO","GLOB")="^P1EZ"_OT
 .S %L1("DO","NSET")=NSET
 .D ^%L1NU
 I %S=3,GLOB["P1SETP" D TSF D A^%L1SC G Z0
M0 ;;S %FNAME="NSET1" S:GLOB["P1SETA" %FNAME=%FNAME_",TSF" D GETF^%L1SC I %BS G M
 I GLOB["P1SETP" S %FNAME="NSET1,LKH,LKH1"
 I GLOB["P1SETA" S %FNAME="NSET1,TSF"
 D GETF^%L1SC I %BS G M
M1 S %MBG("MOVE")="",%MBG("MIUN")="",%L1SCBEG=1 D GETFG^%L1SC Q:%BS
 S %GETIN="k" D IS1^%L1GET K %GETIN I 'YES K ^TEMPS($P) Q
 D DS(NSET) K @GLOB@(NSET) S @GLOB@(NSET)=NSET1
 I GLOB["^P1SETA" S ^(NSET)=^(NSET)_"\"_TSF
 I GLOB["^P1SETP" S ^(NSET)=^(NSET)_"\"_LKH
 F I=1:1 Q:'$D(^TEMPS($P,I))  S PAR=$P(^TEMPS($P,I),"\") I $L(PAR) D
 .S @GLOB@(NSET,PAR)=I ;;_"\"_$P(^TEMPS($P,I),"\",4)_"\"_$P(^TEMPS($P,I),"\",5)
 .S @(GLOB_"I")@(PAR,NSET)=""
 I GLOB["P1SETP" D TSF D A^%L1SC
 K ^TEMPS($P) G M
HZGS ;
  ;K %L1
  S MAC=GLOB S %L1("EU")=1,%L1("BE")=6
  S %L1("TXT1")="$P(%NXS,""\"",2)<>4H\/$P(%NXS,""\"")<>24H\/%NXN<>8"
  D ^%L1NU Q:FLAG'=""  S NSET=INDEX
 Q
HZG(NSET) ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,NSET,NSET1,PRINT,TSF,GLOB,LKH,LKH1) D ^%L1C
 K ^TEMPS($P) S %SCRN=$E(GLOB,2,9)
 S N="" F  S N=$O(@GLOB@(NSET,N)) Q:N=""  Q:N="T"  D
 .S NP=+^(N) I 'NP S NP=$ZP(^TEMPS($P,""))+1
 .S ^TEMPS($P,NP)=N_"\"_$$SHEM^P1P(N)_"\"_$$MH^P1P(N)
 S NSET1=$P($G(@GLOB@(NSET)),"\")
 S LKH1="" I GLOB["P1SETP" S LKH=$P($G(@GLOB@(NSET)),"\",2) I LKH S LKH1=$G(^LKH(LKH))
 S TSF="" I GLOB["P1SETA" S TSF=$$DEFTSF(NSET)
 S %FNAME="" S:'$D(PRINT) %SC("VIEW")=1 D A^%L1SC K %SC
 Q
DEFTSF(NSET) ;
 N KTSF,I
 S KTSF=$P($G(@GLOB@(NSET)),"\",2)
 I KTSF Q KTSF
 I KTSF="l" Q 1
 I KTSF="k"!(KTSF=0) D  Q I
 .N N S N="",I=0 F  S N=$O(@GLOB@(NSET,N)) Q:N=""  S I=I+1
 Q 1
EQ(NSET) ;
 N GLOB S GLOB="^P1SETA"
 N KT S KT=$$DEFTSF(NSET)
 I KT,KT["!"!(KT["=") Q +KT
 Q 0
PAR I $G(%OLDTO)="F9" D ^%L1CALL("P1PARI",%SCRN,"PAR") S %SC("ST")=1 Q
 I $G(%OLDTO)="F6"!($G(%OLDTO)="F7") D VIEW^P1EZM("^TEMPS($P)") Q
 I 'PAR S %SC("ER")=1 Q
 I $D(^P1EZA(PAR)),GLOB["^P1SETA" S %SAY=" ! ziwqr dgex` z`f " X %XMSGV(1) S %SC("ST")=1 Q
 I $D(^P1EZT(PAR)),GLOB["^P1SETA" S %SAY=" ! zetqez zveaw mr hixt df " X %XMSGV(1) S %SC("ST")=1 Q
 S MH=$$MH^P1P(PAR)
 N I F I=1:1 Q:'$D(^TEMPS($P,I))  I I'=SH,PAR,+$P(^TEMPS($P,I),"\")=+PAR D  Q
 .S %SAY=" ! dlaha miiw xak hixt " X %XMSGV(1)
 .S %SC("ST")=1
 Q
PRINT ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%SCRN,GLOB) D ^%L1C
 S %GET=" 2- dagx zqtcnl , 1- dtew zqtcnl qitcdl" D N^%L1GET Q:$G(%TO)="END"!(%S="")
 I %S=1 G PRINTK
 S %DEV="USTR" D ^%L1LPT Q:$G(%EROP)
 K %L1SCPC("MDP")
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S PRINT="" D HZG(N) S NSET=N D ^%L1SCPC
 Q
DS(NSET) ;
 Q:$G(NSET)=""
 N N S N="" F  S N=$O(@GLOB@(NSET,N)) Q:N=""  K @(GLOB_"I")@(N,NSET)
 Q
PRINTK ;
 D MDP^P1PC Q:'$G(PRINT)  D ^%L1TS S %TIM=$ZD($H,"24:60")
 S ^[$$^%L1GLD]pc(PRINT,$O(^[$$^%L1GLD]pc(PRINT,99999),-1)+1)=$$^%L1DC($H,1)_" "_%TIM_$TR(" : d`ved onf ",TS0,TSS)
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S ^[$$^%L1GLD]pc(PRINT,$O(^[$$^%L1GLD]pc(PRINT,99999),-1)+1)=%MDP("B")_$J("",4)_$TR("dpnl mihixt hq",TS0,TSS)_%MDP("N")
 .S ^[$$^%L1GLD]pc(PRINT,$O(^[$$^%L1GLD]pc(PRINT,99999),-1)+1)=""
 .S ^[$$^%L1GLD]pc(PRINT,$O(^[$$^%L1GLD]pc(PRINT,99999),-1)+1)=%MDP("B")_$TR($$HBR^%L1FRM($P($G(@GLOB@(N)),"\"),16),TS0,TSS)_" "_N_%MDP("N")
 .I $P(@GLOB@(N),"\",2)="k" S ^[$$^%L1GLD]pc(PRINT,$O(^[$$^%L1GLD]pc(PRINT,99999),-1)+1)=%MDP("R")_$J("",12)_$TR("! zenk zwica `ll",TS0,TSS)_%MDP("RL")
 .S ^[$$^%L1GLD]pc(PRINT,$O(^[$$^%L1GLD]pc(PRINT,99999),-1)+1)=""
 .K ^VRMS($J)
 .N I S N1="" F  S N1=$O(@GLOB@(N,N1)) Q:N1=""  I $G(^(N1)) S ^VRMS($J,+^(N1))=N1
 .S N1="" F  S N1=$O(^VRMS($J,N1)) Q:N1=""  S ^[$$^%L1GLD]pc(PRINT,$O(^[$$^%L1GLD]pc(PRINT,99999),-1)+1)=$TR($$HBR^%L1FRM($$SHEM^P1P(^VRMS($J,N1)),24)_" "_^VRMS($J,N1),TS0,TSS)
 .D ^P1CUT(PRINT,%MDP("CUT")) K ^VRMS($J)
 ;;D CLOSE^%L1LPT
 Q
CRSETAI ;
 I $D(@(GLOB_"I"))<10 D
 .N N,N1 S N=""  F  S N=$O(@GLOB@(N)) Q:N=""  D
 ..S N1="" F  S N1=$O(@GLOB@(N,N1)) Q:N1=""  S @(GLOB_"I")@(N1,N)=""
 Q
TSF ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,NSET,NSET1,GLOB) D ^%L1C
 S MUZAR=NSET,MUZAR1=NSET1
 K ^TEMP($P,"EZS")
 S N="" F  S N=$O(@GLOB@(NSET,"T",N)) Q:N=""  D
 .S NP=+^(N) I 'NP S NP=$ZP(^TEMP($P,"EZS",""))+1
 .S ^TEMP($P,"EZS",NP)=N_"\"_$$SHEM^P1P(N)_"\"_$$MH^P1P(N)
 S MUST=$G(@GLOB@(NSET,"T"),"k")
 S %SCRN="P1EZS"
 I $D(^TEMP($P,"EZS"))>0 D A^%L1SC S %GET=" <F9> - owzl " D N^%L1GET S:%TO="F9" %S=99 Q:%S'=99
 S %SC("A")="" D ^%L1SC
 D IS2^%L1GET I 'YES K ^TEMP($P,"EZS") Q
 K @GLOB@(NSET,"T") S @GLOB@(NSET,"T")=MUST
 F I=1:1 Q:'$D(^TEMP($P,"EZS",I))  S N=$P(^(I),"\") I $L(N) S @GLOB@(NSET,"T",N)=I
 Q
