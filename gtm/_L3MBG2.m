%L3MBG2 ;                                                 [ 19.01.07 10:51 ] [ 09.12.06 14:00 ] [ 28.11.06 15:55 ]
ZAPR ;
 N %GET S %GET(1)="",%TO="",^mbg($P)=2
 S %ZMSL="=" I $D(%MBG("=")),$D(%TOEQ) S OTB=".",%TO="" K %TOEQ Q
 ;;I $$HZGTOUCH^%L2MOUSE S %MBG("NOZAPR")=1
 I $G(%MBG("NOZAPR")) S OTB=".",%TO="" Q
 I %ENGLISH S %GET=" PAGE UP - <0>, CORRECT - <1>, NEXT PAGE - <ENTER>, EXIT - <ESC> "
 I '%ENGLISH,$$HZGTOUCH^%L2MOUSE S %GET=" {}ESC{} - miiql , {}1{} - owzl, {}ENTER{} `ad jqn, {}0{} - mcew jqn"
 I '%ENGLISH,'$$HZGTOUCH^%L2MOUSE S %GET=" {}ENTER{} - `ad jqn , {}ESC{} - miiql , {}1{} - owzl, {}0{} - mcew jqn"
 I '$$HZGTOUCH^%L2MOUSE D N^%L1GET
 I $$HZGTOUCH^%L2MOUSE D
 .N %GETIN S %GETIN=$S($D(%PRX):"ENTER",1:"ESC") K %PRX
 .S %S="" D HZG^P1HZGKEY(%GET)
 .I %TO S %S=%TO
 .I %TO="F10" S %S=0,%TO="" Q
 .I %TO="F1" S %S=1,%TO="" Q
 .I %TO="ENTER" S %S="",%TO="" Q
 .I %TO="" S %S=""
 X %XCL
 I %TO="=" S %TO="END"
 S OTB=$G(%S)
 I %TO="UP",OTB="" S OTB=1,%TO=""
 I %TO="DW" S %TO=""
 I %TO="END" S OTB=""
 I %TO="END",$D(%MBG("ENDPAGE")),$D(@(%REFH1_"SH-SCH+COLS)")),SH-SCH+COLS+1'>%MBG("GWUL") S %TO="",OTB=""
 I %TO="END" S OTB=".",%TO=""
 I OTB=0!($G(%TO)="PGUP") Q:NPG'>1  S NPG=NPG-1 Q
 I OTB="",'$D(@(%REFH1_"SH-SCH+COLS)")) W *7 D ER G ZAPR
 I OTB="",SH-SCH+COLS+1>%MBG("GWUL") W *7 D ER G ZAPR
 I OTB="" S NPG=NPG+1,PG(NPG)=SH-SCH+COLS Q
 S:OTB="/"!(OTB="u") OTB="." I OTB'="."&(OTB'=1) W *7,*7 H 1 G ZAPR
 Q
ER ;
 X %XMSGV("ER") K %L1GET
 Q
DEL ;
 K %L1DS,%SC("NODEL")
 I $D(%MBG("DELUS")) X %MBG("DELUS") E  Q
 Q:$D(%SC("NODEL"))  G DEL1
DELS(SH) ;
DEL1 ;
 K YOLD,SHOLD,SCHOLD,SH0 N %II,%I1,%JJ
 S SH0=SH
 F %II=SH:1 Q:'$D(@(%REFH1_"%II+1)"))  D
 .S MAC1=%REFH1_(%II+1)_")"
 .K @(%REFH1_"%II)")
 .S MAC2=%REFH1_%II_")"
 .D ^%S1GC1
 K @(%REFH1_"%II)")
 F %I1=1:1 Q:'$D(PG(%I1))  S NPGL=%I1
 I PG(NPGL)=(%II-1),NPGL>1 K PG(NPGL)
 S %LASTSH=0 I %II=SH S %LASTSH=1
 I %II=SH,SCH=1,SH>1 S SCHOLD=COLS-1,SHOLD=SH-2,YOLD=STEP*(COLS-1)+VGR S %TO="PGUP" G EDEL
 I %II=SH,SCH>1 S SCHOLD=SCH-2,SHOLD=SH-2,YOLD=STEP*SCHOLD+VGR-STEP,SH=SH-1,SCH=SCH-1 D  G EDEL
 .F JJ=1:1:COLG S @$P(%MBG("O"),"\",JJ)=$P($G(@(%REFH1_"SH-1)")),RZD,JJ)
 K %MODIF
 I SH>1 S SHOLD=SH-1
 I SCH>1 S SCHOLD=SCH-1
 I %YY+1>(VGR+STEP) S YOLD=%YY-STEP
EDEL I $D(%MBG("DEL")) X %MBG("DEL")
 Q
INIT S:'$D(NPG) NPG=1,PG(1)=0 S RZD=$G(%MBG("RZD"),"\")
 I $D(%MBG("PAR"))>9 D ^%L3MBG1
 S:'$D(%MBG("OU")) %MBG("OU")=""
 S %HBRY="" N $ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":^%ET"
 S %ENGSCR=0 I %ENGLISH S %ENGSCR=1
 S %BCG="CB" I %TYPCRT["VT" S %BCG="BB"
 S VGR0=$G(%MBG("VGR0"),1),VGR=$G(%MBG("VGR"),3)
 S Y1=VGR0,X1=%MBG("LL"),Y2=$G(%MBG("NGR"),24)
 S COLG=%MBG("COLG")
 S XX0=$G(%MBG("LR"),70),X2=XX0+1 S:XX0>79 XX0=79
 ;;I $G(^SCR(%SCRN))="E" S X1=X1+1,X2=X2+1
 S STEP=$G(%MBG("STEP"),1) I STEP'>0 S STEP=1
 S RSCR=Y2-VGR-1 ;-STEP ;2
 I $$HZGTOUCH^%L2MOUSE,Y2>21 S RSCR=RSCR-(Y2-21)
 S VGR2=VGR-STEP
 ;S COLS=RSCR\STEP+(STEP>1),SCH=0,SH=PG(NPG)
 S COLS=RSCR\STEP,SCH=0,SH=PG(NPG)
 S %REFH1=$G(%MBG("REF"),"^MBG($P")
 I %REFH1["(",$E(%REFH1,$L(%REFH1))'="," S %REFH1=%REFH1_","
 I %REFH1'["(" S %REFH1=%REFH1_"("
 I $D(%MBGSAVE),$D(^mbg($P))>9,$G(^mbg($P))'=2,'$D(%L3MBG),$D(%L3MBGST) D
 .S ^mbg($P)=2
 .F  S %GET=" 0 - ieaib uaew wegnl , 2 - xfgyl `l ,1 - ieaib uaewn mipezp xfgyl" D N^%L1GET Q:"012"[%S&($L(%S)=1)  W *7
 .I %S=0 K ^mbg($P) Q
 .I %S=1 N MAC1,MAC2 S MAC1="^mbg($P)",MAC2=$E(%REFH1,1,$L(%REFH1)-1)_")" D ^%S1GC1 N %SC D PS^%L3MBG
 Q
POISK ;
 ;--- %L3MBGHIP - STRING LE HIPUS
 ;    %L3MBGHIP("H") - HEBREW TEXT
 ;    %L3MBGHIP("1") - HIPUS MI HATHALA
 ;    %L3MBGHIP("=") - HIPUS MEDUJAK
 ;    J - MISP AMUD LE HIPUS
 N GRF,I,I1,II,JJ,JPOISK,NPGOLD,OK,PRHBR,STR,%YYOLD
 ;
 I $D(%MBG("LINE")),$G(%SH00),$G(%YY00),$G(%SCH00) D
 .N %YY,%YYYY,SH,SCH K %MBGLIGHT S %YYYY=%YY00,SH=%SH00,SCH=%SCH00 D PL^%L3MBG
 ;
 S %YYOLD=%YY,SHOLD=SH,SCHOLD=SCH,NPGOLD=NPG,JPOISK=J,I1=SH
 D PRHBR
 ;
 I $G(%L3MBGHIP("COL")) N J
 I $D(%L3MBGHIP),$G(%L3MBGHIP("COL"))=0 D  K %L3MBGHIP G:'OK NOK G EP
 .S I=%L3MBGHIP,OK=0 Q:'$D(@(%REFH1_"I)"))  Q:I<(SH-SCH+1)  Q:I>(SH-SCH+%LASTL)  S STR=$G(@(%REFH1_"I)"))
 .S GRF=$P(STR,RZD,J)
 .S %EQ=$D(%L3MBGHIP("="))
 .S SCH=I-PG(NPG),SH=I
 .S %YY=VGR+(STEP*SCH)-1
 .S %YYYY=%YY,J=JPOISK S %LAB="INC1",OK=1
 ;
 I $D(%L3MBGHIP) D  K %L3MBGHIP G:I1 P1 G P11
 .S %HIP=%L3MBGHIP,%FND=0,PRHBR=$G(%L3MBGHIP("H"),PRHBR),%EQ=$D(%L3MBGHIP("="))
 .I $D(%L3MBGHIP(1)) S NPG=1 D INIT S I1=0
 .I $D(%L3MBGHIP("COL")) S J=%L3MBGHIP("COL")
 ;
 ;----- '$D(%L3MBGHIP)
ZP S %FL="",%ZMSF="",%ZMSF("LR")=""
 S %SAY=", -->  dpini , <-- dl`ny dcenr "
 I $D(%MBG("MIUN")) S %SAY=" <F10> - dlrnln ,<F9> - dhnln oein "_%SAY
 X %XMSGN
 S %GET="++"_(VGR-1)_","_($P(%MBG("X"),"\",J)+1)_",H#"_$G(%HIP)_"++"_$P(%MBG("D"),"\",J)_","_$S(PRHBR:"H",1:"E")_",I"
 D ^%L1GET D RCAV
 I $P(%MBG("RGS"),"\",J)="H",%TO="F10" S %SAY=" ! dhnln wx oein ozip dfd dcya " X %XMSGV(1) G ZP
 I $G(%TO)="F10"!($G(%TO)="F9"),'$D(%MBG("MIUN")) S %SAY=" ! oiinl ozip `l " X %XMSGV(1) G ZP
 I $G(%TO)="F10"!($G(%TO)="F9"),$D(%MBG("MIUN")) D  D PS^%L3MBG S %SAY="*++"_(VGR-1)_","_$P(%MBG("X"),"\",J)_",HH" X %XMSG K %HIP S %LAB="L0" G EP
 .S %SAY=" ... oeinl oznd `p` " X %XMSGN
 .K ^mbgsort($P),^mbgsort1($P) N IND,N,I,MAC1,MAC2
 .F I=1:1 Q:'$D(@(%REFH1_"I)"))  S STR=$G(@(%REFH1_"I)")) D
 ..I $P(%MBG("RGS"),"\",J)="H" D  G SORT
 ...S IND=$$INV^%L1FRM($P(STR,RZD,J))
 ...S IND=$E(IND_$J("",10-$L(IND)),1,10)_$J(I,5)
 ..I %TO="F9" D
 ...I $P(%MBG("RGS"),"\",J)="D" S IND=$E($J($$^%L1DC($P(STR,RZD,J),3),10),1,10)_$J(I,5) G SORT
 ...I $P(%MBG("RGS"),"\",J)="E"&$P(%MBG("DR"),"\",J) S IND=1900000000+$J($P(STR,RZD,J)*100,0,0)_$J(I,5) G SORT
 ...S IND=$E($J($P(STR,RZD,J),10),1,10)_$J(I,5)
 ..I %TO="F10" D
 ...I $P(%MBG("RGS"),"\",J)="D" S IND=$E($J(99999-$$^%L1DC($P(STR,RZD,J),3),10),1,10)_$J(I,5) G SORT
 ...S IND=$E($J(1000000000-$P($P(STR,RZD,J)*100,"."),10),1,10)_$J(I,5)
SORT ..S ^mbgsort($P,IND)=I
 .S MAC1=%REFH1 I $E(%REFH1,$L(%REFH1))="," S MAC1=$E(%REFH1,1,$L(%REFH1)-1)
 .S:$E(MAC1,$L(MAC1))'=")" MAC1=MAC1_")"
 .S MAC2="^mbgsort1($P)" D ^%S1GC1
 .K @MAC1 S N="",I=0 F  S N=$O(^mbgsort($P,N)) Q:N=""  D
 ..S I=I+1,IND=+^(N)
 ..S @(%REFH1_"I)")=^mbgsort1($P,IND)
 .K ^mbgsort($P),^mbgsort1($P)
 .S (SHOLD,SCHOLD)=0,YOLD=VGR2 K NPG D INIT
 .;;S (SH,SCH)=1 D SETM^%L3MBG
 I $G(%TO)="TAB"!($G(%TO)="LEFT"),$P(%MBG("X"),"\",J+1) S J=J+1 K %HIP D PRHBR G ZP
 I $G(%TO)="TABN"!($G(%TO)="RIGHT"),$P(%MBG("X"),"\",J-1) S J=J-1 K %HIP D PRHBR G ZP
 I $G(%TO)="END"!(%S="") S J=JPOISK S %LAB="INC1" G EP
 S %HIP=%S,%FND=0
 ;
 ;--------------- OTO DAF
P1 S %YY=$S(I1:%YYOLD,1:VGR2),%FND=0
 F I=I1+1:1:SH-SCH+COLS Q:'$D(@(%REFH1_"I)"))  S STR=$G(@(%REFH1_"I)")) D  Q:%FND
 .S %YY=%YY+STEP S GRF=$P(STR,RZD,J)
 .D HIP
 I %FND S SCH=I-PG(NPG),SH=I,%YYYY=%YY,J=JPOISK S %LAB="INC1" G EP
 ;
 ;--------------- DAF AHER
 G P12 ;S NPG=NPG+1,PG(NPG)=SH-SCH+COLS G P12
 N I1 S I1=SH-SCH+COLS
P11 ;
P12 X %XCL K %SH00,%SCH00,%YY00
 F I=I1+1:1 Q:'$D(@(%REFH1_"I)"))  S STR=$G(@(%REFH1_"I)")) D  Q:%FND
 .S GRF=$P(STR,RZD,J) D  D HIP
 ..I '(I-1#COLS),I-1'=I1 S NPG=NPG+1,PG(NPG)=I-1
 S J=JPOISK
 I %FND S SHOLD=I-1,SCHOLD=SHOLD-PG(NPG),YOLD=VGR2+(SCHOLD*STEP),XOLD=J
 I '%FND S NPG=NPGOLD,SHOLD=SHOLD-1,YOLD=%YYOLD-STEP,SCHOLD=SCHOLD-1 S %SAY=" `vnp `l " X %XMSGN(1)
 N J1 F J1=J:1:COLG Q:$P(%MBG("OU"),"\",J1)?.P
 S XOLD=J1 K J1
 D PS^%L3MBG S %LAB="L0"
EP S %TO="" S %SAY="" X %XMSGN Q
 ;
NOK S %SAY=" `vnp `l " X %XMSGN(1) K %HIP S %YY=%YYOLD,J=JPOISK S %LAB="ML" G EP
 ;
RCAV ;
 S %SAY=$TR($J("",$P(%MBG("D"),"\",J))," ","-")_"++"_(VGR-1)_","_$P(%MBG("X"),"\",J)_",H"
 X %XMSG
 Q
HIP ;
 I $D(%EQ)," "_GRF=(" "_%HIP)&'PRHBR!((GRF_" ")=(%HIP_" ")&PRHBR) S %FND=1 Q
 ;;I '$G(%EQ)," "_GRF[(" "_%HIP)&'PRHBR!((GRF_" ")[(%HIP_" ")&PRHBR) S %FND=1 Q
 I '$G(%EQ),'PRHBR D  Q
 .S %FND=1
 .N JJ,WRD F JJ=1:1:$L(%HIP," ") D  Q:'%FND
 ..S WRD=$P(%HIP," ",JJ)
 ..I " "_GRF'[(" "_WRD) S %FND=0
 I '$G(%EQ),PRHBR D  Q
 .N JJ,JJ1,WRD F JJ=1:1:$L(%HIP," ") D  Q:'%FND
 ..S %FND=1
 ..S WRD=$P(%HIP," ",JJ)
 ..F JJ1=" ",";",",","/","-" I GRF_" "[(WRD_JJ1) S %FND=2
 ..Q:%FND>1
 ..F JJ1="l","d","a","e" I GRF_" "[(WRD_JJ1)&(JJ<$L(%HIP," ")) S %FND=2
 ..S %FND=%FND-1
 Q
PRHBR S PRHBR=$S($P(%MBG("RGS"),"\",J)["H":1,1:0)
 Q
SUM(%RKV,%SRKV,%PR,%RZD) ;
 ;-- %RKV  - FIELD NAME
 ;-- %SRKV - TOTAL FIELD NAME
 ;-- %PR=1 - TOTAL BY GLOBAL ONLY (NOT MEMORY %RKV VALUE)
 N %A,%I,%NB
 I '$D(%RZD) S %RZD="\"
 S @%SRKV=0
 S %NB=$G(^SCR(%SCRN,"G","NAME",%RKV)) Q:'%NB
 I '$G(%PR),$G(SH) S @%SRKV=@%SRKV+@%RKV
 F %I=1:1 Q:'$D(@(^SCR(%SCRN,"G","REF")_",%I)"))  S %A=$G(^(%I)) D
 .S @%SRKV=@%SRKV+$S($G(%PR)!($G(SH)'=%I):$P(%A,%RZD,%NB),1:"")
 Q
UN(%SCRN,%S) ;--- BDIKA IM PARIT YAHID BTAVLA
 N N,I,NOTOK,SH00,%MSP,%DLM
 N GLBCUR
 S NOTOK=0,SH00=SH
 S %DLM=^SCR(%SCRN,"G","RZD")
 S %MSP=%S
 S %L3MBGHIP=%MSP,%L3MBGHIP(1)=1,%L3MBGHIP("=")=""
 S GLBCUR=^SCR(%SCRN,"G","REF")_","""_SH_""")"
 S N=-1 F I=1:1 S N=$N(@(^SCR(%SCRN,"G","REF")_","""_N_""")")) Q:N=-1  I N'=SH,$L(%MSP),%MSP=$P($G(^(N)),%DLM,$G(J,1)) S NOTOK=NOTOK+1 Q
 I NOTOK'>0 K %L3MBGHIP
 I NOTOK>0 S %GET=" <F9> - blcl . dcerza clwed xak xtqn " D N^%L1GET S:%TO="F9" %S=99 G:%S'=99 UNER D  G UNEND
 .I %MOLD?.P,($O(@GLBCUR)'?1N.N) S %SC("ER")=1 S @GLBCUR="" D SETM^%L3MBG D DEL^%L1GSEQ(^SCR(%SCRN,"G","REF")_")",SH) Q
 .S @^SCR(%SCRN,"G","NM",J)=%MOLD
UNEND Q
UNER S %SC("ER")=1 K %L3MBGHIP
 I %MOLD?.P,($O(@GLBCUR)'?1N.N) D DEL^%L1GSEQ(^SCR(%SCRN,"G","REF")_")",SH)
 Q
