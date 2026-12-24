%L1RGR2 ; HELP FOR LIST ; SHEER ; 18.05.94 [ 05/23/94  2:49 PM ]
  S %NAM="" K LIN,^VRM($J),^LIST($J) D ^%L1C
  F PAGE=1:1 D  Q:%NAM=""
  .F I=1:1:8 D  Q:%NAM=""
  ..F LIN=1:1:20 S %NAM=$O(^L1ADR($J,%NAM)) Q:%NAM=""  S ^VRM($J,PAGE,LIN)=$G(^VRM($J,PAGE,LIN))_%NAM_";" I PAGE=1 S LIN(LIN)=$G(LIN(LIN))_%NAM_";"
  S PAGES=PAGE,PAGE=1
0 X %chista W *27,"[1;1H" W "UCI : ",$$^%L1ZU(0),?31,$G(NAME)," LIST" W ?60 D ^%D W "   " D ^%T W !
F F LIN=1:1:20 W ! D  ; :%TYPCRT="PC" ! D  W:%TYPCRT["VT" !
  .F COL=1:1:8 S PIC=$E($P($G(LIN(LIN)),";",COL),1,8) Q:PIC=""  D
  ..W:$D(^LIST($J,PIC)) *27,"[7m" W PIC W:$D(^LIST($J,PIC)) *27,"[0m" W $J("",10-$L(PIC))
  Q:$G(YES)
  S LIN=1,COL=1 S %NAM=$P(LIN(1),";"),$Y=1,$X=1 W *27,"[3;1H" W *27,7 ; D WRIN
MAIN ;
  F  R *R:0 Q:R=-1
  W *27,7 ; W *27,"[23;1H" W *27,"[2K" W !,"NAME : " W *27,8 ;,$C(27,91,63,50,53,108)
  ; R *KOD S SYM=$C(KOD) W *27,8
1 F  D RGR R *KOD:0 Q:KOD'=-1  ; D 2^RGR2
  S SYM=$C(KOD) W *27,8
  I SYM="^" S %NAM="" G END
  I KOD=13 G LIST
  ;I $ZB=4379 G VVERX
  ;I $ZB=4635 G VNIZ
  ;I $ZB=4891 G PRAVO
  ;I $ZB=5147 G LEVO
  ; S ZB=$ZB R *R1:0 I R1>0 S ZB=0_R1
  S ZB=$ZB R *R1:0 I R1>0 S ZB=$S(ZB=0:0_R1,1:R1)
  R *R1:0 I R1>0 S ZB=ZB_R1
  ; O 9 U 9 W ZB R R C 9
  I $D(%UPRCOD(ZB)),"TAB,VVERX,VNIZ,PRAVO,LEVO,PGUP,PGDN,ESC,END"[%UPRCOD(ZB) G @%UPRCOD(ZB)
  ; D WR W *27,"[24;1H",*27,"[2K" W NAME," : "_SYM U $P:(ECHO:WRAP) R GLO W *27,"[2K"
  S %GET="NAME : ++24,1,EE#"_SYM_"++8,E,I",%BE="E" D ^%L1GET I %TO="END"!(%S="") W *27,8 G MAIN
  S GLO=%S,YES=0 ; S GLO=SYM_GLO,YES=0
PROG S PROG=""
  F I=1:1 S PROG=$O(^L1ADR($J,PROG)) Q:PROG=""  I PROG=GLO!(PROG]GLO) D POZIC Q
  D:PROG="" Q S YES=0 G MAIN
  Q
Q ;
  S I=I-1,PROG=$ZPR(^L1ADR($J,PROG))
POZIC ;
  S YES=1,PAGE=I-1\160+1 D READ,0 S LIN=I-1#20+1,COL=I-1#160\20+1,%NAM=PROG S:LIN=0 LIN=20 W *27,"["_(LIN+2)_";"_(COL-1*10+1)_"H" D WRIN
  Q
WR ;
  ; W *27,7 W $E(%NAM,1,8) W *27,8
  Q
WRIN ;
  ; W *27,7 W *27,"[7m" W $E(%NAM,1) W *27,"[0m" W *27,8
  ; S %SAY=$S($L(%NAM)>8:%NAM,1:"") X %XMSGN W *27,8
  ; --- W *27,7 W *27,"[7m" W $E(%NAM,1,8) W *27,"[0m" W *27,8
  Q
SET ;
  S %NAM=$P($G(LIN(LIN)),";",COL)
  Q
VVERX ;
  D WR S LIN=LIN-1 D SET I LIN=0 D  W *27,"["_(LIN-1)_"B" G LEVO
  .F LIN=20:-1:1 D SET Q:%NAM'=""
  W *27,"[A" D WRIN
  G MAIN
VNIZ D WR;
BN S LIN=LIN+1 D SET I %NAM="" W *27,"["_(LIN-2)_"A" S LIN=1 G PRAVO ; SET
  W *27,"[B" D WRIN
  G MAIN
PRAVO ;
  D WR S COL=COL+1 D SET I %NAM="" W *27,"["_(LIN+2)_";1H" S COL=1 D SET
  W:COL>1 *27,"[10C" D WRIN
  G MAIN
LEVO ;
  D WR S COL=COL-1 D SET I %NAM="" D  W *27,"["_(LIN+2)_";"_(COL-1*10+1)_"H" D WRIN G MAIN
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
ESC ;
END ;
  U $P:(ECHO:WRAP) W *27,"[23;1H" W *27,"[0J",$C(27,91,63,50,53,104)
  Q
LIST ;
  I '$D(^LIST($J,%NAM)) S ^LIST($J,%NAM)="" D IN G BN
  I $D(^LIST($J,%NAM)) K ^LIST($J,%NAM) D WR1 G BN
IN ;
  W *27,7 W *27,"[7m" W $E(%NAM,1,8) W *27,"[0m" W *27,8
  Q
WR1 ;
  W *27,7 W $E(%NAM,1,8) W *27,8
  Q
RGR ;
  ; W *27,7,$J("",9),*27,8 W *27,7,%NAM,*27,8
  W *27,7,$J("",9),*27,8 S F=20000 D FOR
  W *27,7,%NAM,*27,8 D:$D(^LIST($J,%NAM)) IN S F=20000 D FOR
  Q
FOR ;
  F I=1:1:F
