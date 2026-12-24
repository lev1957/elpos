%L1MENU1 ; MENU GRAFI  [ 30.06.03 16:26 ] [ 15.06.00 12:33 PM ] [ 09/25/2000 10:53 AM ]
  ; INPUT  : MAC         - LOKAL NAME WITH MENU    @MAC@(0) - SHAPKA MENU
  ;         [%L1M1("VRT")]       - SMESHENIE OT BERXHEGO KRAIA  { 2 }
  ;         [%L1M1("DLST")]      - KOL-VO V STROKE              { 4 }
  ;         [%L1M1("KOL")]       - KOL-VO PUNKTOB MENU          { %L1M1("DLST")*3 }
  ;         [%L1M1("CEVA","F")]  - COLOR OF FON                 { %CL0 }
  ;         [%L1M1("CEVA","L")]  - COLOR OF LINIY               { %CV("WF") }
  ;         [%L1M1("CEVA","IN")] - COLOR IN KBADTAT             { %CV("WF")_%CV("BB") }
  ;         [%L1M1("CEVA","5")]  - COLOR IN TEKUSHI KBADTAT     { %CV("RF")_%CV("WB") }
  ;         [%L1M1("CEVA","K")]  - COLOR OF KBADRATA            { %CV("WF")_%CV("YB") }
  ;         [%L1M1("CEVA","N")]  - COLOR OF NUMBER              { %CV("RF")_%CV("GB") }
  ;         [%L1M1("CEVA","Z")]  - COLOR OF ZAGALOVKA           { %CV("GF")_%CV("WB") }
  ;          I '$D(%L1M1("CEVA",9)) X %chista
  ; OUTPUT : %L1M1("MIS")  - # PUNKTA MENU,  %I=%L1M1("MIS")+1
  ;          %L1M1("NAM")  - NAZVANIE PUNKTA MENU
  S %L1M1("CEVA",8)=0
N Q:$D(@MAC)<10
  N (%HBR,%ENG,%UPRCOD,%chista,%chists,%POSIC,%POSIC1,%OPT,%UPRCOD,%XCL,%XMSGV,%XMSG,%XMSGN,%CL0,%CLI,%CV,%CVET,%TYPCRT,%L1M1,MAC,@MAC,%I) ; RAZD)
  D ^%L1C K ^VRM2($J) W %HBR
INIT ;
  S MENU(90)=$S(%XMSG(0)>1:"EXIT",1:"d`ivi")
  S %L1M1("MIS")=0
  S %L1M1("VRT")=$G(%L1M1("VRT"),2) I %L1M1("VRT")<1 S %L1M1("VRT")=1
  S %L1M1("DLST")=$S('$D(%L1M1("DLST")):4,%L1M1("DLST")>7:8,%L1M1("DLST")>5:6,1:4)
  S %L1M1("KOL")=$G(%L1M1("KOL"),$ZP(@MAC@(""))) I %L1M1("KOL")>(%L1M1("DLST")*3) S %L1M1("KOL")=%L1M1("DLST")*3
  I %L1M1("KOL")>$ZP(@MAC@("")) S %L1M1("KOL")=$ZP(@MAC@(""))
  I %L1M1("VRT")+3+(%L1M1("KOL")-1+%L1M1("DLST")\%L1M1("DLST")*6)>23 S %L1M1("VRT")=20-(%L1M1("KOL")-1+%L1M1("DLST")\%L1M1("DLST")*6)
  S %LL=$S(%L1M1("DLST")=8:7,%L1M1("DLST")=6:9,1:15)
  S (MENU(0),%L1M1("MENU"))=$G(@MAC@(0),"")
  S I=%L1M1("CEVA",8)
  F  S I=$O(@MAC@(I)) Q:I>(%L1M1("KOL")+%L1M1("CEVA",8))!(I="")  D
  .;;S MENU(I-%L1M1("CEVA",8))=$S(%XMSG(0)'>1:$E(@MAC@(I),$L(@MAC@(I))-%LL+1,$L(@MAC@(I))),1:$E(@MAC@(I),1,%LL))
  .S MENU(I-%L1M1("CEVA",8))=@MAC@(I)
  S %L1M1("KOL")=$ZP(MENU(25))
  S %L1M1("CEVA",0)=$G(%L1M1("CEVA","F"),%CL0)
  S %L1M1("CEVA",1)=$G(%L1M1("CEVA","L"),%CV("WF")_%CV("BB"))
  S %L1M1("CEVA",2)=$G(%L1M1("CEVA","K"),%CV("WF")_%CV("YB"))
  S %L1M1("CEVA",3)=$G(%L1M1("CEVA","IN"),%CV("RF")_%CV("CB"))
  S %L1M1("CEVA",4)=%L1M1("CEVA",2)
  S %L1M1("CEVA",5)=$G(%L1M1("CEVA",5),%CV("RF")_%CV("WB"))
  S %L1M1("CEVA",6)=$G(%L1M1("CEVA","N"),$C(27,91)_"30;47m")
  S %L1M1("CEVA",7)=$G(%L1M1("CEVA","Z"),%CLI)
  I %TYPCRT["VT" F %I=0:1:7 S %L1M1("CEVA",%I)=""
  S V1=$C(179),KR=$C(197),UL=$C(218),UP=$C(191),V21=$C(209),V11=$C(193)
  S V12=$C(207),G1=$C(196),VV=$C(194),(%L1M1("RAZD"),RAZD)=$C(186)
  I %OPT=65 D
  .S V1=$C(124),KR=$C(110),UL=$C(108),UP=$C(107),V21=$C(119),V11=$C(118)
  .S V12=$C(118),G1=$C(113),VV=$C(119),(%L1M1("RAZD"),RAZD)=$C(124)
  D ^%L1MENUF G MI
T I $ZP(@MAC@(""))>13 D ^%L2MENU Q
  K @MAC@(1)
  S %L1M1("CEVA",8)=1 G N
MAIN ;
  D ^%L1MSGBR
  W *27,7,$C(27,91,63,50,53,108)
  W *27,7
  U $P:(NOECHO:NOWRAP) ; F  R *R:0 Q:R=-1
  R *%KOD S SYM=$C(%KOD) W *27,8
  I SYM'?1N K SYSY
  I SYM="^"!(%KOD=13) G END
  S ZB=$ZB R *R1:%WAIT G:R1=-1&(%TYPCRT["PC") ESC
  I R1>0 S ZB=$S(%KOD=0:0_R1,1:R1)
  R *R1:%WAIT I R1>0 S ZB=ZB_R1
  I $D(%UPRCOD(ZB)),"ESC,VVERX,VNIZ,PRAVO,LEVO"[%UPRCOD(ZB) G @%UPRCOD(ZB)
  I SYM?1N S SYSY=$G(SYSY)_SYM G:SYSY>%L1M1("KOL") MA S %L1M1("MIS")=SYSY D  D WR G POZIC
  .S LIN=%L1M1("VRT")+2+(SYSY-1\%L1M1("DLST")+1*6),%COL=SYSY#%L1M1("DLST") I SYSY=0 S LIN=LIN-6,%COL=1
  .S:'$G(%COL) %COL=%L1M1("DLST") S:%XMSG(0)'>1 %COL=$L(^VRM2($J,LIN),RAZD)-1\2-%COL+1 S %COL=%COL*2
  .I $L(SYSY)=2!(SYSY_0>%L1M1("KOL"))!(SYSY=0) K SYSY
MA W *7 K SYSY G MAIN
WR ;
  W *27,7 W:%CVET %L1M1("CEVA",3) W %L1M1("NAM") W %CL0 W *27,8
  Q
WRIN ;
  W *27,7 W *27,"[7m" W:%CVET %L1M1("CEVA",5)
  W %L1M1("NAM") W *27,"[0m" W *27,8
  Q
SET ;
  S %STR=$G(^VRM2($J,LIN)) S %L1M1("NAM")=$P(%STR,RAZD,%COL)
  Q
POZIC ;
  D SET
  S TUR=1 F I=1:1:%COL-1 S TUR=$F(%STR,RAZD,TUR)
  W *27,"["_LIN_";"_TUR_"H" D WRIN
  ;;N LIN1 S LIN1=LIN N LIN S LIN=LIN1+1 D SET W *27,"["_LIN_";"_TUR_"H" D WRIN
  Q:$G(%L1M1("Q"))="Q"  G MAIN
  Q
MISP ;
  I %L1M1("MIS")>%L1M1("KOL") W *7 G MAIN
  I %L1M1("MIS")=0 S LIN=%L1M1("VRT")+2,%COL=2 D WR G POZIC
  D WR
MI S:$G(%L1M1("FL"))="PR" %L1M1("MIS")=$S(%XMSG(0)'>1:%L1M1("MIS")-1,1:%L1M1("MIS")+1)
  S:$G(%L1M1("FL"))="LE" %L1M1("MIS")=$S(%XMSG(0)'>1:%L1M1("MIS")+1,1:%L1M1("MIS")-1)
  K %L1M1("FL") I %L1M1("MIS")=0 S LIN=%L1M1("VRT")+2,%COL=2 G POZIC
  S LIN=%L1M1("VRT")+2+(%L1M1("MIS")-1\%L1M1("DLST")+1*6),%COL=%L1M1("MIS")#%L1M1("DLST")
  S:'%COL %COL=%L1M1("DLST") S:%XMSG(0)'>1 %COL=$L(^VRM2($J,LIN),RAZD)-1\2-%COL+1 S %COL=%COL*2
  G POZIC
VVERX ;
  I %L1M1("MIS")=0 W *7 G MAIN
  S %L1M1("MIS")=%L1M1("MIS")-%L1M1("DLST") I %L1M1("MIS")<0 S %L1M1("MIS")=0 G MISP
  S LSTR=$L(%STR,RAZD)-1/2
  I LSTR<%L1M1("DLST") S %L1M1("MIS")=%L1M1("MIS")+(%L1M1("DLST")-LSTR\2)
  G MISP
VNIZ ;
  I %L1M1("MIS")=0 S %L1M1("MIS")=1 G MISP
  I '$D(^VRM2($J,%L1M1("MIS")+%L1M1("DLST")-1\%L1M1("DLST")*6+%L1M1("VRT")+8)) W *7 G MAIN
  S %L1M1("MIS")=%L1M1("MIS")+%L1M1("DLST")
  S LIN=LIN+6 D SET S LSTR=$L(%STR,RAZD)-1/2 S LIN=LIN-6 D SET
  S %L1M1("MIS")=%L1M1("MIS")-(%L1M1("DLST")-LSTR\2)
  I %L1M1("MIS")<(%L1M1("DLST")*(LIN-%L1M1("VRT")-2/6)+1) S %L1M1("MIS")=%L1M1("DLST")*(LIN-%L1M1("VRT")-2/6)+1
  S:%L1M1("MIS")>%L1M1("KOL") %L1M1("MIS")=%L1M1("KOL") G MISP
PRAVO ;
  I %L1M1("MIS")=0 S %L1M1("MIS")=$S(%XMSG(0)'>1:1,1:%L1M1("KOL")) G MISP
  S:%XMSG(0)'>1 %L1M1("MIS")=%L1M1("MIS")-1
  S:%XMSG(0)>1 %L1M1("MIS")=%L1M1("MIS")+1
  G MISP
LEVO ;
  I %L1M1("MIS")=0 S %L1M1("MIS")=$S(%XMSG(0)'>1:%L1M1("KOL"),1:1) G MISP
  I %XMSG(0)'>1 S %L1M1("MIS")=%L1M1("MIS")+1 I %L1M1("MIS")>%L1M1("KOL") W *7 S %L1M1("MIS")=%L1M1("KOL")
  I %XMSG(0)>1 S %L1M1("MIS")=%L1M1("MIS")-1
  G MISP
ESC S %L1M1("NAM")="",%L1M1("MIS")=0,%I=1
END ;
  ; I '$D(%L1M1("CEVA",9)) X %chista
  S %I=%L1M1("MIS")+1
  I $D(%ECHO) U $P:(ECHO:WRAP)
  W *27,"[24;1H" W *27,"[0J",$C(27,91,63,50,53,104) I %TYPCRT["VT" W *27,"(B"
  K ^VRM2($J)
  Q
