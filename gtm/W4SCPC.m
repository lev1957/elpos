W4SCPC ; [ 28.02.17 12:32 ] [ 14.01.13 16:35 ] [ 11.10.12 10:21 ] 
 ; INPUT : 1) %SHP=%SCRN - SCREEN CODE  or 2) %SCRN("SHP") or 3) %L1SCPC("SHP")
 ;         %L1SCPC("MDP","B"), "N"), "R"), "PG") ,"GWPC")
 ;         %L1SCPC("USTR") IF =2 - WRITE TO FILE =$S($D(%L1SCPC("FILE)):%L1SCPC("FILE"),1:"LEVPC")
 ;         %L1SCPC("GLOB") - GLOBAL TO PRINT
 ;         %L1SCPC("NOKDM") - BLI KIDUM NEJAR
 ;         %L1SCPC("NIZ") - COMMAND BEFORE BOTTOM PARTITION PRINT
 ;         %L1SCPC("ZLIST") IF $D - ASK FOR BEG. & END PAGE NUMBER
 ;         %L1SCPC(1),...,%L1SCPC(97) <=> MAS(1) - MAS(97)
 ;---------------------------------------------------------------
 ; PARAMETERS FOR ^W4SHAP:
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
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N LL,RR,%VAR,MAS,%POZ,%SUM,%M1,%M1,%M2,%STR,%PRPER,%PEND1,%ST,TS0,TSS,%L1LPT
 N %KNS,%SHL,%FF,%DLG,%DROB,%VV,%RZD,%RZ0,%VAR,%CHAST,%NR,%FRAZA
 N %K,%COLI,%IND,ZT,%USP,L1I,USTR,MAX,%L2,%I
 ;
 S %ENGLISH=($$^%W1DIR="LTR")
 I $D(%L1SCPC("FILE")) S %NMF=%L1SCPC("FILE")
 I $D(%L1SCPC("ARX")) S %L1LPT("ARX")=%L1SCPC("ARX")
 I $D(%L1SCPC("SND")) S MAC1="%L1SCPC(""SND"")",MAC2="%L1LPT(""SND"")" D ^%S1GC1
 I $D(%L1SCPC("EXCEL")),'$D(%L1SCPC("GLOB")) S %L1SCPC("GLOB")=$$^W4MAIN("L1SCEX") K @%L1SCPC("GLOB")
 ;I $D(%L1SCPC("GLOB")) K @%L1SCPC("GLOB")
 ;S %L1SCPC("NODT")=""
 N %RZD S %HBRY="" S %PRPER=0
 S %RZD="&",%RZ0="\" D ^%L1TS
 S %USP="%SHL'<%BEGS&(%SHL'>%ENDS)"
 S %KNS=0,%SHS=1,MAS(98)=1,%SHL=1
 F %I=1:1:97 I $D(%L1SCPC(%I)) S MAS(%I)=%L1SCPC(%I)
 G BEG
 ;
X1 S LL=$E(@$$^W4SHP@(%L2("COD"),%SHS+$G(%L2("VG"))-1),1,$G(%L2("LG2"))),%POZ=0,%JJ=0
 S %VV=LL ;D CX1
 S RR=$E(^(%SHS+$G(%L2("VG"))-1),$G(%L2("PG1"))+1,$G(%L2("PG2")))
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
 ;
 U 0:(NOECHO:NOWRAP) W "<span style=""font-family:Miriam Fixed"">" W $$H2U^%L1FRM(%ST),"</span><br />",!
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
 I '%PRPER S %L2("PC")="1N" D NSHAP^W4SHAP
PRXL1 S %SHS=1
 Q:'%PRPER
 I @%USLVIX Q
 D KAV S %ST=$J("`ad sca jynd",%PEND1) D STPC
 S %SHL=%SHL+1 S MAS(98)=%SHL
 S %NEXTS=$G(@$$^W4SHP@(%L2("COD"),1)) D PSHAP K %NEXTS,I
 Q
 ;
KILL K %KODS,%PEND1,SHO,%NEXTS,PER,%POZ,LENGTH,%USLVIX,%SHPC
 K %L2,MAS,%KNS,%KSS,SSTR,L1I,%SHL,%BEGS,%ENDS,%SHS,TIPS,%STR,%CHAST
 K %L1SCPC
 Q
 ;-
BEG ;----------------------- BODY   --------------------------------
 I $D(%L1SCPC("MDP","DAF")) S %ST=%L1SCPC("MDP","DAF") D STPC
 K L1I D IP I %PRVIX G ENMK ;-- %PRVIX - ERROR
 S %L2("U")=0
 S %TIM=$ZD($H,"24:60") I '$D(%L1SCPC("NODT")) S %ST=" "_$$^%L1DC($H,1)_" "_%TIM_" "_$$^%L1DC($H,9)_" mei : dwtd zrye jix`z" D STPC
 S %KNS=0,%SHS=1
 S %L2("PC")=0 D ^W4SHAP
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
ENDPROG D KILL S:$D(ZT) $ZT=ZT Q
 ;-------------------------- END OF BODY ------------------------
 ;
IP ;---> %L2("RZ"),%L2("COD"),   L1I("ZS")
 S %PRVIX=0
 S %L2("RZ")=":" S @("L1I(""ZU"")=0")
 I $D(%L1SCPC("SMALL")) S %L1LPT("SMALL")=""
 I $D(%L1SCPC("SM")) S %L2("SM")=%L1SCPC("SM")
 K %L1LPT("DEV") I $D(%L1SCPC("USTR")) S L1I("ZU")=%L1SCPC("USTR") S %L1LPT("DEV")=%L1SCPC("USTR")
 S L1I("ZS")="" ;-------- WITHOUT QUESTION "FROM PAGE - TO PAGE"
 I $D(%L1SCPC("ZLIST")) K L1I("ZS") ;--- ASK "FROM PAGE TO PAGE"
 I $D(%SCRN) S %L2("COD")=%SCRN_"s"
 I $D(%SCRN("SHP")) S %L2("COD")=%SCRN("SHP")_"s"
 I $D(%L1SCPC("SHP")) S %L2("COD")=%L1SCPC("SHP")_"s" ;--- CODE FROM ^SHP
 D L1PCIN
 I '$D(%L1SCPC("MDP","B")) S %L1SCPC("MDP","B")=""
 I '$D(%L1SCPC("MDP","N")) S %L1SCPC("MDP","N")=""
 I '$D(%L1SCPC("MDP","PG")) S %L1SCPC("MDP","PG")=$C(12,13)
 I '$D(%L1SCPC("MDP","GWPC")) S %L1SCPC("MDP","GWPC")=80
 I $D(%L1SCPC("NOKDM")),$G(%L1SCPC("MDP","PG"))[$C(12) S %L1SCPC("MDP","PG")=$C(10,10,10)
 S %USLVIX="%PRPER=0"
 Q
 ;-
PSHAP ;
 S %L2("PC")="1V"
PSHAP1 ;
 N %NN S %NN="" F  S %NN=$O(@$$^W4SCR@(%SCRN,"P","NM",%NN)) Q:%NN=""  D
 .S MAS(%NN)=$G(@^(%NN))
 .I $D(%L1SCPC(%NN))#2 S MAS(%NN)=%L1SCPC(%NN)
 .S CRD=$G(@$$^W4SCR@(%SCRN,"P",%NN,"CRD"))
 .I $P(CRD,",",3)["H" S MAS(%NN)=$E(MAS(%NN),$L(MAS(%NN))-$P(CRD,",",4)+1,255)
 .I $P(CRD,",",3)["E",%ENGLISH S MAS(%NN)=$E(MAS(%NN),1,$P(CRD,",",4)) S MAS(%NN)=MAS(%NN)_$J("",$P(CRD,",",4)-$L(MAS(%NN)))
 .I $P(CRD,",",3)="N",$P(CRD,",",5),'$D(%L1SCPC(%NN)) S MAS(%NN)=$J(MAS(%NN),2,$P(CRD,",",5))
 D FSHAP
 Q
 ;
FSHAP ;
 S %L2("PC")=$S(%SHL'<%BEGS&(%SHL'>%ENDS):"1V",1:0)
 S (%TES1,%TES2,%TEN,%THB)=""
 D ^W4SHAP S %NEXTS=$G(@$$^W4SHP@(%L2("COD"),1)) K PER Q
 Q
 ;
SAY ;
 S V=@$$^W4SCR@(%SCRN,"P","NM",%NN) S CRD=@$$^W4SCR@(%SCRN,"P",%NN,"CRD")
 S TYP=^("TYP") I TYP="N"
 S VL=$G(@V) I $P(CRD,",",5)'>0 S VL=$J(VL,+$P(CRD,",",4))
 ;-
PCKBL ; -------------------------------------
 K %SUM S %PRPER=1
 S %REFG=$$^W4MAIN("TMPSCPC")
 I $D(%L1SCPC("REFG")) S %REFG=%L1SCPC("REFG")
 S %RZDG="\"
 I $D(%L1SCPC("RZDG")) S %RZDG=%L1SCPC("RZDG")
 ;
 F %SHPC=1:1 Q:'$D(@%REFG@(%SHPC))  D
 .N %REFST S %REFST=^(%SHPC)
 .K %M ;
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
ZU N $ZT S %PRVIX=0,$ZT="G M1^W4SCPC"
 I $D(L1I("ZU")) S USTR=L1I("ZU")
ZF N OTBS ;
ZS S %BEGS=1,%ENDS=999
 G:$D(L1I("ZS")) END
 S OTBS="1,999" S %BEGS=$P(OTBS,","),%ENDS=$P(OTBS,",",2)
 G:%BEGS="." ZU S:%ENDS="" %ENDS=%BEGS
END ;
 Q
ER Q
 
 
