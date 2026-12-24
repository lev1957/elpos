%L1RGR1 ; HELP FOR ^RR,^GR ; SHEER ; 08.08.93      [ 10.12.09 06:57 ] [ 28.09.05 09:12 ] [ 18.05.04 09:41 ]
  ;**********************************************;
  ; INPUT: ^L1ADR($J,
  ; OUTPUT : %NAM
  ;************************************************
  N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%NAM,%L1RM,%L1GM) D ^%L1C
  S NAME=$G(NAME),%NAM=""
  N $ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":ER^%L1RGR1"
  K ^VRM($J) D PG
  S PAGE=1 D READ
0 D P ; HAZAGA
  S LIN=1,COL=1 S %NAM=$P(LIN(1),";"),$Y=1,$X=1 W *27,"[3;1H" D WRIN
MAIN K %HBRY ;
  U $P:(NOECHO:NOWRAP:ESCAPE)
  W *27,7 W *27,"[23;1H" W *27,"[2K" W !,NAME," ( ^ - EXIT ) : "
  K PRPRAVO,PRVNIZ,PRLEVO,PRPRAVO
RD  R *KOD S ZB="",ZB0=$ZB
  F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
  I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
  S SYM=$C(KOD) W *27,8
  I SYM="^"!(SYM=$C(25)) G ESC
  ;
  I KOD=13 G:'$D(%L1RM)&'$D(%L1GM) END
  I KOD=13,$D(%L1GM("VIEW")) D  G END
  .S MAC=%NAM
  .S:$E(%NAM)'="^" MAC="^"_%NAM N %NAM S USTR=0 X %chista D ^%S1GLPC
  I KOD=13,$D(%L1RM("VIEW")) D  G END
  .S USTR=0 X %chista S %RNAME=%NAM N %NAM D M1^%L1RV
  I KOD=13 D
  .S %LAB=""
  .S %GET=" "_%NAM_": EDIT - 1, VIEW - 2,"_$S($D(%L1RM):" DO - 3 ,",1:"")_" DELETE - 0 #1"
  .D NE^%L1GET S GLO=%NAM I %TO="END"!(%S'=1&(%S'=2)&(%S'=0)&(%S'=3)) S %LAB="PROG" Q
  .I %S=3 D  Q
  ..N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%NAM) D ^%L1C X %chista U $P:(ECHO:WRAP:WIDTH=80) D @("^"_%NAM) S %GET="<>" D N^%L1GET
  .S KOD=$S(%S=1:$S($D(%L1RM):18,1:7),%S=2:22,%S=0:4) S %LAB="RO"
  ;
  I $L(ZB),$D(%UPRCOD(ZB)),"ESC,TAB,VVERX,VNIZ,PRAVO,LEVO,PGUP,PGDN"[%UPRCOD(ZB) G @%UPRCOD(ZB)
  I $L(ZB)>3,'$D(%UPRCOD(ZB)) G MAIN
  ;
RO I $D(%L1RM),KOD<32 D  S GLO=%NAM G PROG
  .N (%UPRCOD,%XMSG,%XMSGN,%XMSGV,LIN,KOD,%NAM) D ^%L1C
  .I KOD=22 S %RNAME=%NAM N %NAM D M1^%L1RV Q  ; ----- VIEW PROG
  .I KOD=18 D ^%L1ED Q  ;    ----- EDIT
  .I KOD=4 D  Q:'YES  S %NAMF=$TR(%NAM,"%","_")_".m" O %NAMF C %NAMF:delete K ^L1ADR($J,%NAM) D PG Q  ;---- DELETE
  ..W *27,7 S %Q("Z")=" ARE YOU SHURE ?",%Q("U")="N",%Q("X")=1,%Q("Y")=23 D ^%S1ASK W *27,8
  ;
  I $D(%L1GM),KOD<32 D  S GLO=%NAM G PROG
  .N (%UPRCOD,%XMSG,%XMSGN,%XMSGV,LIN,KOD,%NAM) D ^%L1C
  .I KOD=22 S %S=%NAM N %NAM S USTR=0 X %chista D M0^%S1GL Q  ;--- VIEW
  .I KOD=7 S MAC="^"_%NAM N %NAM X %chista D KOD^%S3GLKR Q  ;--- EDIT
  .I KOD=4 D  Q:'YES  K @%NAM K ^L1ADR($J,%NAM) D PG Q   ; DELETE
  ..W *27,7 S %Q("Z")=" ARE YOU SHURE ?",%Q("U")="N",%Q("X")=1,%Q("Y")=23 D ^%S1ASK W *27,8
  ;
  D WR W *27,"[24;1H",*27,"[2K" W NAME," : "_SYM
  U $P:(WRAP:ECHO) R GLO W *27,"[2K" U $P:(NOECHO:NOWRAP)
  S GLO=SYM_GLO,YES=0
PROG S PROG="" ; --- FIND PROG
  F %SHP=1:1 S PROG=$O(^L1ADR($J,PROG)) Q:PROG=""  I PROG=GLO!(PROG]GLO) D POZIC Q
  D:PROG="" Q S YES=0 G MAIN
  Q
Q ;
  S I=I-1,PROG=$O(^L1ADR($J,PROG),-1)
POZIC ;
  S YES=1,PAGE=%SHP-1\160+1 D READ,P S LIN=%SHP-1#20+1,COL=%SHP-1#160\20+1,%NAM=PROG S:LIN=0 LIN=20 S ($Y,%YY)=(LIN+1),($X,%XX)=(COL-1*10) X %POSIC D WRIN
  Q
WR ;
  W *27,7 W $E(%NAM,1,8) W *27,8
  Q
WRIN ;
  W *27,7 W %CLI W $E(%NAM,1,8) W *27,"[0m"
  S %SAY=$S($L(%NAM)>8:%NAM,1:"") X %XMSGN W *27,8
  ; --- W *27,7 W *27,"[7m" W $E(%NAM,1,8) W *27,"[0m" W *27,8
  Q
SET ;
  S %NAM=$P($G(LIN(LIN)),";",COL)
  Q
VVERX ;
  D WR S LIN=LIN-1 D SET I LIN=0 S PRVVERX="" D  W *27,"["_LIN_"B",*27,"[A" G:'$D(PRLEVO) LEVO K PRLEVO,PRVVERX D WRIN G MAIN
  .F LIN=20:-1:1 D SET Q:%NAM'=""
  W *27,"[A" D WRIN
  G MAIN
VNIZ ;
  D WR S LIN=LIN+1 D SET I %NAM="" S PRVNIZ="" W *27,"["_(LIN-1)_"A" S LIN=1 D SET W *27,"[B" G:'$D(PRPRAVO) PRAVO K PRPRAVO,PRVNIZ D WRIN G MAIN
  W *27,"[B" D WRIN
  G MAIN
PRAVO ;
  D WR S COL=COL+1 D SET I %NAM="" W *27,"["_(LIN+2)_";1H" S COL=1 D SET S:'$D(LIN(LIN+1))&(PAGE=PAGES) PAGE=PAGES-1 G:'$D(LIN(LIN+1)) PGDN S PRPRAVO="" G:'$D(PRVNIZ) VNIZ K PRPRAVO,PRVNIZ D WRIN G MAIN
  W:COL>1 *27,"[10C" D WRIN
  G MAIN
LEVO ;
  D WR S COL=COL-1 D SET I %NAM="" D  W *27,"["_(LIN+2)_";"_(COL-1*10+1)_"H" G:'$D(LIN(LIN-1))&(PAGE>1) PGUP S PRLEVO="" G:'$D(PRVVERX) VVERX K PRVVERX,PRLEVO D WRIN G MAIN
  .F COL=8:-1:1 D SET Q:%NAM'=""
  W *27,"[10D" D WRIN
  G MAIN
TAB ;
  D WR S COL=COL+1 D SET I %NAM="" W *27,"["_(LIN+2)_";1H" S COL=1 D SET
  W:COL>1 *27,"[10C" D WRIN
  G MAIN
PGUP ;
  I PAGE=1 W *7 G MAIN
  S PAGE=PAGE-1 D READ X %chista G 0
PGDN ;
  I PAGE=PAGES W *7 G MAIN
  S PAGE=PAGE+1 D READ X %chista G 0
READ ;
  F LIN=1:1:20 S LIN(LIN)=$G(^VRM($J,PAGE,LIN))
  Q
ESC S %NAM="" ;
END ;
  W *27,"[23;1H" W *27,"[0J",$C(27,91,63,50,53,104)
  K ^VRM($J) Q
DIR ; --- S %FN="B",%DEV=51,NAME="GLOBAL" ;
  N %S,%C,%RC U 0 S %GET=" CREATE  CATALOG - 99 ? " D NE^%L1GET G:%S'=99 END
  K ^L1ADR($J) O %FN:(REWIND:READONLY) U %FN
  I NAME["ROU" F I=1:1 R STR Q:$ZC  I STR=""!(I=2) S ZB=$ZB R STR Q:$ZC!(STR="")  S ^L1ADR($J,STR)=ZB
  I NAME["GLO" F I=1:1 R STR Q:$ZC!(STR="**")  S ZV=0 D  Q:STR="**"
  .I I=2 S ZB=$ZB R STR Q:STR="**"  S ZV=2
  .I STR="*" F ZV=1:1 S ZB=$ZB R STR Q:STR'="*"
  .Q:STR="**"
  .S:ZV>1 ^L1ADR($J,$P($P(STR,"("),"^",2))=ZB
  C %DEV
  S %FNN=$P(%FN,".")_"."_$E($P(%FN,".",2),1,2)_"#"
  O %FNN:WRITE U %DEV S IND="" F  S IND=$O(^L1ADR($J,IND)) Q:IND=""  W ^L1ADR($J,IND)_"|"_IND,!
  C %DEV Q
P U $P:(NOECHO:NOWRAP)
 X %chista
 I '$D(%L1RM),'$D(%L1GM) W *27,"[1;1H" W "UCI : ",$$ZU($ZG) I '$D(%L1RM) W:NAME'="" ?31,"RESTORE ",NAME W ?60 D ^%D W "   " D ^%T W !
 I $D(%L1RM)!$D(%L1GM) S %SAY=" ["_$$ZU($ZG)_"]  VIEW - <CTRL>V, EDIT - <CTRL>"_$S($D(%L1RM):"R",1:"G")_", DELETE - <CTRL>D, EXIT - <CTRL>Y " X %XMSGV W !
 F LIN=1:1:20 W ! D
  .F COL=1:1:8 S PIC=$E($P($G(LIN(LIN)),";",COL),1,8) W PIC_$J("",10-$L(PIC))
  Q
PG K ^VRM($J) N PAGE,%NAM,%NAM1 S %NAM=""
  F PAGE=1:1 D  Q:%NAM=""
  .F I=1:1:8 D  Q:%NAM=""
  ..F LIN=1:1:20 S %NAM=$O(^L1ADR($J,%NAM)) Q:%NAM=""  S ^VRM($J,PAGE,LIN)=$G(^VRM($J,PAGE,LIN))_%NAM_";"
  S PAGES=PAGE
  Q
ER ;
  S $ZT="S zr=$R X ^ZT ZG "_$ZL_":ER^%L1RGR1"
  S %SAY=$ZS X %XMSGV(1) I $D(GLO) G PROG
  I $D(%NAM) S GLO=%NAM G PROG
  G 0
ZU(ZG) ;
 Q $$FUNC^%UCASE($P(ZG,"/",$L(ZG,"/")))
