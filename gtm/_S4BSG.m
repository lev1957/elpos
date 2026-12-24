%S4BSG ;                                                                               [ 24.10.06 07:58 ] [ 26.10.05 18:27 ] [ 18.05.04 09:46 ]
 ; INPUT: ^S4B($P,
 ;        %S4B("SHP") - HEADER CODE
 ;        %S4B("TXT") - TOP MESSAGE
 ;        %S4B("TXT1") - BOTTOM MESSAGE
 ;        %S4B("RG",...) - REG-R
 ;        %S4B("SUM",...)="" - SUM
 ;        %S4B("FORM",...)="" - FORMULA
 ;        %S4B("VGR") - TOP SCREEN MARGIN
 ;        %S4B("NGR") - BOTTOM SCREEN MARGIN
 ;        %S4B("LEFT") - LEFT MARGIN
 ;        %S4B("LAB") - LINE NUMBER (%TIP="G")
 ;        %S4B("PRINT") - ASK FOR PRINT
 ;        %S4B("VIEW") - VIEW ONLY
 ;        %S4B("IND") - LINE INDEX ON(=1) OR OFF (=0)
 ;        %S4B("LINE1") - LINE INPUT
 ;        %S4B("NEWST") - NEW LINE INPUT POSSIBLE
 ;        %ST - COUNTER OF LINES IN FILE
 ;        %STR - COUNTER OF LINES IN SCREEN
 ;        %SCH - COUNTER OF GRAF
 ;----------------------------------------------------------------
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%S4B,%S4BO) D ^%L1C
 K %S4BO D INIT W %HBR
  G BEGROU
 ;-----------------------------------------------------------------
DELAY I %TYPCRT["VT" F X=1:1:200
 Q
BEGGR ;
 I %SCH'>%KOLR,%SCH'<1,MPOZ(%SCH)<80,%STR<25 S %XX=MPOZ(%SCH),%YY=%S4B("VGR1")+%STR-1 X %POSIC
 S %S=$P($G(^S4B($P,%ST)),%R,$$IX(%SCH))
 Q
PNS W %vverxe,"--LINE:",$J(%ST,3) S %OLDS=$G(^S4B($P,%ST)) ;;D BEGGR
 I $D(%S4B("INV")) W %CLI D STROKA(%ST,%STR)
 D BEGGR Q
STROKA(%ST,%STR) ;
 N %XX,%YY,A
 I '$D(%R) S %R="\" I $D(%S4B("RZD")) S %R=%S4B("RZD")
 S A=$G(^S4B($P,%ST))
 F JJ=1:1:%S4B("FIX") D
 .S %XX=MPOZ(JJ)-$L($P(A,%R,JJ))+1,%YY=%S4B("VGR1")+%STR-1 X %POSIC
 .W $TR($TR($P(A,%R,JJ),%TES1,%TES2),%TEN,%THB)
 F JJ=%S4B("FIX")+1:1:%KOLR D GRAFA(%ST,JJ,%STR)
 Q
GRAFA(I,J,%STR) ;
 N A S A=$G(^S4B($P,I))
 ;;S %XX=MPOZ(J)-$L($P(A,%R,$$IX(J)))+1
 S %XX=MPOZ(J)-MDLIN(J)+1
 S %YY=%S4B("VGR1")+%STR-1
 X %POSIC W $J($TR($TR($P(A,%R,$$IX(J)),%TES1,%TES2),%TEN,%THB),MDLIN(J))
 Q
NAZAD ;
 I %SCH>(%S4B("FIX")+1) S %SCH=%SCH-1 D PSK1 D BEGGR
 Q
VPERED ;
 I %SCH<%KOLR S %SCH=%SCH+1 D BEGGR
 Q
VVERX ;
 I $D(%S4B("NOEXP")),%ST'>1 Q
 S $P(^S4B($P,%ST),%R,$$IX(%SCH))=$TR(%S,%R,"/")
 I %ST'>1,$G(%S4B("FIX")) Q
 I %ST'>1 S %ST=0,%SCH=1 W *13,%chists D VSTAV G EV
 I $D(%S4B("INV")) X %XCL D STROKA(%ST,%STR)
 S %ST=%ST-1
 I %STR>1 S %STR=%STR-1 D PNS G EV
 I %STR'>1 S %STR=1 D P,PNS
EV ;;I $D(%S4B("INV")) W %CLI D STROKA(%ST,%STR)
 Q
VNIZ ;
 S:%SCH'>%KOLR $P(^S4B($P,%ST),%R,$$IX(%SCH))=$TR(%S,%R,"/")
 I '$D(^S4B($P,%ST+1)) Q:'$D(%S4B("NEWST"))  S ^S4B($P,%ST+1)=%R,%SCH=$G(%S4B("FIX"))+1
 I $D(%S4B("INV")) X %XCL D STROKA(%ST,%STR),BEGGR
 S %ST=%ST+1
 I %STR<(%S4B("RSTR")-1) S %STR=%STR+1 D:$D(%S4B("INV"))  D PNS Q
 .;;W %CLI D STROKA(%ST,%STR)
 I %STR'<(%S4B("RSTR")-1) D
 .S %XX=0,%YY=%S4B("VGR1") X %POSIC W %chists
 .D BEGGR W ! D PNS ;;W:$D(%S4B("INV")) %CLI
 .D STROKA(%ST,%STR)
 Q
VVERXE ;
 I %ST>%STR S %ST=%ST-%STR+1,%STR=1,%SCH=$G(%S4B("FIX"))+1 D PNS Q
 I %ST'>%STR  S %STR=%STR-%ST+1,%ST=1,%SCH=%S4B("FIX")+1 D PNS
 Q
HELP D
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 .X "ZL %S4BSGH K ^TMPS111($J) N I F I=2:1 Q:$T(+I)=""""  S ^TMPS111($J,I)=$T(+I)" S %S2V("LEFT")=1 X %chista W %CV("YF") D ^%S2VIEW
 D VIEW
 Q
 ;-
VIZ ;
 I '$D(%LS) S %LS=8 N %BE
 S %ZMSF="",%FLL=1,%ZMSL="="
 S %S=$P($G(^S4B($P,%ST)),%R,$$IX(%SCH))
 I $G(MDLIN(%SCH))=1 S %GET(1)=""
 I $G(%S4B("RG",%SCH))="H" S $Y=%YY,$X=%XX S:%C>95&(%C<123) %BE="E" D ^%L1ZMS G ENDCYC
 S %XX=MPOZ(%SCH)-MDLIN(%SCH)+1 X %POSIC S %S=$C(%C) D ^%ZMSL
ENDCYC I $D(MDLIN(%SCH,2)) I ($L(%S)<%LS)&(MDLIN(%SCH,2)=1) W *7,%vverxe,"***FORMAT*** !" D BEGGR S %FL=0 G VIZ
 S $P(^S4B($P,%ST),%R,$$IX(%SCH))=$TR(%S,%R,"/")
 Q
 ;------------------------- BEGIN OF ROUTINE -----------------------------
BEGROU ;
 ;;I $D(%S4B("VIEW")),$D(%S4B("SUM")) D SUM
 N %BEG
 S %PRFIN=0,%BEG=1 K CIST D VIEW
CVV ;
 I $D(%S4B("CMD1")) X %S4B("CMD1")
 K %TO S %S=$P($G(^S4B($P,%ST)),%R,$$IX(%SCH)) D BEGGR
OBRVV ;
 S %D=0
 I $$HZGTOUCH^%L2MOUSE,'$$KB^%L2MOUSE,'$D(%L1NMB("NO")) S %ZMSF="" W *27,7 S %C=$$^%L1NMB("") W *27,8 S:%C="ENTER" %C="" S:$L(%C)<2 %C=$A(%C) G:%C?1N.N ENTER G:%C'?1U.E CVV G:$T(@%C)="" CVV D @%C G CVV
 R *%C
 G:%TYPCRT="PC" 27
 S ZB="",ZB0=$ZB ;-- VT
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
 I $D(%UPRCOD(ZB)),$A($E(ZB0))=27,$T(@%UPRCOD(ZB))'="" D @%UPRCOD(ZB) G CVV ;OBRVV
 I $A($E(ZB0))=27 K ZB0 D ESC G OBRVV
 I $L($ZB)>3,$D(%UPRCOD($ZB))#2,$T(@%UPRCOD($ZB))'="" K %FLL D @%UPRCOD($ZB) G CVV ;OBRVV
 ;
27 I %C=27 D  I %C1<0 D TABN G OBRVV
 .R *%C1:0 D DELAY
 ;
 I %C=27 D  I C,$D(%UPRCOD(C)),$T(@%UPRCOD(C))'="" K %FLL G:$G(%UPRCOD(C))="LEVO"&('$D(%S4B("VIEW"))&($G(MDLIN(%SCH))>1)) LABTAB D @%UPRCOD(C) G CVV ;OBRVV
 .S C="" D DELAY R:'$D(%FLL) *%C2:%WAIT S:%C2>0 C=%C1_%C2
 .R:'$D(%FLL) *%C3:%WAIT S:%C3>0 C=C_%C3
 .R:'$D(%FLL) *%C4:%WAIT S:%C4>0 C=C_%C4
 ;
ENTER I %C=13,$$IX(%SCH+1)'<%SGR,$D(%S4B("LINE1")) D VNIZ,HOME G OBRVV
 I %C=13 S:$D(%S4B("LINE1")) %C=9 I %C=13 D PSK2 G CVV
LABTAB I %C=9 G:$$IX(%SCH+1)'<%SGR CVV S %SCH=%SCH+1 D PSK1 I %SCH'>%KOLR G CVV
 I %C=9,%SCH>(%S4B("FIX")+1) S %FGR=%FGR+1 D VIEW G CVV
 I %C=8!(%C=127),'$D(%S4B("VIEW")) G M
 I %C=25!(%C=61) S %PRFIN=1 G ENDOBR
 I %C=1 D DELCOL G CVV
 I %C>31,%C<127,'$D(%S4B("VIEW")) G M
 I %C=%DEL,'$D(%S4B("VIEW")) S %S=$E(%S,2,255),%FL=1 G M2
 I %C=15 D NAZAD G ENDOBR
 ;
 I %C=0,$L($ZB),$D(%UPRCOD($ZB)) G:$ZB=5147&'$D(%S4B("VIEW")) M I $T(@%UPRCOD($ZB))'="" S %B=$ZB D @%UPRCOD(%B) G:$G(%PRFIN) ENDOBR G CVV
 I %C=0 D DELAY R *%C1:0 D DELAY R *%C2:0 I %C1>0 S %D="0"_%C1 G:'$D(%UPRCOD(%D)) CVV D:$T(@%UPRCOD(%D))'="" @%UPRCOD(%D) G CVV
 I %C=30 D LNAZAD G CVV ;-- CTRL+^
 I %C=14 D LVPERED G CVV ;---- CTRL+N
 ;;I %C=16 S RAZD=%R D PEREST G CVV ;CTRL+P
 ;;I %C=20 F I=1:1:%S4B("RSTR")-%STR Q:'$D(^S4B($P,%ST+I))  ;  W %vniz ; CTRL+T
 ;;I  S %STR=%STR+I-'$D(^S4B($P,%ST+I)),%ST=%ST+I-'$D(^S4B($P,%ST+I)),%SCH=%S4B("FIX")+1 D PNS G CVV ;          *** ‚ˆ‡ Š.
 I %C=20 D POP G CVV
 I %C=21!(%C=22),'$D(%S4B("VIEW")) D VSTAV:%C=22,UDAL:%C=21 G CVV ;CTRL+U,CTRL+V
 I %C=24 D  G CVV
 .W *27,7 N %XXZMS,%YYZMS S %XXZMS=%XX,%YYZMS=%YY
 .D ^%L1CLC
 .S:$D(%L1CLC("F"))&'$D(%S4B("VIEW")) %S=%L1CLC
 .W *27,8 S %XX=%XXZMS,%YY=%YYZMS X %POSIC S $X=%XX,$Y=%YY
 I %C=26 D SAVE G CVV ;--- CTRL+Z
 I %C=18,'$D(%S4B("VIEW")) D REST G CVV ;CTRL+R
 ;;I %C=126 D HELP G CVV ;CTRL+F1
 I %C'>31 D  G CVV
 .I $D(%UPRCOD(%C)),$T(@%UPRCOD(%C))'="" D @%UPRCOD(%C)
 G CVV
 ;
TAB S %C=9 G LABTAB
TABN ;
 I %SCH>(%S4B("FIX")+1) D NAZAD Q
 I %FGR>(%S4B("FIX")+1) S %FGR=%FGR-1,%SCH=%S4B("FIX")+1 D PSK1 D VIEW Q
 Q
LEVO Q:$$IX(%SCH+1)'<%SGR  S %SCH=%SCH+1 D PSK1 I %SCH'>%KOLR Q
 I %SCH>(%S4B("FIX")+1) S %FGR=%FGR+1 D VIEW
 Q
PRAVO Q:$$IX(%SCH+1)'>(%S4B("FIX")+1)  I %SCH>1 S %SCH=%SCH-1 D PSK1 I %SCH'>%KOLR Q
 I %SCH'>1 S %FGR=%FGR-1 D VIEW
 Q
 ;
M S %FLL=1,%I=1
 I %C>31&(%C<127) S %A=$C(%C)
M2 S %LS=$S($D(MDLIN(%SCH)):MDLIN(%SCH),1:255)
 K CIST S:$D(MSIMB(%SCH))#10 CIST=MSIMB(%SCH)
 I $G(%C)=27,$G(%C1)=91,$G(%C2)=68,$G(MDLIN(%SCH))=1 S %TO="TAB" G ENDOBR
 I $G(%C)=27,$G(%C1)=91,$G(%C2)=67,$G(MDLIN(%SCH))=1 S %TO="TABN" G ENDOBR
 D VIZ
ENDOBR I %PRFIN G END
 I $G(%TO)="UP" D VVERX G CVV
 I %TO="END" G ESC
 ;;I $G(%TO)="END" D  I %TO="END" G END
 .I $D(%S4B("LINE1")),'$D(%S4B("VIEW")),%SCH>(%S4B("FIX")+1) S %TO="TABN"
 I $G(%TO)="DW" D VNIZ G CVV
 I $G(%TO)="PGUP" D LNAZAD G CVV
 I $G(%TO)="PGDW" D LVPERED G CVV
 I $G(%TO)="TABN"!($G(%TO)="RIGHT"&$D(%S4B("VIEW"))) D TABN G CVV
 I $G(%TO)="TAB"!($G(%TO)="LEFT"&$D(%S4B("VIEW")))!($G(%TO)=""&$D(%S4B("LINE1"))) S %TO="",%C=9 G LABTAB
 I $G(%TO)?1A.E,$T(@%TO)'="" D @%TO G CVV
 I $D(%TO),%TO="" D PSK2 G CVV
 G CVV
ESC ;
 G TABN
 ;;
 I $D(%S4B("LINE1")),'$D(%S4B("VIEW")),%SCH>(%S4B("FIX")+1) S %C=15,%TO="TABN",%SCH=%SCH+1 G LABTAB
 S %PRFIN=1 ;
END ;
 I $$HZGTOUCH^%L2MOUSE,$D(screen)!$D(^P1VIDEO($$POS^%L2MOUSE)),$D(%L1NMB("X0")) X %chista D PUT^%VIDEO("screen",%L1NMB("X0"),%L1NMB("Y0"),%L1NMB("X2"),%L1NMB("Y2"),2)
 U 0 W $C(27,91),"1;25r" I %TYPCRT'="PC" S %XX=1,%YY=23 X %POSIC W !
 I $D(%S4B("PRINT")) S %GET="99 - qitcdl, 97 - EXCEL-l uaew oikdl" D N^%L1GET D PRINT:%S=99,EXCEL:%S=97
 S %S4BO("ST")=%ST,%S4BO("SCH")=%SCH,%S4BO("STR")=%STR
 K %S4B X %XCL
 Q  ;
 ;-
HOME S %FGR=%S4B("FIX")+1,%SCH=%FGR D VIEW
 S %S=$P($G(^S4B($P,%ST)),%R,$$IX(%SCH))
 Q
ENDS ;
 S %FGR=%SGR-%KOLR+%S4B("FIX"),%SCH=%S4B("FIX")+1 D VIEW Q
 Q
PGUP D LNAZAD Q
PGDW ;
PGDN D LVPERED Q
MET I $D(%S4B("MET")) X %S4B("MET")
 Q
F1 ;
CHISTS I $D(%S4B("F1")) X %S4B("F1") Q
 S $P(^S4B($P,%ST),%R,$$IX(%SCH))="" D GRAFA(%ST,%SCH,%STR)
 Q
F2 ;
CHISTE I $D(%S4B("F2")) X %S4B("F2") Q
 Q
 ;;F3 ;
 ;;SBROS I $D(%S4B("F3")) X %S4B("F3") Q
F4 ;
IND I $D(%S4B("F4")) X %S4B("F4") Q
 Q
INS D VSTAVS Q
F5 ;
ADDL I $D(%S4B("F5")) X %S4B("F5") Q
 D VSTAV Q
MOD ;
F6 ;
DELL I $D(%S4B("F6")) X %S4B("F6") Q
 D UDAL Q
F7 ;
COR I $D(%S4B("F7")) X %S4B("F7") Q
PGLN I %FGR+%KOLR'>%SGR S %FGR=%FGR+%KOLR-%S4B("FIX") D VIEW Q
 D ENDS
 Q
F8 ;
FIND I $D(%S4B("F8")),%S4B("F8")'="DEL" X %S4B("F8") Q
 Q:$D(%S4B("VIEW"))
 Q:$G(%S4B("F8"))'="DEL"
 N %S,%TO,%L1GET,%C,%FLL
 S %GET="3-(dl`ny onqn) dxey ,2 -(dhnl onqn)  dcenr ,1 -(dl`ny onqn) zecenrd lk zewpl" D N^%L1GET
 I %S=1 D  D VIEW G CVV
 .N %I,%J F %I=1:1 Q:'$D(^S4B($P,%I))  D
 ..F %J=$$IX(%SCH):1:%SGR S $P(^S4B($P,%I),%R,%J)=""
 I %S=2 D  D VIEW G CVV
 .N %I F %I=%ST:1 Q:'$D(^S4B($P,%I))  S $P(^S4B($P,%I),%R,$$IX(%SCH))=""
 I %S=3 D  D VIEW G CVV
 .N %I F %J=$$IX(%SCH):1:%SGR  S $P(^S4B($P,%ST),%R,%J)=""
 Q
PGRG I %FGR-%KOLR+1'<(%S4B("FIX")+1) S %FGR=%FGR-%KOLR+1 D VIEW Q
 D HOME
 Q
VNIZE D POP Q
PRSC D ^%L1PRSC Q
PSK1 ;
 Q:'$G(%S4B("FIX"))  Q:$P($G(^S4B($P,%ST)),%R,1)'?.P
 I $D(%S4B("INV")) X %XCL D STROKA(%ST,%STR)
 N I F I=%ST:-1:1 Q:$P($G(^S4B($P,I)),%R,1)'?.P
 I $P($G(^S4B($P,I)),%R,1)'="" D
 .I %ST-I+1>%STR S %ST=I D P,PNS Q
 .S %STR=%STR+I-%ST,%ST=I D PNS
 Q
PSK2 ;
 I $P($G(^S4B($P,%ST+1)),%R,1)?.P D VNIZ Q
 I $P($G(^S4B($P,%ST)),%R,1)'?.P D VNIZ Q
 Q:$D(%S4B("NOEXP"))  Q:'$G(%S4B("FIX"))
 D VSTAV
 Q
SOOB W %vverxe s %pn=3 w %pravon,*7,TXT X %XCL D BEGGR
 Q
STR1 W %vverxe s %pn=3 X %pravon W *7
 Q
P ;
 D BEGGR
 W *13 X %chiste W %HBR F I=0:1:%S4B("RSTR")-%STR-1 Q:'$D(^S4B($P,%ST+I))  D STROKA(%ST+I,%STR+I)
 D NIZ
 I $D(%S4B("TXT1")) S %SAY=%S4B("TXT1") X %XMSGN
 Q
PSHAP ;
 G:'$D(KOD) EPS G:KOD="" EPS G:'$D(^SHP(KOD,1))#10 EPS
 N %STR
 X %chista
 F %STR=1:1 Q:'$D(^SHP(KOD,%STR))  Q:$E($TR(^(%STR)," ",""))="$"  W ^(%STR),!
 I $E($TR($G(^(%STR))," ",""))="$" S %S4B("PRM")=$E($$SPA^%L1FRM(^SHP(KOD,%STR)),2,255) D GETPAR(%S4B("PRM")) G EP
EPS I $D(%S4B("PRM")) D GETPAR(%S4B("PRM")) D:'$D(%NOPC) WS
EP X %XCL Q
 ;
GETPAR(PRM) ;
 S %SGR=$L(%S4B("PRM"),%RSH)-1,SPZ=0
 S %SHP=$$DEFSHP(%FGR),%KOLR=$L(%SHP,%RSH)-2
 K MPOZ,MDLIN,MSIMB
 F I=$L(%SHP):-1:1 I $E(%SHP,I)=%RSH D
 .S SPZ=SPZ+1,MPOZ(SPZ)=I-2+%S4B("LEFT")
 .I $D(MPOZ(SPZ-1)) S MDLIN(SPZ-1)=MPOZ(SPZ-1)-MPOZ(SPZ)-1
 F I=$L(%SHP,"|"):-1:1 D
 .I $D(%S4B("CIST")) D
 ..I $D(%S4B("CIST",I)) S MSIMB(I)=%S4B("CIST",I) Q
 ..I $D(%S4B("CIST"))#2 S MSIMB(I)=%S4B("CIST")
 .I $D(%S4B("DLIN")) D
 ..I $D(%S4B("DLIN",I)) S MDLIN(I)=%S4B("DLIN",I) Q
 ..I $D(%S4B("DLIN"))#2 S MDLIN(I)=%S4B("DLIN")
 K MPOZ(SPZ) Q
 ;--------
DEFSHP(%FGR) ;
 N A1,SPZ,RGR,I,SPZ,B,%SHP
 N B S B=$P(PRM,%RSH,$L(PRM,%RSH)-%S4B("FIX"),255)
 S B=$P(PRM,%RSH,1,$L(PRM,%RSH)-%FGR)_%RSH_B
 S B=$$SPA^%L1FRM($E(B,$L(B)-%S4GW+1,$L(B)))
 S %SHP=B I $E(%SHP)'=%RSH S %SHP=%RSH_$P(%SHP,%RSH,2,255)
 Q %SHP
 ;
VSTAV Q:$D(%S4B("NOEXP"))  F %LASTI=%ST+1:1 Q:'$D(^S4B($P,%LASTI))
 S %LASTI=%LASTI-1
 I $D(%S4B("INV")) X %XCL D STROKA(%ST,%STR)
 F I=%LASTI:-1:%ST+1 S ^(I+1)=$G(^S4B($P,I))
 S ^S4B($P,%ST+1)=%R
 I '%ST S %ST=1,%S="" D P,PNS Q
 D P,VNIZ,PNS
 Q
VSTAVS Q:$D(%S4B("NOEXP"))  F %LASTI=%ST:1 Q:'$D(^S4B($P,%LASTI))
 S %LASTI=%LASTI-1
 I $D(%S4B("INV")) X %XCL D STROKA(%ST,%STR)
 F I=%LASTI:-1:%ST S ^(I+1)=$G(^S4B($P,I))
 S ^S4B($P,%ST)=%R
 D P,PNS Q
 Q
UDAL Q:$D(%S4B("NOEXP"))  F I=%ST:1 Q:'$D(^S4B($P,I+1))  S ^(I)=^(I+1)
 K ^S4B($P,I) X %XCL D P S %SCH=%S4B("FIX")+1 D PNS
 Q
SBROS S ^S4B($P,%ST)=%OLDS D STROKA(%ST,%STR),BEGGR
 Q
LNAZAD Q:%ST'>%STR
 X %XCL S %ST=%ST-%STR-%S4B("RSTR")+2 S:%ST'>0 %ST=1 S %STR=1 D:%ST=1 PSHAP S %V=$G(^S4B($P,1)) D BEGGR,P,PNS
 Q
LVPERED X %XCL I %ST'<%STR Q:'$D(^S4B($P,%ST-%STR+%S4B("RSTR")))  S %ST=%ST+%S4B("RSTR")-%STR,%STR=1 D BEGGR,P,PNS Q
 I %ST<%STR Q:'$D(^S4B($P,%S4B("RSTR")-%STR+%ST))  S %ST=%S4B("RSTR")-%STR+%ST,%STR=1 D BEGGR,P,PNS
 Q
SAVE I $D(%S4B("F9")) X %S4B("F9") D:$D(%S4B("F9","REST"))  D:'$D(%S4B("F9","REST")) PNS,BEGGR Q
 .D VIEW K %S4B("F9","REST")
 K %Z S %GET="zexey xenyl++24,70,HH,,,C#1++3,E,I" D ^%L1GET I %TO="END"!(%S'>0) S %SAY=%S4B("TXT1") X %XMSGN Q
 S %LINES=%S
 S %GET="zecenr++24,50,HH#1++2,E,I" D ^%L1GET G:%TO="END"!(%S'>0) SAVE S %COLS=%S
 F J=1:1:%LINES Q:'$D(^S4B($P,%ST+J-1))  S %Z(J)=$P(^(%ST+J-1),%R,$$IX(%SCH),$$IX(%SCH)+%COLS-1)
 S %Z=J-'$D(^(%ST+J-1))
SAVE1 S %GET="wegnl++24,30,HH#l++1,H,I" D ^%L1GET G:%TO="END"!(%S="") SAVE
 I %S'="k",%S'="l",%S'="F",%S'="K" W *7 G SAVE
 Q:%S'="F"&(%S'="k")
 I %SCH>%S4B("FIX") F J=0:1:%Z-1 S $P(^S4B($P,%ST+J),%R,$$IX(%SCH),$$IX(%SCH)+$L(%Z(J+1),%R)-1)=$TR($J("",$L(%Z(J+1),%R)-1)," ",%R)
 D P
 Q
REST I $D(%S4B("F10")) X %S4B("F10") Q
 I $D(%Z)'=11 W *7 Q
 I %Z'?1N.N!(%Z'>0) W *7 Q
 F J=0:1:%Z-1 S $P(^S4B($P,%ST+J),%R,$$IX(%SCH),$$IX(%SCH)+$L(%Z(J+1),%R)-1)=$G(%Z(J+1))
 X %XCL D P,PNS
 Q
PEREST ;
 S NEWROU="%S4BSG" S NEWNEW="GRAF,LINE,NGRAF,NG,LINE1" X XNEW1
 S ERP=0 I $D(^S4B($P,1))
 W %vverxe,%chists R " GRAF NUMBER  > ",NGRAF I NGRAF="" G EPER
 K NG F I=1:1:$L(NGRAF,",") S NG(I)=$P(NGRAF,",",I) I NG(I)'?1N,NG(I)'?2N,'$D(MPOZ(NG(I))) S ERP=1
 I ERP W *7,"   ???" G PEREST
 F I=1:1 Q:'$D(^S4B($P,I))  S LINE=^(I),LINE1="" D PE1 G PER1
PE1 F J=1:1 Q:'$D(NG(J))  S GRAF=$P(LINE,RAZD,NG(J)) S LINE1=LINE1_GRAF_RAZD
 S ^S4B($P,I)=LINE1 K LINE
 S NEWROU="%S4BSG" X XNEW2
 Q
PER1 S %ST=%ST-%STR+1,%STR=1,%SCH=%S4B("FIX")+1 S:%ST<0 %ST=1
 D PSHAP S %V=$G(^S4B($P,1))
 D BEGGR,P,PNS,BEGGR
EPER ;
 Q
INIT D USE K U1,Y1 N I S %FLV=1 S:$D(%S4B("IND")) %FLI=%S4B("IND")
 S:'$D(%FLI) %FLI=0 S %FLH=0,SDV=60 S:'$D(%TIP) %TIP="G"
 ;
 S %RSH="|" I $D(%S4B("RSH")) S %RSH=%S4B("RSH")
 S %R="\" I $D(%S4B("RZD")) S %R=%S4B("RZD")
 K KOD I $D(%S4B("SHP"))#2 S KOD=%S4B("SHP")
 I '$D(%S4B("U1")) S %S4B("U1")=1
 I '$D(%S4B("FGR")) S %S4B("FGR")=1
 I '$D(%S4B("NGR")) S %S4B("NGR")=23
 I '$D(%S4B("VGR")) S %S4B("VGR")=1
 I '$D(%S4B("LEFT")) S %S4B("LEFT")=0
 I '$D(%S4B("RIGHT")) S %S4B("RIGHT")=79
 I $E(%TYPCRT,1,3)="VT5",$D(%S4B("SMALL")) S %S4B("RIGHT")=125 W $C(27),"[?3h"
 I %S4B("VGR")<1 S %S4B("VGR")=1
 I %S4B("NGR")>24 S %S4B("NGR")=24
 I '$D(%S4B("FIX")) S %S4B("FIX")=0
 S %S4GW=%S4B("RIGHT")-%S4B("LEFT")
 ;;U $P:(NOECHO:NOWRAP)
 S:'$D(%S4B("VGR1")) %S4B("VGR1")=%S4B("VGR")
 S:'$D(%S4B("NGR1")) %S4B("NGR1")=%S4B("NGR")
 I %S4B("VGR1")<1 S %S4B("VGR1")=1
 I %S4B("NGR1")>24 S %S4B("NGR1")=24
 S %S4B("RSTR")=%S4B("NGR1")-%S4B("VGR1")+1
 W *27,"["_(%S4B("VGR1")+1)_";"_%S4B("NGR1")_"r"
 ;
 S %FGR=%S4B("FGR")+%S4B("FIX")
IN1 S %NOPC="" D PSHAP K %NOPC
 I '$D(MPOZ) F I=1:1:8 S MPOZ(I)=I*10-9
 I $D(MDLIN)<10 F I=1:1:8 S MDLIN(I)=9
 I $D(%S4B("VRB")) D
 .N %N S %N="" F  S %N=$O(%S4B("VRB",%N)) Q:%N=""  S @%N=$G(%S4B("VRB",%N))
 F I=1:1 Q:'$D(MPOZ(I))
 S %ST=1 I $G(%S4B("ST")) S %ST=%S4B("ST")
 S %SCH=$G(%S4B("FIX"))+1 I $G(%S4B("SCH")) S %SCH=%S4B("SCH")
 S %STR=1 I $G(%S4B("STR")) S %STR=%S4B("STR")
 Q
W(A) ;
 ;;W:%TYPCRT="PC" ! W ?%S4B("LEFT"),A W:%TYPCRT'="PC" !
 W !?%S4B("LEFT") I A'[%RSH W A Q
 N I W $P(A,%RSH) F I=2:1:$L(A,%RSH)-1 D
 .W %CV("RF")_%RSH_%CV("CF")_$TR($TR($P(A,%RSH,I),%TES1,%TES2),%TEN,%THB)_%CV("RF")
 W %RSH
 Q
WS X %chista
 I $D(%S4B("TXT")) S %SAY=%S4B("TXT") X %XMSGV
 D KAV
 D W(%SHP)
 D KAV
 Q
KAV I %TYPCRT["VT" W $C(27),"(0"
 W %LIGHT1 W %CV("RF") D W($TR($J("",$L(%SHP))," ",$S(%TYPCRT["VT":$C(113),1:"-")))
 I %TYPCRT["VT" W $C(27),"(B"
 Q
VIEW ;
 N %STRO,%STO S %STRO=%STR,%STO=%ST S %STR=1,%ST=%ST-%STRO+1 S:%ST<1 %ST=1
 D PSHAP S:%SCH>%KOLR %SCH=%KOLR D P
 S %STR=%STRO,%ST=%STO D PNS,BEGGR
 ;;I $D(%S4B("INV")) W %CLI D STROKA(%ST,%STR)
 Q
NIZ Q:'$D(^S4B($P,99999))
 S %XX=0,%YY=%S4B("NGR1") X %POSIC
 D KAV X %XCL,%LIGHT
 D STROKA(99999,23-%S4B("VGR1"))
 Q
SUM Q:'$D(%S4B("SUM"))  N SUM
 N I,J,K F I=1:1 Q:'$D(^S4B($P,I))  D
 .F K=1:1:$L(%S4B("SUM"),",") S J=$P(%S4B("SUM"),",",K) S SUM(J)=$G(SUM(J))+$P(^(I),%R,J)
 S J="" F  S J=$O(SUM(J)) Q:J=""  S $P(^S4B($P,99999),%R,J)=SUM(J)
 Q
IX(A) Q %FGR-%S4B("FIX")+A-1
POP ;
 I $G(^zms($P))?1"^"."%"1U.E W *27,7 S:$D(^msphzs($P)) ^($P)=%S D ^%L1ZMST S $X=%XX,$Y=%YY
 Q
PRINT ;
 S %DEV="USTR"  D ^%L1LPT Q:$G(%EROP)
 D INIT^%S4BSG S %S4GW=125,%FGR=%S4B("FIX")+1,DAF=0
 ;;I %MDPSUG=7 S %GET=" ""CONDENSED"" zixep wlciy cr ""FONT"" ywn lr ugl " D N^%L1GET
BPC D GETPAR^%S4BSG(%S4B("PRM"))
 S %SHP=$E(%SHP,1,$L(%SHP)-1)
 U USTR W %L1OUT("MDP","COND") D PCSHP
 F I=1:1 Q:'$D(^S4B($P,I))  D
 .D WPC(I)
 .I '(I+SHSHP#56) W # D PCSHP
 W $J($TR($J("",$L(%SHP))," ","-"),%S4GW),!
 D WPC(99999)
 I %FGR+%KOLR>%SGR D CLOSE^%L1LPT U 0 X %chista Q
 H 1 S %FGR=%FGR+%KOLR-1 W # G BPC
 Q
PCSHP ;
 I '$D(TSS)!'$D(TS0) D ^%L1TS
 S SHSHP=0
 I '$G(%S4B("LOGO")) S %AT=$$SPA^%L1FRM($$^%L1HEAD("")) I $L(%AT) D
 .I $G(%MDPSUG)=7 D  Q
 ..S %AT=$$SPC^%L1FRM(%AT)
 ..S %ST=%L1OUT("MDP","B")_$$CENTR^%L1FRM($$TR($TR(%AT,"#_","")),%L1OUT("MDP","GWPC"))_%L1OUT("MDP","N")
 ..W ?(145-($L(%ST)*2)\2),%ST,!!
 .
 .S %ST=%L1OUT("MDP","B")_$$CENTRB^%L1FRM($$TR($TR(%AT,"#_","")),%L1OUT("MDP","GWPC"))_%L1OUT("MDP","N")
 .W ?(145-($L(%ST)*2)\2),%ST,!!
 ;
 I $G(%S4B("LOGO")) F I=1:1:%S4B("LOGO") W ! S SHSHP=SHSHP+1
 S DAF=DAF+1 S $X=0 I '$D(TSS) D ^%L1TS
 W ?10,DAF,$TR(" sc",TS0,TSS)
 I $D(%S4B("TXT")) W ?(145-($L(%S4B("TXT"))*2)\2),%L1OUT("MDP","B")_$TR(%S4B("TXT"),TS0,TSS)_%L1OUT("MDP","N")
 N I F I=1:1 Q:'$D(%S4B("TXT",I))  W !?(145-($L(%S4B("TXT",I))*2)\2),%L1OUT("MDP","B")_$TR(%S4B("TXT",I),TS0,TSS)_%L1OUT("MDP","N")
 W !
 W $J($TR($J("",$L(%SHP))," ","-"),%S4GW),!
 W $J($TR(%SHP,TS0,TSS),%S4GW),!
 W $J($TR($J("",$L(%SHP))," ","-"),%S4GW),!
 S SHSHP=SHSHP+I
 Q
WPC(I) ;
 N ST Q:'$D(^S4B($P,I))
 S ST=^S4B($P,I)_$TR($J("",%FGR+%KOLR-%S4B("FIX"))," ",%R)
 S ST=$P(ST,%R,1,%S4B("FIX"))_%R_$P(ST,%R,%FGR,%FGR+%KOLR-%S4B("FIX")-1)
 W $J($TR($$MCH^%L1FRM(ST,%R,%SHP,%RSH),TS0,TSS),%S4GW-1),!
 Q
MIUN(J) ;
 N I,IND,N,MAC1,MAC2,PRZ,STR
 S PRZ=1 I $G(%S4B("RG",J))="H" G MIUN1
 S %GETIN=2 S %GET="2 - dlrnln, 1 - dhnln oein " D N^%L1GET Q:%TO="END"!(%S="")
 S PRZ=(%S=1)
MIUN1 K ^s4bmn($P),^s4bmn1($P) N %REFH1 S %REFH1="^S4B($P)"
 S %SAY=" ... oeinl oznd `p` " X %XMSGN
 K ^s4bmn($P),^s4bmn1($P)
 F I=1:1 Q:'$D(^S4B($P,I))  S STR=$G(^(I)) D
 .I $G(%S4B("RG",J))="H" D  G SORT
 ..S IND=$$INV^%L1FRM($$SPA^%L1FRM($P(STR,%R,J)))
 ..S IND=$E(IND_$J("",10-$L(IND)),1,10)_$J(I,5)
 .I 'PRZ D  G SORT
 ..I $G(%S4B("RG",J))="D" S IND=$E($J(99999-$$^%L1DC($P(STR,%R,J),3),10),1,10)_$J(I,5) Q
 ..S IND=$E($J(1000000000-$P($P(STR,%R,J),"."),10),1,10)_$J(I,5)
 .I PRZ D  G SORT
 ..I $G(%S4B("RG",J))="D" S IND=$$^%L1DC($P(STR,%R,J),3)_$J(I,5) Q
 ..;S IND=$E($J($P($P(STR,%R,J),"."),10),1,10)_$J(I,5)
 ..S IND=$P($P(STR,%R,J),".")*10000+I
SORT .S ^s4bmn($P,IND)=I
 N SUM S SUM=$G(^S4B($P,99999))
 S MAC1=%REFH1 I $E(%REFH1,$L(%REFH1))="," S MAC1=$E(%REFH1,1,$L(%REFH1)-1)
 S:$E(MAC1,$L(MAC1))'=")" MAC1=MAC1_")"
 S MAC2="^s4bmn1($P)" D ^%S1GC1
 K @MAC1 S N="",I=0 F  S N=$O(^s4bmn($P,N)) Q:N=""  D
 .S I=I+1,IND=+^(N)
 .S ^S4B($P,I)=^s4bmn1($P,IND)
 I $L(SUM) S ^S4B($P,99999)=SUM
 K ^s4bmn($P),^s4bmn1($P)
 S %S4B("FGR")=$G(%FGR)-$G(%S4B("FIX")) D INIT
 D VIEW
 Q
DELCOL ;
 Q:$D(%S4B("VIEW"))
 N I F I=%ST:1 Q:'$D(^S4B($P,I))  D
 .S $P(^S4B($P,I),%R,$$IX(%SCH))=""
 S %V=$G(^S4B($P,%ST)) D P,PNS
 Q
TR(%ST) ;
 Q $TR(%ST,TS0,TSS)
 ;
EXCEL ;
 K ^TREPK($P) N MDLIN,MPOZ,%SHP
 D PSHAPEX
 N PRM,I,J,DL,RGS,DOT,%S
 S PRM(1)="~"
 F J=1:1 Q:'$D(MDLIN(J))  D
 .S PRM(1)=PRM(1)_"H,"_MDLIN(J)_",0*"
 S PRM(1)=$E(PRM(1),1,$L(PRM(1))-1)
 S PRM(2)="!*"_$G(%S4B("TXT"))_"*1"
 S PRM(3)="#*0*0*"
 F I=1:1 Q:'$D(%S4B("TXT",I))  S PRM(I+3)="?*"_%S4B("TXT",I)
 I $D(^S4B($P,99999)) D
 .N IT
 .S IT="" F I=1:1:$L(^S4B($P,99999),%R)  S IT=$P(^S4B($P,99999),%R,I)_"*"_IT
 .S IT=$E(IT,1,$L(IT)-1)
 .N LZ S LZ=$L(IT,"*")
 .S LZ=$L(%SHP,"*")-LZ-1
 .I LZ>0 S IT=$TR($J(" ",LZ)," ","*")_IT
 .S PRM($O(PRM(99999),-1)+1)="&&"_IT
 ;
 N %R S %R="\" I $D(%S4B("RZD")) S %R=%S4B("RZD")
 S ^TREPK($P,1)="!"_%SHP
 F I=1:1 Q:'$D(^S4B($P,I))  D
 .S ^TREPK($P,I+1)=$TR(^S4B($P,I),%R,"*")
 .N LZ S LZ=$L(^TREPK($P,I+1),"*")
 .S LZ=$L(%SHP,"*")-LZ-2
 .I LZ>0 S ^TREPK($P,I+1)=^TREPK($P,I+1)_$TR($J(" ",LZ)," ","*")
 D ^%L1PCEX
 Q
PSHAPEX ;
 N %S4B1,%STR,I
 G:'$D(KOD) EPEX G:KOD="" EPEX G:'$D(^SHP(KOD,1))#10 EPEX
 M %S4B1("TXT")=%S4B("TXT")
 F %STR=1:1 Q:'$D(^SHP(KOD,%STR))  Q:$E($TR(^(%STR)," ",""))="$"  S %S4B("TXT",%STR)=^(%STR)
 F I=1:1 Q:'$D(%S4B1("TXT",I))  S %S4B($O(%S4B("TXT",999),-1)+1)=%S4B1("TXT",I)
 I $E($TR($G(^(%STR))," ",""))="$" S %S4B("PRM")=$E($$SPA^%L1FRM(^SHP(KOD,%STR)),2,255) G EPEX
EPEX ;
 N SPZ
 S %SHP="" F I=1:1:$L(%S4B("PRM"),%RSH)  S %SHP=$P(%S4B("PRM"),%RSH,I)_"*"_%SHP
 S %SHP=$E(%SHP,1,$L(%SHP)-1)
 S SPZ=0
 F I=$L(%SHP):-1:1 I $E(%SHP,I)="*" D
 .S SPZ=SPZ+1,MPOZ(SPZ)=I-2+%S4B("LEFT")
 .I $D(MPOZ(SPZ-1)) S MDLIN(SPZ-1)=MPOZ(SPZ-1)-MPOZ(SPZ)-1
 Q
USE ;
 I %TYPCRT="PC" U $P:(NOWRAP:NOECHO:NOESC) Q
 U $P:(NOWRAP:NOECHO:ESC)
 Q
