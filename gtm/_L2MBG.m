%L2MBG ; INPUT FROM DISPLAY [ 16.12.03 10:33 ] [ 14.12.03 16:46 ] [ 002/17/00  4:38 PM ]
 ;INP - %MBG("PAR"),%MBG("VGR0"),%MBG("VGR"),%MBG("STEP"),%MBG("NGR")
 I '$D(%POSIC) D ^%L1C
 K %BE,%LS,%S,%L1DS,OLDDAT,YOLD,SHOLD,SCHOLD
 N COLG,CIST,COLG,%ECHO,I,%I,%I1,%INV,J,JOLD,NPG,NPGL,OTB,PG,%PRNEW,RKV,RSCR,RZD,%REFH1
 N SHOLD,SCHOLD,STEP,VGR0,VGR,XX0,X1,X2,Y1,Y2 ;SH,SCH
 N %HBRY S %HBRY=""
 I $D(%MBG("PAR"))>9 D ^%L1MBG1
 S NPG=1,PG(1)=0 S RZD=$G(%MBG("RZD"),"\")
BEG D INIT
 S %REFH1=$G(%MBG("REF"),"^MBG($P")
 F JJ=1:1:COLG S %MBG("X",JJ)=43,%MBG("Y",JJ)=JJ+VGR0
 S STEP=1 D PS
 Q:$D(%L1MBG)
L0 ;
LOOP ;
 K %MBG("TO") X %XCL
 K %INV
 I $D(%MBG("GWUL")),SH>%MBG("GWUL") W *7 G RSM
 K %MBG("NEW"),%PRPL
 F JJ=1:1:COLG S %MBG("O",JJ)=""
 K JJ
ML ;
 F JJ=1:1 Q:'$D(%MBG("OU",JJ))
 S %FIRST=JJ K JJ
 S J=0
 G INC
LGR U $P:(NOECHO:NOWRAP) K %TO,%FLL,%S,%L1DS W %ENG
 K %MBG("TO",J)
 S (%MOLD,%MBG("O",J))=$P($G(@(%REFH1_",SH)")),RZD,J)
 S %XX=0,%YY=24 X %POSIC W %chists
 I $D(%MBG("H",J)) S %SAY=%MBG("H",J)_"++24,78,HH,I" X %XMSG
 S RKV=$P($G(@(%REFH1_",SH)")),RZD,J)
 I RKV'?.P S %MBG("O",J)=RKV
 K RKV
 I $D(%MBG("DO",J)) X %MBG("DO",J) I $G(%MBG("TO",J))="P" D PS
 S %YY=%MBG("Y",J)
 I %YY>(STEP*COLG+VGR)!(%YY>23) S:%YY>23 %YY=23 D ZAPR G RSM:OTB=".",BEG
 S %XX=%MBG("X",J)
 X %POSIC
 S %LS=%MBG("D",J) S %S=%MBG("O",J) S %INV=""
 S CIST=$G(%MBG("S",J)) K:CIST="" CIST S %PRNEW=0
 I %MBG("RGS",J)="E" D  I %S'["==",$D(%MBG("DR",J)),$L($P(%S,"."))>(%MBG("D",J)-%MBG("DR",J)-1) D ER G LGR
 .S %XX=%XX-%LS X %POSIC S $X=%XX
 .S %FL="" K %BE D ^%ZMSL K %INV,%FL Q:%S["=="
 .I $D(%MBG("DR",J)),%S'["%" S %S=$J(%S,%MBG("DR",J)+1,%MBG("DR",J))
 I %MBG("RGS",J)="H" S $X=%XX-1,$Y=%YY D ^%L1ZMS
 I %MBG("RGS",J)="HH" D
 .N %X1,%Y1,%X2,%Y2
 .S %X1=%XX-%LS,%X2=%XX-1,%Y1=%YY,%Y2=%Y1+STEP-1,%LS=%LS*STEP D ^%L1WH
 .S %L1WH="" K %INV D ^%L1WH K %L1WH
 .Q
 I %MBG("RGS",J)="D" S %XX=%XX-8 S $X=%XX S %L1DS=$TR(%S,".","") D ^%L1DAT I %S'="" S %S=%L1DAT1 ; LGR --> SET
 I %MBG("RGS",J)="T" S %XX=%XX-8 S $X=%XX S %L1TS=$TR(%S,".","") D ^%L1TIME I %S'="" S %S=%L1TIME1 ; LGR --> SET
 S DL=$S(%MBG("RGS",J)="D":8,1:%MBG("D",J)) ;***
 W %ENG S %XX=%MBG("X",J)-DL
 I $G(%TO)="DEL",'$D(%MBG("DELAS")) D DEL G:%TO'="PGUP" BEG G PGUP
 I %S["==",J=%FIRST,$O(^(SH))="" G RSM
 S %X000=%XX I %MBG("RGS",J)'="HH" X %POSIC X %XCL X:$D(%PRPL) %LIGHT W $J(%S,DL) ;***
 S $P(@(%REFH1_",SH)"),RZD,J)=%S
 I %MBG("O",J)'=%S!$D(%MBG("NEW",J))!(%MBG("O",J)="?")!(%MBG("O",J)="*")!($G(%TO)'="") S %PRNEW=1
 S %MBG("O",J)=%S
IBUD ;
 I %PRNEW,$D(%MBG("C",J)),%MBG("C",J)'?.P S JOLD=J D  D:$G(%MBG("TO",J))="PL" PL G:$G(%MBG("TO",J))'="P" SET D PS G SET ;G BEG
 .I %OPT=1 D GET^%VIDEO("OLD",0,1,79,VGR0-1,2)
 .X %MBG("C",J) F J=1:1 Q:'$D(%MBG("O",J))  I $G(%MBG("O",J))'?.P S $P(@(%REFH1_",SH)"),RZD,J)=%MBG("O",J)
 .I %OPT=1 D PUT^%VIDEO("OLD",0,1,79,VGR0-1,2)
 .S J=JOLD
 .Q
SET ;
NAZAD S:$G(%TO)="END" %TO="UP"
 I $D(%TO),%TO="UP",J>%FIRST S J=J-1 G:'$D(%MBG("OU",J)) LGR G NAZAD
 ;I $G(%TO)'="",'$D(%MBG("NEW")) G:J=%FIRST RSM G LGR
 I $G(%TO)="UP" G:J=%FIRST RSM G LGR
INC S J=J+1
 I J>COLG G RSM
 I $D(%MBG("OU",J)) G INC
 G LGR
UP ;
 I %TO="UP",J>1 S J=J-1 G LGR
 I J>COLG G RSM
 I %TO="END" G RSM
PGUP ;
 I %TO="PGUP" G:SH'>1 ML:'$D(%L1MBG),END S SH=SH-1 K %MBG("TO") G BEG
 I %TO="PGDW" S SH=SH+1 K %MBG("TO") G BEG
 D CLOU G LOOP
CLOU F JJ=1:1:COLG I $G(%MBG("OU",JJ))'="IN" K %MBG("OU",JJ)
 Q
PL S GG=$G(@(%REFH1_",SH)")),I=0 ;
 D INIT
 S %YY=VGR0 D PG Q
RSM ;
 I $D(%MBG("RSM")) D @%MBG("RSM")
END Q
PS N %YY,J
 D CLEAR S %SAY=NPG_"++"_(VGR0-1)_","_(X1+2)_",EE"
 X %XMSG S %SAY=" cenr++"_(VGR0-1)_","_(X1+8)_",HH" X %XMSG
 F JJ=1:1:COLG D
 .S %SAY=%MBG("Z",JJ)_"++"_(JJ+VGR0)_","_(%MBG("X",JJ)+30)_",HH," X %XMSG
 .S %SAY=":++"_(JJ+VGR0)_","_(%MBG("X",JJ)+2)_",HH," X %XMSG
 S %YY=VGR0 D P S %YY=VGR0
 X %XCL Q
P N I,%S,%L1DS,J ;
 I $D(@(%REFH1_",SH)")) D PG
 ; S %SAY="PG-DW++"_(Y2-2)_",8,EE,I" X %XMSG S %SAY=" - d`ad cenr++"_(Y2-2)_",28,HH" X %XMSG
 ; S %SAY="PG-UP++"_(Y2-2)_",35,EE,I" X %XMSG S %SAY=" - mcew cenr++"_(Y2-2)_",53,HH" X %XMSG
 ; S %SAY="==,"_$S(%OPT=65:"<PF11>",1:"<ESC>")_"++"_(Y2-2)_",57,EE,I" X %XMSG S %SAY=" - meiq++"_(Y2-2)_",75,HH" X %XMSG
 ;I '$D(%MBG("DELAS")) S %SAY=" <CNTR>/U++"_(Y2-1)_",31,EE" X %XMSG S %SAY=" - lhal ++"_(Y2-1)_",48,HH" X %XMSG
 Q
PG N RKV,J,DL X %XCL
 F J=1:1:COLG S DL=$S(%MBG("RGS",J)="D":8,1:%MBG("D",J)) S %XX=%MBG("X",J)-DL S %YY=%MBG("Y",J) X %POSIC D
 .W:$D(%MBG("INV",J)) %CLI
 .S RKV=$P($G(^(SH)),RZD,J)
 .I %MBG("RGS",J)="HH" D  Q
 ..N %X1,%Y1,%X2,%Y2
 ..S %X1=%XX,%X2=%XX+DL-1,%Y1=%YY,%Y2=%Y1+STEP-1,%S=RKV S %L1WH="" D ^%L1WH K %L1WH,%S
 ..Q
 .S RKV=$E(RKV,1,DL)
 .W $S('$D(%MBG("DR",J)):$J(RKV,DL),1:$J(RKV,DL,%MBG("DR",J))) X %XCL
 Q
CLEAR ;
 N %XX,%YY,I
 F I=Y1:1:Y2-2 S %XX=X1,%YY=I X %POSIC W %chists
 D RBUA
 Q
ZAPR Q
ER ;
 W *7 S %SAY=" d`iby " X %XMSGN
 Q
INIT S:'$D(NPG) NPG=1,PG(1)=0 S RZD=$G(%MBG("RZD"),"\")
 S VGR0=$G(%MBG("VGR0"),1),VGR=$G(%MBG("VGR"),3)
 S Y1=VGR0,X1=$G(%MBG("LL2"),2),Y2=$G(%MBG("NGR"),24)
 S COLG=%MBG("COLG")
 S XX0=$G(%MBG("LR2"),70)+5,X2=XX0+1 S:XX0>79 XX0=79
 Q
RBUA ; INPUT X1,X2,Y1,Y2
 D ^%L1RBUA
 Q
DELAY I %TYPCRT="PC1" F %II=1:1:%DELAY
 Q
