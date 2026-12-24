%L1SCPC ;                             [ 05.06.08 13:16 ] [ 27.04.08 12:49 ] [ 04.12.06 09:36 ]
 ; INPUT : 1) %SHP=%SCRN - SCREEN CODE  or 2) %SCRN("SHP") or 3) %L1SCPC("SHP")
 ;         %L1SCPC("MDP","B"), "N"), "R"), "PG") ,"GWPC")
 ;         %L1SCPC("USTR") IF =2 - WRITE TO FILE =$S($D(%L1SCPC("FILE)):%L1SCPC("FILE"),1:"LEVPC")
 ;         %L1SCPC("GLOB") - GLOBAL TO PRINT
 ;         %L1SCPC("NOKDM") - BLI KIDUM NEJAR
 ;         %L1SCPC("NIZ") - COMMAND BEFORE BOTTOM PARTITION PRINT
 ;         %L1SCPC("ZLIST") IF $D - ASK FOR BEG. & END PAGE NUMBER
 ;         %L1SCPC(1),...,%L1SCPC(97) <=> MAS(1) - MAS(97)
 ;---------------------------------------------------------------
 ; PARAMETERS FOR ^%L2SHAP:
 ;    INP:
 ;       %L2("U") - $S($D(%L1SCPC("USTR)):%L1SCPC("USTR),1:%L1DEV)
 ;       %L2("COD") - CODE OF HEADER FROM ^SHP
 ;       %L2("SM") - LEFT OFFSET
 ;       %L2("PC") - SIMAN OF PRINT
 ;       %L2("RZ") - ":" - DELIMITER FOR GROUP MACKET
 ;       %L2("!") - BLI FORM FEED LIFNEJ HADPASA
 ;    OUT:
 ;       %L2("RL") - PAGE SIZE
 ;       %L2("PG1") - RIGHT MARGINE FOR GROUP REKVIZITS
 ;       %L2("MP") - MACKET POSITIONS
 ;-------------------------------------------------------
 N $ZT
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L1X"
 N LL,RR,%VAR,MAS,%POZ,%SUM,%M1,%M1,%M2,%STR,%PRPER,%PEND1,%ST,TS0,TSS,%L1LPT
 N %KNS,%SHL,%FF,%DLG,%DROB,%VV,%RZD,%RZ0,%VAR,%CHAST,%NR,%FRAZA
 N %K,%COLI,%IND,ZT,%USP,L1I,USTR,MAX,%L2,%I
 I $D(%L1SCPC("FILE")) S %NMF=%L1SCPC("FILE")
 I $D(%L1SCPC("ARX")) S %L1LPT("ARX")=%L1SCPC("ARX")
 I $D(%L1SCPC("SND")) S MAC1="%L1SCPC(""SND"")",MAC2="%L1LPT(""SND"")" D ^%S1GC1
 I $D(%L1SCPC("EXCEL")),'$D(%L1SCPC("GLOB")) S %L1SCPC("GLOB")="^L1SCEX($P)" K @%L1SCPC("GLOB")
 ;I $D(%L1SCPC("GLOB")) K @%L1SCPC("GLOB")
 ;S %L1SCPC("NODT")=""
 N %RZD S %HBRY="" S %PRPER=0
 S %RZD="&",%RZ0="\" D ^%L1TS
 S %USP="%SHL'<%BEGS&(%SHL'>%ENDS)"
 S %KNS=0,%SHS=1,MAS(98)=1,%SHL=1
 F %I=1:1:97 I $D(%L1SCPC(%I)) S MAS(%I)=%L1SCPC(%I)
 G BEG
 ;
X1 S LL=$E(^SHP(%L2("COD"),%SHS+%L2("VG")-1),1,%L2("LG2")),%POZ=0,%JJ=0
 S %VV=LL ;D CX1
 S RR=$E(^(%SHS+%L2("VG")-1),%L2("PG1")+1,%L2("PG2"))
 S %VV=RR ;D CX1
 K %VV,%M1,%JJ Q
 ;
CX1 S %POZ=$F(%VV,"&",%POZ)
 I %POZ S %JJ=%JJ+1 D  G CX1
 .S %VAR=$S($D(%M1)=0:$S($D(%M2(%JJ)):%M2(%JJ),1:" "),1:$S($D(%M1(%JJ)):%M1(%JJ),1:" "))
 .S %VV=$E(%VV,1,%POZ-2)_%VAR_$E(%VV,%POZ+$L(%VAR)-1,255)
 Q
 ;
PC ; ________________
 N MAX,%J,%FF,%FRAZA,%DLG,%NR,%KSS,%KG
 ;---------------- FORMAT OF PRINT LINE
 S MAX=1 F %J=1:1 Q:'$D(%L2("FF",%NT,%J))  S:'$D(%M(%J)) %M(%J)="" D
 .S %FF=%L2("FF",%NT,%J)
 .I %FF["TP" S %FRAZA=%M(%J),%DLG=$P(%FF,",",2),%NR=%J K %CHAST(%J) D DELG S %M(%J)=%CHAST(%J,1) S:%KSS>MAX MAX=%KSS Q
 .I $P(%FF,",")="T",'%ENGLISH S %DLG=$P(%FF,",",2),%M(%J)=$J($E(%M(%J),$L(%M(%J))-%DLG+1,$L(%M(%J))),%DLG) S:'$D(MAX) MAX=1 Q
 .I $P(%FF,",")="T",%ENGLISH S %DLG=$P(%FF,",",2) D  S %M(%J)=%MT_$J("",%DLG-$L(%MT)) S:'$D(MAX) MAX=1 Q
 ..S %MT=$E($$SPA^%L1FRM(%M(%J)),1,%DLG)
 .I $P(%FF,",")=9,$P(%FF,",",3)?1N S %DROB=$P(%FF,",",3) S %M(%J)=$S($P(%FF,",",$L(%FF,","))="S":$S(%M(%J)>0:"+",%M(%J)<0:"-",1:""),1:"")_$J(%M(%J),%DROB+1,%DROB) S:+%M(%J)=0 %M(%J)="-"_$J("",$P(%FF,",",2)\2-1) S %M(%J)=$J(%M(%J),$P(%FF,",",2)) Q
 .I $P(%FF,",")=9 S %M(%J)=$J(%M(%J),$P(%FF,",",2)) Q
 .Q
 S %KG=%J-1
 ;
 I $D(%L1SCPC("EXCEL")),$D(%L1SCPC("GLOB")) D  G ENDPC
 .S %ST="" F %J=1:1:%KG S %ST=%ST_$G(%M(%J))_"*"
 .S %ST=$E(%ST,1,$L(%ST)-1)_"@"
 .N IND S IND=$O(@%L1SCPC("GLOB")@(99999),-1)+1
 .S @%L1SCPC("GLOB")@(IND)=%ST
 ;
 S %KS=MAX I $G(%L2("RL")),%SHS+%KS+($D(%L2("MP",2))'=0)>%L2("RL") D PEREXL Q:'%PRPER
 I %SHL<%BEGS!(%SHL>%ENDS) S:%SHS %SHS=%SHS+%KS+($D(%L2("MP",2))'=0) G ENDPC
 ;------------------ PRINT LINE ----------------
 S %SHS=%SHS+1 D X1 S %ST=$J("",%L2("SM"))_LL
 S %ST=%ST_$J("",%L2("MP",%NT,1)-$L(%ST)-$L($G(%M(1)))-1) ;-- LEFT SPACE
 F %J=1:1:%KG S %ST=%ST_$G(%M(%J))_$J("",%L2("MP",%NT,%J)-$L(%ST)-$L($G(%M(%J))))
 S %ST=%ST_$J("",%PEND1-$L(%ST))_RR
 D STPC
 ;----------------- PRINT WRAP LINES ------------
 F I=2:1:%KS S %SHS=%SHS+1 D X1 S %ST=$J("",%L2("SM"))_LL D  S %ST=%ST_$J("",%PEND1-$L(%ST))_RR D STPC
 .S %ST=%ST_$J("",%L2("MP",%NT,1)-$L(%M(1))-$L(%ST)-1)
 .F %J=1:1:%KG S %M(%J)="" S:$D(%CHAST(%J,I))#2 %M(%J)=%CHAST(%J,I) S %ST=%ST_%M(%J)_$J("",%L2("MP",%NT,%J)-$L(%ST)-$L(%M(%J)))
 .Q
ENDPC K %CHAST,LL,RR,%KG,%KS,%NR,%DROB,M Q
 ;-
PCPUST S %SHS=%SHS+1 I @%USP D PCPUST1
 Q
PCPUST1 ;
 D X1 S %ST=$J("",%L2("SM"))_LL S %ST=%ST_$J("",%PEND1-$L(%ST))_RR D STPC
 Q
KAV ;
 D X1 S %ST=$J("",%L2("SM"))_LL S %ST=%ST_$TR($J("",%PEND1-$L(%ST))," ","-")_RR D STPC
 Q
STPC ;
 I $D(%L1SCPC("GLOB")) D  D ^%L1STPC(%ST,%L1SCPC("GLOB"),"%L1SCPC(""MDP"")") Q
 .I $L(%ST)<79,$A($E(%ST))'<$A(" ") S %ST=%ST_$J("",79-$L(%ST))
 D UDEV^%L1LPT(USTR) W $TR($TR(%ST,TS0,TSS),TS1,TSS)
 ;;I %ST["------" W *13,$TR($TR(%ST,TS0,TSS),TS1,TSS)
 I %ST'=%L1SCPC("MDP","PG") W !
 Q
 ;-
DELG ;------------ %FRAZA --> %CHAST(1-%KSS) LEFI %DLG
 N %I,%POZ
 I '$D(%NR) S %NR=1
 S %I=0 G DELGEND1:$L(%FRAZA)'>%DLG
DELGC F %POZ=$L(%FRAZA)-%DLG+1:1:$L(%FRAZA) G DLG1:".,:;?!-  "[$E(%FRAZA,%POZ)
 S %I=%I+1,%CHAST(%NR,%I)="-"_$E(%FRAZA,$L(%FRAZA)-%DLG+2,$L(%FRAZA)),%FRAZA=$E(%FRAZA,1,$L(%FRAZA)-%DLG+1) G DELGEND1
DLG1 S %I=%I+1,%CHAST(%NR,%I)=$J($E(%FRAZA,%POZ,$L(%FRAZA)),%DLG)
 S %FRAZA=$E(%FRAZA,1,%POZ-1)
DELGEND1 G:$L(%FRAZA)>%DLG DELGC
 S %KSS=%I+1,%CHAST(%NR,%KSS)=$J(%FRAZA,%DLG)
 Q
 ;-
PEREXL ;
 I %SHL<%BEGS!(%SHL>%ENDS) G PRXL1
 S %SHS1=%SHS+1
 I $D(%L2("RL")) F %SHS=%SHS1:1:%SHS1+3 Q:%SHS'<%L2("RL")  D PCPUST1
 K %SHS1
 D PPNS
 I '%PRPER S %L2("PC")="1N" D NSHAP^%L2SHAP
 I $$^%L1DISP(USTR),'$D(%L1SCPC("EXCEL")) R !,"<ENTER> - jyndl, <.> - d`ivi",YYY#1 S:"./u?>"[YYY&$L(YYY) YYY="." X %chista S:YYY="." %PRPER=0
PRXL1 S %SHS=1 I '$$^%L1DISP(USTR),USTR'[".LP",USTR<51,'$D(%L1SCPC("GLOB")) H 10
 I USTR[".LP" H 3
 Q:'%PRPER
 I %SHL>%ENDS S %PRPER=0 Q
 I @%USLVIX Q
 D KAV S %ST=$J("`ad sca jynd",%PEND1) D STPC
 S %SHL=%SHL+1 S MAS(98)=%SHL
 S %NEXTS=$G(^SHP(%L2("COD"),1)) D PSHAP K %NEXTS,I
 Q
 ;
KILL K %KODS,%PEND1,SHO,%NEXTS,PER,%POZ,LENGTH,%USLVIX,%SHPC
 K %L2,MAS,%KNS,%KSS,SSTR,L1I,%SHL,%BEGS,%ENDS,%SHS,TIPS,%STR,%CHAST
 K %L1SCPC I $G(USTR)=51 S USTR=2
 Q
 ;-
BEG ;----------------------- BODY   --------------------------------
 I $D(%L1SCPC("MDP","DAF")) S %ST=%L1SCPC("MDP","DAF") D STPC
 K L1I D IP I %PRVIX G ENMK ;-- %PRVIX - ERROR
 S %L2("U")=$S(USTR=$P:0,1:3)
 S %TIM=$ZD($H,"24:60") I '$D(%L1SCPC("NODT")) S %ST=" "_$$^%L1DC($H,1)_" "_%TIM_" "_$$^%L1DC($H,9)_" mei : dwtd zrye jix`z" D STPC
 S %KNS=0,%SHS=1
 S %L2("PC")=0 D ^%L2SHAP I $$^%L1DISP(USTR),'$D(%L1SCPC("EXCEL")) S %L2("RL")=22 ;-- PARAMETERS DEFINING
 S %L2("!")=1 ;-- FIRST HEADER WITHOUT PROGON
 I $D(%L2("PG1")),$D(%L2("SM")) D  ;--------- GROUP LINES
 .S %PEND1=%L2("PG1")-1+%L2("SM") S %PRPER=1
 D PSHAP K %L2("!")
 D PCKBL
 I $D(%L2("PG1")) D PEREXL ;-- IF GROUP LINES FORM FEED IN PRINT FINISH
ENMK ;
 I $D(%L1SCPC("NIZ")) X %L1SCPC("NIZ")
 I $D(%L1SCPC("EXCEL")),$D(%L1SCPC("GLOB")) D ^%L1SCEX(%L1SCPC("GLOB")) G ENDPROG
 I $D(%L1SCPC("GLOB")) D  G ENDPROG
 .N IND S IND=$O(@%L1SCPC("GLOB")@(999999),-1)+1
 .S @%L1SCPC("GLOB")@(IND)=$G(%L1SCPC("MDP","PG"))_$G(%L1SCPC("MDP","CUT"))_$G(%L1SCPC("MDP","PG"))
 I '$$^%L1DISP(USTR),$L($G(%L1SCPC("MDP","CUT"))) W %L1SCPC("MDP","PRG"),%L1SCPC("MDP","CUT")
 ;;I '$$^%L1DISP(USTR) S %ST=%L1SCPC("MDP","PG") D STPC D CDEV^%L1LPT(USTR) I '$D(%L1SCPC("GLOB")) S %DEV="USTR" S:$D(%L1SCPC("NOKDM")) %L1LPT("NOFF")="" D PRINT^%L1LPT
 I '$$^%L1DISP(USTR) D CDEV^%L1LPT(USTR) I '$D(%L1SCPC("GLOB")) S %DEV="USTR" S:$D(%L1SCPC("NOKDM")) %L1LPT("NOFF")="" D PRINT^%L1LPT
 I $$^%L1DISP(USTR),'$D(%L2("PG1")),'$D(%L1SCPC("EXCEL")) S %GET="<<" D N^%L1GET X %chista
ENDPROG D KILL S:$D(ZT) $ZT=ZT Q
 ;-------------------------- END OF BODY ------------------------
 ;
IP ;---> %L2("RZ"),%L2("COD"),   L1I("ZS")
 S %PRVIX=0
 S %L2("RZ")=":" S @("L1I(""ZU"")="_%L1DEV)
 I $D(%L1SCPC("SMALL")) S %L1LPT("SMALL")=""
 I $D(%L1SCPC("SM")) S %L2("SM")=%L1SCPC("SM")
 K %L1LPT("DEV") I $D(%L1SCPC("USTR")) S L1I("ZU")=%L1SCPC("USTR") S %L1LPT("DEV")=%L1SCPC("USTR")
 S L1I("ZS")="" ;-------- WITHOUT QUESTION "FROM PAGE - TO PAGE"
 I $D(%L1SCPC("ZLIST")) K L1I("ZS") ;--- ASK "FROM PAGE TO PAGE"
 I $D(%SCRN) S %L2("COD")=%SCRN_"s"
 I $D(%SCRN("SHP")) S %L2("COD")=%SCRN("SHP")_"s"
 I $D(%L1SCPC("SHP")) S %L2("COD")=%L1SCPC("SHP")_"s" ;--- CODE FROM ^SHP
 D L1PCIN
 I $G(%MDPSUG) D
 .N %L1OUT D DEFMDP^%L1OUT(%MDPSUG)
 .N MAC1,MAC2 S MAC1="%L1OUT",MAC2="%L1SCPC" D ^%S1GC1
 .I $G(%L1SCPC("MDP","GWPC")),%L1SCPC("MDP","GWPC")<80 S %L2("SM")=0
 I '$D(%L1SCPC("MDP","B")) S %L1SCPC("MDP","B")=$C(27)_"W1"
 I '$D(%L1SCPC("MDP","N")) S %L1SCPC("MDP","N")=$C(27)_"W0"
 I '$D(%L1SCPC("MDP","PG")) S %L1SCPC("MDP","PG")=$C(13,12)
 ;;I '$D(%L1SCPC("MDP","PG")) S %L1SCPC("MDP","PG")=$C(12)
 I '$D(%L1SCPC("MDP","GWPC")) S %L1SCPC("MDP","GWPC")=80
 I $D(%L1SCPC("NOKDM")),$G(%L1SCPC("MDP","PG"))[$C(12) S %L1SCPC("MDP","PG")=$C(10,10,10)
 S %USLVIX="%PRPER=0"
 Q
 ;-
PSHAP ;
 S %L2("PC")="1V"
PSHAP1 ;
 N %NN S %NN="" F  S %NN=$O(^SCR(%SCRN,"P","NM",%NN)) Q:%NN=""  D
 .S MAS(%NN)=$G(@^(%NN))
 .I $D(%L1SCPC(%NN))#2 S MAS(%NN)=%L1SCPC(%NN)
 .S CRD=$G(^SCR(%SCRN,"P",%NN,"CRD"))
 .I $P(CRD,",",3)["H" S MAS(%NN)=$E(MAS(%NN),$L(MAS(%NN))-$P(CRD,",",4)+1,255)
 .I $P(CRD,",",3)["E",%ENGLISH S MAS(%NN)=$E(MAS(%NN),1,$P(CRD,",",4)) S MAS(%NN)=MAS(%NN)_$J("",$P(CRD,",",4)-$L(MAS(%NN)))
 .I $P(CRD,",",3)="N",$P(CRD,",",5),'$D(%L1SCPC(%NN)) S MAS(%NN)=$J(MAS(%NN),2,$P(CRD,",",5))
 D FSHAP
 Q
FSHAP ;
 S %L2("PC")=$S(%SHL'<%BEGS&(%SHL'>%ENDS):"1V",1:0)
 D ^%L2SHAP S %NEXTS=$G(^SHP(%L2("COD"),1)) K PER Q
 Q
SAY ;
 S V=^SCR(%SCRN,"P","NM",%NN) S CRD=^SCR(%SCRN,"P",%NN,"CRD")
 S TYP=^("TYP") I TYP="N"
 S VL=$G(@V) I $P(CRD,",",5)'>0 S VL=$J(VL,+$P(CRD,",",4))
 ;-
PCKBL ; -------------------------------------
 K %SUM S %PRPER=1 Q:$D(^SCR(%SCRN,"G"))<10
 S %REFG=$G(^SCR(%SCRN,"G","REF")) Q:%REFG=""
 S %RZDG=$G(^SCR(%SCRN,"G","RZD")) Q:%RZD=""
 I $E(%REFG)'="^" S %REFG="^"_%REFG
 I %REFG["(",%REFG'[")" S %REFG=%REFG_")"
 F %SHPC=1:1 Q:'$D(@%REFG@(%SHPC))  D
 .N %REFST S %REFST=^(%SHPC)
 .K %M ;;S %COLGG=$L(%REFST,%RZDG)
 .S %SCPCOK=1 I $D(%L1SCPC("USL")) X %L1SCPC("USL") Q:%SCPCOK=0
 .I '%ENGLISH F %JII=1:1:$G(%L2("MP",1)) S %M(%L2("MP",1)-%JII+1)=$P(%REFST,%RZDG,%JII)
 .I %ENGLISH F %JII=1:1:$G(%L2("MP",1)) S %M(%JII)=$P(%REFST,%RZDG,%JII)
 .S %NT=1 D PC
 .I $D(%L2("MP",2)),$D(@%REFG@(%SHPC)) D
 ..S %COLGG=%L2("MP",1)+%L2("MP",2)
 ..I '%ENGLISH K %M F %JII=$G(%L2("MP",1))+1:1:%COLGG S %M(%COLGG-%JII+1)=$P(%REFST,%RZDG,%JII)
 ..I %ENGLISH K %M F %JII=$G(%L2("MP",1))+1:1:%COLGG S %M(%JII)=$P(%REFST,%RZDG,%JII)
 ..S %NT=2 D PC K %M D PCPUST
 S %PRPER=0
 Q
PPNS ;
 Q
 ;
L1PCIN ; [ 05/28/92  2:43 PM ]
 ;L1I("ZU")  ---> USTR,'$D(L1I("ZS")) --> %BEGS,%ENDS
 ;  O USTR, U USTR
 I $D(%L1SCPC("EXCEL")) S USTR=0,%BEGS=1,%ENDS=999 G END
 I $D(%L1SCPC("GLOB")) S USTR=+$G(L1I("ZU")) G ZS
ZU N $ZT S %PRVIX=0,$ZT="G M1^%L1SCPC"
 I '$D(L1I("ZU")) X %chista S %GET="3 - zqtcn , 0 - jqn ++1,60,HH#++1,E,I++03" D ^%L1GET S USTR=%S I "^."[USTR S %PRVIX=1,%EROP=1 G END
 I $D(L1I("ZU")) S USTR=L1I("ZU")
 S:$G(L1I("ZU"))=2 USTR=51
 I $G(L1I("ZU"))>50,$G(L1I("ZU"))<54 O $S($D(%NMF):%NMF,1:"LEVPC"):APPEND G ZF
 I '$$^%L1DISP(USTR) S %DEV="USTR" D ^%L1LPT I %EROP K L1I("ZU"),%L1GET G ZU
ZF N OTBS ;
ZS S %BEGS=1,%ENDS=999
 G:$D(L1I("ZS")) END
 U 0 W ! S %GET=":<1,999> sc cr,scn#8" D N^%L1GET S OTBS=%S
 S:OTBS="" OTBS="1,999" S %BEGS=$P(OTBS,","),%ENDS=$P(OTBS,",",2)
 G:%BEGS="." ZU S:%ENDS="" %ENDS=%BEGS
 I %BEGS'?1N.N!(%ENDS'?1N.N)!(%BEGS>%ENDS) W *7,"   *** ERROR !" G ZS
 D UDEV^%L1LPT(USTR)
END ;
 Q
M S %GET="3 - zqtcn , 0 - jqn ++1,60,HH#++1,E,I++03" D ^%L1GET S USTR=%S I "^."[USTR S %PRVIX=1 G END
 Q
M1 U 0 W *7 S %SAY="! dpken `l zqtcn++0,50,HH,I" X %XMSG H 2
 I '$$^%L1DISP($G(USTR)) D CDEV^%L1LPT
 K L1I("ZU") G ZU
ER Q
