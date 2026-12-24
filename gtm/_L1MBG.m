%L1MBG ; INPUT FROM DISPLAY [ 15.03.19 07:15 ] [ 15.01.06 20:02 ] [ 06.09.05 11:12 AM ] 
 ;INP - %MBG("PAR"),%MBG("VGR0"),%MBG("VGR"),%MBG("STEP"),%MBG("NGR")
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%MBG,%REFHS) D ^%L1C
 I '$D(%POSIC) D ^%L1C
 K %BE,%LS,%S,%L1DS,OLDDAT,YOLD,SHOLD,SCHOLD
 N COLG,CIST,COLG,%ECHO,I,%I,%I1,%INV,J,JOLD,NPG,NPGL,OTB,PG,%PRNEW,RKV,RSCR,RZD,%REFH1
 N SHOLD,SCHOLD,STEP,VGR0,VGR,XX0,X1,X2,Y1,Y2 ;SH,SCH
 N %HBRY S %HBRY=""
 I $D(%MBG("PAR"))>9 D ^%L1MBG1
 S NPG=1,PG(1)=0 S RZD=$G(%MBG("RZD"),"\")
BEG D INIT
 S %REFH1=$G(%MBG("REF"),"^MBG($P")
 D PS
 Q:$D(%L1MBG)
L0 S:$D(YOLD) %YY=YOLD S:$D(SHOLD) SH=SHOLD S:$D(SCHOLD) SCH=SCHOLD
LOOP ; -------------------------------------- NEW LINE
 K YOLD,SHOLD,SCHOLD,%MBG("TO") X %XCL
 K %INV S SH=SH+1,SCH=SCH+1
 I $D(%MBG("GWUL")),SH>%MBG("GWUL") W *7 G ZP ;RSM
 S %YY=%YY+STEP,$Y=%YY,%YYYY=%YY
 K %MBG("NEW"),%PRPL
 F JJ=1:1:COLG S %MBG("O",JJ)=""
 K JJ
ML ;
 F JJ=1:1 Q:'$D(%MBG("OU",JJ))
 S %FIRST=JJ K JJ
 S J=0
 I %YY>(STEP*COLS+VGR)!(%YY>23) S:%YY>23 %YY=23 G ZP
 S %XX=XX0-2 W %ENG X %POSIC W %CLI W SH+$G(%MBG("OFF")) X %XCL ; NUMBER OF SEQUENCE
 G INC
 ;------------------------------------------- NEW COLUMN
LGR U $P:(NOECHO:NOWRAP) K %TO,%FLL,%S,%L1DS,%SC W %ENG S %TO=""
 S %MBG("O",J)=$P($G(@(%REFH1_",SH)")),RZD,J)
 ;I $G(%MBG("H",J))'?.P S %SAY=$G(%MBG("H",J)) X %XMSGN
 S %SAY=$G(%MBG("H",J)) X %XMSGN
 S RKV=$P($G(@(%REFH1_",SH)")),RZD,J)
 I RKV'?.P S %MBG("O",J)=RKV ;**************
 K RKV ;**************
 I $D(%MBG("DO",J)) X %MBG("DO",J) ;**************
 S %XX=%MBG("X",J) S %SAY=%MBG("Z",J)_"++"_(VGR0+(%XX["+"))_","_%XX_",HH,I" X %XMSG S %XX=%MBG("X",J)
 S %YY=%YYYY,$Y=%YY I %XX["+" S %YY=%YY+1,$Y=$Y+1,%PRPL="" X %LIGHT
 X %POSIC
 S %LS=%MBG("D",J) S %S=%MBG("O",J) S %INV=""
 S CIST=$G(%MBG("S",J)) K:CIST="" CIST S %PRNEW=0
 I $D(%MBG("=")) S %ZMSL=$G(%ZMSL)_"="
 I %MBG("RGS",J)="E" D  I %S'["==",$D(%MBG("DR",J)),$L($P(%S,"."))>(%MBG("D",J)-%MBG("DR",J)-1) D ER G LGR
 .S %XX=%XX-%LS X %POSIC S $X=%XX
 .S %FL="" K %BE D ^%ZMSL K %INV,%FL S:$G(%TO)="=" %S="==" Q:%S["=="
 .I $D(%MBG("DR",J)),%S'["%" S %S=$J(%S,%MBG("DR",J)+1,%MBG("DR",J))
 .I $E(%MBG("D",J),$L(%MBG("D",J)))="." S %S=$TR($J(%S,%MBG("D",J))," ",0)
 I %MBG("RGS",J)="H" S $X=%XX-1 D ^%L1ZMS I $G(%TO)="=" S %S="=="
 I %MBG("RGS",J)="HH" D
 .N %X1,%Y1,%X2,%Y2
 .S %X1=%XX-%LS,%X2=%XX-1,%Y1=%YY,%Y2=%Y1+STEP-1,%LS=%LS*STEP D ^%L1WH
 .S %L1WH="" K %INV D ^%L1WH K %L1WH
 .Q
 I %MBG("RGS",J)="D" S %XX=%XX-8 S $X=%XX S %L1DS=$TR(%S,".","") D ^%L1DAT S %S=%L1DAT1 ; LGR --> SET
 I %MBG("RGS",J)="T" S %XX=%XX-8 S $X=%XX S %L1TS=$TR(%S,".","") D ^%L1TIME S %S=%L1TIME1 ; LGR --> SET
 S DL=$S(%MBG("RGS",J)="D":8,1:%MBG("D",J)) ;***
 W %ENG S %XX=%MBG("X",J)-DL
 I $G(%TO)="DEL",'$D(%MBG("DELAS")) D DEL G:%TO'="PGUP" BEG G PGUP
 I %S["==",J=%FIRST,$O(^(SH))="" G RSM
 S %X000=%XX I %MBG("RGS",J)'="HH" X %POSIC X %XCL X:$D(%PRPL) %LIGHT W $J($$W^%L1C(%S),DL)
 X %XCL X:$D(%PRPL) %LIGHT S %SAY=%MBG("Z",J)_"++"_(VGR0+(%MBG("X",J)["+"))_","_%MBG("X",J)_",HH" X %XMSG S %XX=%X000,$X=%XX K %X000
 S %MOLD=$P($G(@(%REFH1_",SH)")),RZD,J) S $P(@(%REFH1_",SH)"),RZD,J)=%S
 I $G(%MBG("GLOB",J))'?."^"1U.E,(%TO="F7")!(%TO="F6"),%S="" S %S=$S(%TO="F6":"?",1:"*"),%TO=""
 I %MBG("O",J)'=%S!$D(%MBG("NEW",J))!(%MBG("O",J)="?")!(%MBG("O",J)="*") S %PRNEW=1
 S %MBG("O",J)=%S S %YY=%YYYY,$Y=%YY
 I $G(%MBG("GLOB",J))?."^"1U.E,(%TO="F7")!(%TO="F6") D  S %TO="" G:$D(%SC("ER"))!$D(%SC("ST")) NAZAD D VSV
 .N FILE S FILE=%MBG("GLOB",J)
 .I %TO="F7" D DAFUS^%L3MBGS Q:'$L($G(STRING))  S (%S,%MBG("O",J))=STRING Q
 .I %TO="F6" D POISK^%L3MBGS Q:'$L($G(STRING))  S (%S,%MBG("O",J))=STRING Q
IBUD ;
 I $G(%TO)="",$D(%MBG("C",J)),%MBG("C",J)'?.P S JOLD=J D  D:$G(%MBG("TO",J))="PL" PL G:$G(%MBG("TO",J))'="P" SET D PS G SET ;G BEG
 .I %OPT=1 D GET^%VIDEO("OLD",1,1,78,VGR0-1,2)
 .S JOLD=J,YOLD=%YY,SHOLD=SH,SCHOLD=SCH
 .N %FIRST X %MBG("C",J)
 .I %OPT=1 D PUT^%VIDEO("OLD",1,1,78,VGR0-1,2)
 .S J=JOLD,%YY=YOLD,SH=SHOLD,SCH=SCHOLD
 .Q
SET ;
 I $D(%SC("ER")) S %MBG("O",J)=%MOLD W *7 G LGR
 I $D(%SC("ST")) W *7 G LGR
NAZAD S:$G(%TO)="END"&(J>%FIRST) %TO="UP"
 I $D(%TO),%TO="UP",J>%FIRST S J=J-1 G:'$D(%MBG("OU",J)) LGR G NAZAD
 I $G(%TO)'="",'$D(%MBG("NEW")) G:J=%FIRST UP G LGR
 ; -----------------------------------------    END OF INPUT COLUMN
UP ;
 I $G(%TO)="UP" G:SCH=1 ZP S %YY=%YY-(2*STEP),SH=SH-2,SCH=SCH-2 D CLOU G LOOP
 I $G(%TO)="DW" D CLOU G LOOP
 I $G(%TO)="END" G ZP ;G END
PGUP ;I %TO="PGUP" G:NPG'>1 ML:'$D(%L1MBG),BEG:$D(%L1MBG) S NPG=NPG-1 G BEG
 ;I %TO="PGDW" G:'$D(@(%REFH1_",SH-SCH+COLS+1)")) BEG:$D(%L1MBG),ML:'$D(%L1MBG) S NPG=NPG+1,PG(NPG)=SH-SCH+COLS G BEG
 I $G(%TO)="PGUP" G:NPG'>1 ML:'$D(%L1MBG),END S NPG=NPG-1 K SHOLD,SCHOLD,YOLD,%MBG("TO") G BEG
 I $G(%TO)="PGDW" G:'$D(@(%REFH1_",SH-SCH+COLS+1)")) ML:'$D(%L1MBG),END S NPG=NPG+1,PG(NPG)=SH-SCH+COLS K SHOLD,SCHOLD,YOLD,%MBG("TO") G BEG
INC S J=J+1
 I J>COLG D CLOU G LOOP
 I $D(%MBG("OU",J)) G INC
 G LGR
CLOU F JJ=1:1:COLG I $G(%MBG("OU",JJ))'="IN" K %MBG("OU",JJ)
 Q
ZP D ZAPR G RSM:OTB=".",BEG
 ;
PL S GG=$G(@(%REFH1_",SH)")),I=0 ;
 S Y1=VGR0,X1=%MBG("LL")-1,Y2=$G(%MBG("NGR"),24)
 S XX0=$G(%MBG("LR"),70)+5,X2=XX0+1 S:XX0>79 XX0=79
 S %XX=X1 X %POSIC W $J("",X2-X1-1)
 D PG Q  ;G INC ;L0
RSM ;
 I $D(%MBG("RSM")) D @%MBG("RSM")
END Q
PS N SH,SCH,%YY,J
 D CLEAR S %SAY=NPG_"++"_(VGR0-1)_","_(X1+2)_",EE"
 X %XMSG S %SAY=" cenr++"_(VGR0-1)_","_(X1+8)_",HH" X %XMSG
 S SCH=0,SH=PG(NPG),%OFF=0
 F JJ=1:1:COLG D
 .I %MBG("X",JJ)["+" S %OFF=1 X %LIGHT
 .S %SAY=%MBG("Z",JJ)_"++"_(VGR0+%OFF)_","_%MBG("X",JJ)_",HH," X %XMSG
 ;.S %SAY=$E(%MBG("Z",JJ),$L(%MBG("Z",JJ)))_"++"_(VGR0+%OFF)_","_%MBG("X",JJ)_",HH,I" X %XMSG
 S %YY=VGR D P S %YY=VGR
 X %XCL Q
P N I,%S,%L1DS,J ;
 F I=1:1:COLS Q:'$D(@(%REFH1_",SH+I)"))  S %YY=%YY+STEP D PG
 ;S %SAY="PG-DW++"_(Y2-2)_",8,EE,I" X %XMSG S %SAY=" - d`ad cenr++"_(Y2-2)_",28,HH" X %XMSG
 ;S %SAY="PG-UP++"_(Y2-2)_",35,EE,I" X %XMSG S %SAY=" - mcew cenr++"_(Y2-2)_",53,HH" X %XMSG
 ;S %SAY="==,"_$S(%TYPCRT["VT":"<PF11>",1:"<ESC>")_"++"_(Y2-2)_",57,EE,I" X %XMSG S %SAY=" - meiq++"_(Y2-2)_",75,HH" X %XMSG
 I '$D(%MBG("DELAS")) S %SAY=" <CNTR>/E++"_(Y2-1)_",31,EE" X %XMSG S %SAY=" - lhal ++"_(Y2-1)_",48,HH" X %XMSG
 S %SAY="<PG-DW> - d`ad sc ;<PG-UP> - mcew sc; ==,"_$S(%TYPCRT["VT":"<PF11>",1:"<ESC>")_" - meiq" X %XMSGN
 Q
PG N RKV,J,DL X %XCL
 S %XX=XX0-2 W %ENG X %POSIC W %CLI W (SH+I)+$G(%MBG("OFF")) X %XCL
 F J=1:1:COLG S DL=$S(%MBG("RGS",J)="D":8,1:%MBG("D",J)) S %XX=%MBG("X",J)-DL X %POSIC D
 .W:$D(%MBG("INV",J)) %CLI
 .S RKV=$P($G(^(SH+I)),RZD,J)
 .I %MBG("X",J)["+" S %YY=%YY+1 X %POSIC S %YY=%YY-1 X %LIGHT
 .I %MBG("RGS",J)="HH" D  Q
 ..N %X1,%Y1,%X2,%Y2
 ..S %X1=%XX,%X2=%XX+DL-1,%Y1=%YY,%Y2=%Y1+STEP-1,%S=RKV S %L1WH="" D ^%L1WH K %L1WH,%S
 ..Q
 .S RKV=$E(RKV,1,DL)
 .W $S('$D(%MBG("DR",J)):$J($$W^%L1C(RKV),DL),1:$J(RKV,DL,%MBG("DR",J))) X %XCL
 Q
CLEAR ;
 N %XX,%YY,I U $P:(NOECHO:NOWRAP)
 D ^%L1RBUA
 F I=Y1:1:Y2-2 S %XX=X1,%YY=I X %POSIC W $J("",X2-X1-1)
 Q
ZAPR ;
 S %GET=" <ENTER> - `ad jqn , <.,ESC> - miiql , 1 - owzl, 0 - mcew jqn" D N^%L1GET
 S OTB=%S
 I OTB=0 Q:NPG'>1  S NPG=NPG-1 Q
 S:OTB="/"!($G(%TO)="END") OTB="."
 I OTB="",'$D(@(%REFH1_",SH-SCH+COLS)")) W *7 D ER G ZAPR
 I OTB="",$G(%MBG("GWUL"))>1,SH-SCH+COLS+1>%MBG("GWUL") W *7 D ER G ZAPR
 I OTB="",$G(%TO)="" S NPG=NPG+1,PG(NPG)=SH-SCH+COLS Q
 I OTB'="."&(OTB'=1) W *7,*7 H 1 G ZAPR
 Q
ER ;
 W *7 S %SAY=" d`iby " X %XMSGV H 2
 W *7 S %SAY="       " X %XMSGV
 Q
DEL ;
 ; I $D(%MBG("DEL")) X %MBG("DEL")
 K YOLD,SHOLD,SCHOLD
 F %II=SH:1 Q:'$D(@(%REFH1_",%II+1)"))  D
 .S MAC1=%REFH1_","_(%II+1)_")"
 .S MAC2=%REFH1_","_%II_")"
 .D ^%S1GC1
 K @(%REFH1_",%II)"),%L1DS
 I $D(%MBG("DEL")) X %MBG("DEL")
 F %I1=1:1 Q:'$D(PG(%I1))  S NPGL=%I1
 I PG(NPGL)=(%II-1),NPGL>1 K PG(NPGL)
 I %II=SH,SCH=1,SH>1 S SCHOLD=COLS-1,SHOLD=SH-2,YOLD=STEP*(COLS-1)+VGR S %TO="PGUP" Q
 I %II=SH,SCH>1 S SCHOLD=SCH-2,SHOLD=SH-2,YOLD=STEP*SCHOLD+VGR Q
 I SH>1 S SHOLD=SH-1
 I SCH>1 S SCHOLD=SCH-1
 I %YY+1>(VGR+STEP) S YOLD=%YY-STEP
 Q
INIT S:'$D(NPG) NPG=1,PG(1)=0 S RZD=$G(%MBG("RZD"),"\")
 S VGR0=$G(%MBG("VGR0"),1),VGR=$G(%MBG("VGR"),3)
 S Y1=VGR0,X1=%MBG("LL")-1,Y2=$G(%MBG("NGR"),24)
 S COLG=%MBG("COLG")
 S XX0=$G(%MBG("LR"),70)+5,X2=XX0+1 S:XX0>79 XX0=79
 S RSCR=Y2-VGR-2,STEP=$G(%MBG("STEP"),2)
 S COLS=RSCR-STEP\STEP,SCH=0,%YY=VGR,SH=PG(NPG)
 Q
VSV N %XX,%YY S %XX=%MBG("X",J)-DL,%YY=%YYYY X %POSIC X %XCL X:$D(%PRPL) %LIGHT
 W:$G(%NOMOD) %CLI
 W:$D(%MBGLIGHT) %LIGHT1
 I $G(%MBG("DR",J)) W $J(%S,DL,%MBG("DR",J)) G EV
 I $G(%MBG("RGS",J))="H" W $$HBR^%L1FRM($$W^%L1C(%S),DL) G EV
 W $$W^%L1C($J(%S,DL))
EV X %XCL
 Q
 
 
