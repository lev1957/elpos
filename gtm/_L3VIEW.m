%L3VIEW ; SHOW WINDOW ( SCREEN ONE ONLY)    [ 15.03.19 08:16 ] [ 17.02.09 12:07 ] [ 19.06.07 16:33 ] 
 ;INPUT:
 ;      %CLEAR=1 - jqn iewip ila, 0 - jqn iewip mr
 ;      %L3VMAC - WORK ARRAY NAME ("%L1NS" - FROM %L1NU)
 ;      %L3VLL - WINDOWS WIDTH
 ;      %SM - WINDOW LEFT ; %SMY - WINDOW.TOP  ; %SMI - IND BHALON
 ;OUTPUT: %L3VTO -"PGUP","PGDN"
 ;      %L3VN - CHOOSED INDEX ; %L3VNM - CHOOSED NAME
 ;EXECUTION:
 ;   %L1NUV("PROG",%UROV) - MUMPS COMMAND FOR EXECUTION
 ;   %L1NUV("UROV") - LEVEL FOR EXECUTION %L1NUV("PROG",UROV)
 ;   %L1NUV("PRMIN",N) - MUMPS COMMAND FOR INPUT PARAMETERS
 ;------------------------------------------------------------
 ;;S %SAY=%L1("MAC") X %XMSGV(1)
 N %MAC1,%I,%IO,%M,X1,Y1,X2,Y2,%LL,%XX,%YY,%L1OLD,%CD,%HBRY,%L3VINV,%MOUSE,%PORT
 ;
 D USE S %HBRY="",%CD="" I $D(%L1("NOHB")) K %HBRY
 W $C(27,91),"?25l"
 S %L3VTO="",%L3VN="",%L3VNM="" S:'$D(%L3VH) %L3VH=16
 S %L3VINV=0,%POPUP=0,%PLUS=0,%MINUS=0 ;
 S %MOUSE=$$INIT^%L2MOUSE,%PORT=$$PORT^%L2MOUSE
 I '$D(%L3VMAC) W *7,!!?5,"*** A NAME ARRAY IS NOT DEFINED!" H 2 G ESC
 I $D(@%L3VMAC)<10 G ESC ;W *7,!!?5,"*** ARRAY HASN'T A DATA !" H 2 G ESC
 I '$D(%POSIC) D ^%L1C
 ;I $ZV["3.",$P=1 D GET^%VIDEO(.OLD,1,1,80,24,2)
 S %M=%L3VMAC_"(%I)" S %LL=0
 F %I=1:1 Q:'$D(@%M)  I $L(@%M)>%LL S %LL=$L(@%M)
 S %I1=%I-1 I '%I1 G ENDPR1
 I $D(%L3VLL),%LL<%L3VLL S %LL=%L3VLL
 I %LL<20 S %LL=20
 I %LL>75 S %LL=75
 S %L3VLL=%LL
 S %I=0
 I '$D(%SM) S %SM=80-%LL-4\2
 I %SM<1!(%SM>70) S %SM=80-%LL-4\2
 S:%SM<3 %SM=3
 I %SM+%LL>77 S %SM=77-%LL
 ;;I %I1<$G(%L3VLB) S %I1=$G(%L3VLB)
 S %SMX=%SM S:'$D(%SMY) %SMY=23-%I1-4\2
 S %SM=%SMX
 I %SMY>20 S %SMY=20
 I %SMY+%I1>22 S %SMY=22-%I1
 S:%SMY<1 %SMY=1
 S %L3VLB=%I1
 ;------------------------------- BODY ----------------
 S %I=$G(%SMI,1) I %I>%I1 S %I=1
 N %H0 S %H0=$P($H,",",2)
BG I $G(%CVET) N %CL0 S %CL0=$C(27,91)_"45;37m"
 I $D(%L3VNOHZG) G BD
 D PHON
 D PC
BD K %L3VNOHZG I $D(%L1("VIEW")) G ENDPR1
CYC0 D INV
CYC D ^%L1MSGBR I $D(%L1("PLACE")),%I'=$G(%IO) X %L1("PLACE") S %IO=%I
 ;;I '$G(%L1("TIME")) R *%A:1 E  G CYC
 ;;I $G(%L1("TIME")) D RTIME(%L1("TIME")) E  S %L3VTO="TIME" G ENDPR1
 G RDS
 ;
READ G:%TYPCRT="PC" 20 S ZB="",ZB0=$ZB
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
 I $D(%UPRCOD(ZB)),$A($E(ZB0))=27,$T(@%UPRCOD(ZB))'="" D CLBF G @%UPRCOD(ZB)
 I $A($E(ZB0))=27,ZB=113 G ESC
 I $L($ZB)>3,$D(%UPRCOD($ZB))#2,$T(@%UPRCOD($ZB))'="" K %FLL D CLBF G @%UPRCOD($ZB)
 ;
20 N C I %A=27 D DELAY R:'$D(%FLL) *%A1:%WAIT G:%A1<0 ESC D  I C,$D(%UPRCOD(C)),$T(@%UPRCOD(C))'="" K %FLL G @%UPRCOD(C)
 .S C="" I %A1=27 K %A1 S %A=27 Q
 .D DELAY R:'$D(%FLL) *%A2:%WAIT I %A2=27 K %A2 S %A=27 Q
 .S:%A2>0 C=%A1_%A2
 .R:'$D(%FLL) *%A3:%WAIT I %A3=27 K %A3 S %A=27 Q
 .S:%A3>0 C=C_%A3
 .R:'$D(%FLL) *%A4:%WAIT I %A4=27 K %A4 S %A=27 Q
 .S:%A4>0 C=C_%A4
 I %A=27 G 20
 I %A=20 G VNIZE ;,$G(^zms($I))?1"^"."%"1U.E W *27,7 D ^%L1ZMST S $X=%XX,$Y=%YY G:%TYPCRT'="PC" BG G CYC0
 I %A<48!(%A>57) X "I $G(%CD)'="""" S %SAY="""" X %XMSGN" S %CD=""
 I $L($ZB)>3,$D(%UPRCOD($ZB)) S %A=$ZB G COM
 I %A=0 D DELAY R *%A1:%WAIT I %A1>0 S %A="0"_%A1 G COM
 I %A>47,%A<58,$D(%L1("TXT1"))#2 D  G CYC
 .S %CD=%CD_$C(%A) S %SAY=%CD X %XMSGN
 .N %II,%OK S %OK=0 F %II=1:1:%I1 Q:'$D(@%L3VMAC@(%II))  D  Q:%OK
 ..N %ST,%IN,%LN S %ST=$G(@%L3VMAC@(%II))
 ..S %LN=+$P(%L1("TXT1"),"<>",$L(%L1("TXT1"),"<>"))
 ..S %CD0=$$SPA^%L1FRM($E(%ST,$L(%ST)-%LN+1,255))
 ..I $E(%CD0,1,$L(%CD))=%CD D CL S %I=%II D INV S %OK=1 Q
 ;
ENT I %A=13!(%A=32),$D(%L1NUV("PROG")) D  G BG
 .S %L1NUV("INDEX")=%I,%L1NUV("%L3VIEW")=@%M
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%L1NUV) D ^%L1C
 .S N="" F  S N=$O(%L1NUV("PRMIN",N)) Q:N=""  X %L1NUV("PRMIN",N)
 .I $D(%L1NUV("UROV")),$D(%L1NUV("PROG",%L1NUV("UROV"))) D @%L1NUV("PROG",%L1NUV("UROV")) Q
 .I $D(%L1NUV("PROG"))=1 D @%L1NUV("PROG") Q
 G:%A=13!(%A=32) ENDPR:'$D(%L1("LOOK")),PGDN
COM I $D(%UPRCOD(%A)),$T(@%UPRCOD(%A))'="" D CLBF G @%UPRCOD(%A)
 ;I "/.u"[$C(%A) S %L3VTO="." G ENDPR
 D CLBF G CYC
 ;-
INS S %A=13 G ENT
27 R *%A1:%WAIT D DELAY R *A1:%WAIT S %I=""
ENDPR S %L3VNM=@%M,%L3VN=%I I $D(%L1("DO")),%L3VN D  D DOOUT G:$G(%L1("DO"))="Q" ENDPR1 X:$D(%L1("T2")) %L1("T2") G BG
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%L1,%K,%IND,%COLI,%L3VN,%L3VNM) D ^%L1C
 .K %L1("DO-OUT") N %VNM S %VNM=%L3VNM N %L3VNM S %L3VNM=%VNM
 .N %VN S %VN=%L3VN N %L3VN S %L3VN=%VN
 .S MAC1="%L1",MAC2="%L1OLD" D ^%S1GC1
 .S N="" F  S N=$O(%L1("DO",N)) Q:N=""  I N?."%"1U.E S @N=%L1("DO",N)
 .S INDEX=%IND(%K+%L3VN-%COLI),%NXS=$G(@%L1("MAC")@(INDEX))
 .N %IND,%K,%COLI
 .X %XCL X %L1("DO") X:'$D(%L1("DO","-")) %chista K %L1 S MAC1="%L1OLD",MAC2="%L1" D ^%S1GC1
ENDPR1 K %A,%B,%M,%LL,%I1,%B1,%B2
 I $D(%L3VMAC),$D(@%L3VMAC) K @%L3VMAC
 W $C(27,91),"?25h"
 X %XCL
 K %SM,%SMX W:$D(%HBRY) %HBR
 K %HEAD,%L3VH,%L3VMAC,%HEAD,%L3VNM
 Q
 ;-
DOOUT ;
 N N S N="" F  S N=$O(%L1("DO-OUT",N)) Q:N=""  I N?."%"1U.E S @N=%L1("DO-OUT",N)
 Q
SERV ;
VVERX G:$D(%L1("LOOK")) PGUP I %I=1 D CL D  D INV G CYC
 .F %I=%I1:-1:1 Q:$D(@%M)
 D CL S %I=%I-1 D INV G CYC
VNIZ G:$D(%L1("LOOK")) PGDN I %I=%I1 D CL S %I=1 D INV G CYC
 I '$D(@%L3VMAC@(%I+1)) G CYC
 D CL S %I=%I+1 D INV G CYC
LEVO ;
PRAVO ;
 G CYC
PGDN S %L3VTO="PGDW" G ENDPR1
PGUP S %L3VTO="PGUP" G ENDPR1
PGRG S %L3VTO="P" G ENDPR1
FIND S %L3VTO="F8" G ENDPR1
ESC S %L3VTO="VVERX" G ENDPR1
VNIZE ;
 I $G(^zms($I))?1"^"."%"1U.E D  S $X=%XX,$Y=%YY G:%TYPCRT'="PC" BG G CYC0
 .N %NG,NOMGL S (NOMGL,%NG)=$$GN^%L1TMP("")
 .I MAC["^l2mn(" D SVGLB^%L1ZMST("^l2mn($P)")
 .W *27,7 D ^%L1ZMST S %HBRY=""
 .S %NG=NOMGL I MAC["^l2mn(" D RSGLB^%L1ZMST("^l2mn($P)")
 .D ^%L1C
 G CYC0
 ;-
PRSC ;
 D ^%L1PRSC
 G CYC0
CL X %XCL D PC1
 Q
CLBF N %JJ,%A F %JJ=1:1:100 R *%A:0
 Q
 ;-
INV W %CLI S %L3VINV=1 D PC1
 Q
 ;-
PHON ;
 I $D(%HEAD) S %SAY=$J(%HEAD,%LL)_"++"_(%SMY-1)_","_(%SM+%LL)_",HH,I" X %XMSG
 X %XCL ;;N Y1,X1,Y2,X2
 S %XX=%SM-1,%YY=%SMY+1 ;S %XX=%SM-3,%YY=%SMY-2
 S Y1=%YY,X1=%XX,Y2=%YY+(%I1*$S($D(%L1("RB")):3,1:1))+1,X2=%XX+%LL+3
 ;;I $D(%L1("RB")) S Y2=Y2-2
 I $D(%L1("NGR")),Y2<%L1("NGR") S Y2=%L1("NGR")
 ;;D CLEAR
 I '$D(%L1("RB")) D RBUA
 I $D(%L1("RB")) D
 .N %L1RBCL S %L1RBCL=%CV("BB")
 .I Y2>$G(%V3MAXY),$G(%V3MAXY)>-1 S %V3MAXY=Y2
 .I Y2<$G(%V3MAXY),$G(%V3MAXY)>-1 N Y2 S Y2=$G(%V3MAXY)+1
 .D CLEAR^%L1RBUA(Y1,X1-1,Y2+1,X2+1)
 I $G(%UR)>0,$D(%TOP(%UR)) S %SAY=$TR($J("",X2-X1+1)," ",$S(%TYPCRT["PC"&($G(MAC)["^l2mn("):$C(177),1:" "))_"++"_(Y1-1)_","_X2_",HH" X %XMSG S %SAY=" "_%TOP(%UR)_" sc ++"_(Y1-1)_","_(X1+6)_",H" X %XMSG
 I $D(%L1("MENU")),'$D(%L1("RB")) S %SAY=" PGUP ++"_(Y1-1)_","_(X1+1)_",E" X %XMSG
 I '$D(%L1("RB")) S %SAY=" d`ivi - "_$S(%TYPCRT="VT220":"<F11>",1:"<ESC>")_" ++"_(Y1-1)_","_(X2-2)_",HH" X %XMSG
 I $D(%L1("MENU")),'$D(%L1("RB")) S %SAY=" PGDN ++"_(Y2-1)_","_(X1+1)_",E" X %XMSG
 I '$D(%L1("LOOK")),'$D(%L1("MENU")),'$D(%L1("RB")) S %SAY="<CTRL>+P - qitcdl++"_(Y2-1)_","_(X2-2)_",HH" X %XMSG
 I $D(%L1("SORT")) S %SAY="<F8> - oiinl++"_(Y2-1)_","_(X2-25)_",HH" X %XMSG
 Q
 ;-
PC ;
 X %XCL N %I
 F %I=1:1:%I1 Q:'$D(@%M)  D PC1
 Q
PC1 S %YY=%SMY+(%I*$S($D(%L1("RB")):3,1:1)) S:$D(%L1("RB")) %YY=%YY-1
 I $D(%L1("RB")) D
 .N X1,X2,Y1,Y2
 .S X1=%SM-1,X2=X1+%LL+3
 .S Y1=%YY,Y2=%YY+2
 .
 .I %I=%I1,$D(%L1("MENU")) D  ; KAMA DAPIM
 ..N X10,X20 S X10=X1,X20=X2 N X1,X2,Y1,Y2
 ..S X1=X10,X2=X1+7,Y1=%YY+3,Y2=Y1+2
 ..W %CV("YF"),%LIGHT1 D RBUA
 ..S X1=X20-7,X2=X1+7,Y1=%YY+3,Y2=Y1+2
 ..W %CV("YF"),%LIGHT1 D RBUA N %XX,%YY
 ..X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ..S %XX=X10+1,%YY=Y1 X %POSIC W "PGUP"
 ..S %XX=X20-6 X %POSIC W "PGDN"
 ..S X1=X10+8,X2=X20-8 Q:X2'>X1
 ..I X2-X1>10 S %POPUP=1,X2=X1+((X2-X1)\2)-1
 ..D RBUA
 ..X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ..S %XX=X1+((X2-X1-3)\2)-1,%YY=Y1 X %POSIC W "ESC"
 ..I $D(%L1("+-")),X2-X1>10 D
 ...S %POPUP=2
 ...S X1=X2+1,X2=X20-15
 ...D RBUA
 ...X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ...S %XX=X1+((X2-X1-5)\2),%YY=Y1 X %POSIC W "  -"
 ...
 ...S X1=X2+1,X2=X20-8
 ...D RBUA
 ...X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ...S %XX=X1+((X2-X1-5)\2),%YY=Y1 X %POSIC W "  +"
 ..Q:%POPUP'=1
 ..S X1=X2+1,X2=X20-8
 ..D RBUA
 ..X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ..S %XX=X1+((X2-X1-5)\2),%YY=Y1 X %POSIC W "POPUP"
 .
 .W %CV("YF"),%LIGHT1 D RBUA
 ;
 S %XX=%SMX X %POSIC
 D
 .X %XCL I $G(@%M)["~",$G(%CVET) W %CV("BB"),%CV("YF"),%LIGHT1
 .E  I $G(%L3VINV) X %XCL W:'$G(%CVET) %CLI I $G(%CVET) W %CV("WB"),%CV("RF")
 .E  W %CV("MB"),%CV("YF"),%LIGHT1
 .I $D(%HBRY) W $J($E($$W^%L1C($G(@%M)),1,%LL),%LL) Q  ;;,%ENG
 .W $J($E($G(@%M),1,%LL),%LL) Q  ;;,%ENG
 ;
 S %L3VINV=0
 I %I=%I1,'$D(%L1("MENU")),$D(%L1("RB")) D  ; -- DAF 1
 .N X10,X20 S X10=X1,X20=X2 N X1,X2,Y1,Y2
 .S X1=X10,X2=X20
 .S %POPUP=0 I X2-X1>10 S %POPUP=1,X2=X1+((X2-X1)\2)
 .S Y1=%YY+3,Y2=Y1+2
 .S X1=X10 Q:X2'>X1  D RBUA
 .X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 .S %XX=X1+((X2-X1-3)\2),%YY=Y1 X %POSIC W "E S C"
 .I $D(%L1("+-")),X2-X1>10 D  Q
 ..S %POPUP=2
 ..S X1=X2+1,X2=X1+(X20-X1\2)-1
 ..D RBUA
 ..X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ..S %XX=X1+((X2-X1-5)\2),%YY=Y1 X %POSIC W "  -"
 ..
 ..S X1=X2+1,X2=X20
 ..D RBUA
 ..X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ..S %XX=X1+((X2-X1-5)\2),%YY=Y1 X %POSIC W "  +"
 .
 .Q:%POPUP'=1  Q:$D(%L1NU("+-"))
 .S X1=X2+1,X2=X20 Q:X2'>X1  D RBUA
 .X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 .S %XX=X1+((X2-X1-5)\2),%YY=Y1 X %POSIC W "POPUP"
 Q
 ;-
CLEAR ;
 X %XCL N %I
 ;I $E(%TYPCRT,1,3)="VT5" W $C(27,91)_%SMY_";"_%SM_";"_%V3MAXY_";"_(%SM+%LL+3)_"${" Q
 I $E(%TYPCRT,1,3)="VT5" W $C(27,91)_32_";"_(%SMY+1)_";"_%SM_";"_%V3MAXY_";"_(%SM+%LL+2)_"$x" Q
 F %I=1:1:%V3MAXY-%SMY-1 S %XX=%SM-1,%YY=%I+%SMY X %POSIC W $J("",%LL+3)
 Q
 ;-
CVET W $J("",%LL+4)
 I $D(%CL0) W *27,*91,%CL0,"m"
 E  X %XCL
 Q
 ;-
RBUA S %L1RBCL="" S:$G(%CVET) %L1RBCL=%CV("MB")
 N %XX,%YY
 I $D(%L1("CVB")) S %L1RBCL=%CV(%L1("CVB")),%CL0=%L1RBCL_%CV("WF")
 D ^%L1RBUA  K %L1RBCL
 Q
DELAY I %TYPCRT="PC1" N %JJJ F %JJJ=1:1:2000
 Q
USE ;
 I %TYPCRT="PC" U $P:(NOWRAP:NOECHO:NOESC) Q
 U $P:(NOWRAP:NOECHO:ESC)
 Q
RTIME(%TM) ;
 N %JJ F %JJ=1:1:%TM D ^%L1MSGBR R *%A:1 Q:$T
 Q
RDS ;
 I $G(%L1("TIME")),$P($H,",",2)-%H0>$G(%L1("TIME")) S %L3VTO="TIME" G ENDPR1
 H .1
 R *%A:0 E  G MOUSE:%MOUSE,CYC
 G READ
MOUSE ;
 S %CRD=$$REPORT^%L2MOUSE($G(%PORT),%XMIN,%XMAX,%YMIN,%YMAX) I '%CRD G CYC
 S LAB=""
 I $P(%CRD,",",2)'<Y2,($P(%CRD,",",2)'>(Y2+3)) D  I LAB'="" G @LAB
 .N X10,X20 S X10=X1,X20=X2 N X1,X2,%XX,%YY
 .
 .I $D(%L1("MENU")) D  Q  ; KAMA DAPIM
 ..I $P(%CRD,",")<(X10+7)&($P(%CRD,",")'<X10) S LAB="PGUP" Q
 ..I $P(%CRD,",")'>X20&($P(%CRD,",")'<(X20-7)) S LAB="PGDN" Q
 ..N X2 S X2=X20-7 I $G(%POPUP) S X2=X10+8+((X20-X10-14)\2)
 ..I $P(%CRD,",")>(X10+7)&($P(%CRD,",")<X2) S LAB="ESC" Q
 ..I $G(%POPUP)=1,$P(%CRD,",")>(X2+1)&($P(%CRD,",")<(X20-7)) S LAB="VNIZE" Q
 ..I $G(%POPUP)=2,$P(%CRD,",")>(X2+1)&($P(%CRD,",")<(X20-15)) S LAB="-" Q
 ..I $G(%POPUP)=2,$P(%CRD,",")>(X2+1)&($P(%CRD,",")<(X20-7)) S LAB="+" Q
 .
 .S X2=X20 I $G(%POPUP)=1 S X2=X10+((X20-X10)\2)
 .I $P(%CRD,",")>X10&($P(%CRD,",")<X2) S LAB="ESC" Q
 .I $G(%POPUP)=1,$P(%CRD,",")>X2,$P(%CRD,",")<X20 S LAB="VNIZE" Q
 .I $G(%POPUP)=2,$P(%CRD,",")>X2,$P(%CRD,",")<(X2+(X20-X2\2)) S LAB="-" Q
 .I $G(%POPUP)=2,$P(%CRD,",")>X2+(X20-X2\2),$P(%CRD,",")<X20 S LAB="+" Q
 ;
 I $P(%CRD,",")<(X1-1)!($P(%CRD,",")>(X2+1)) G RDS ;ESC
 I $P(%CRD,",",2)<(Y1-1)!($P(%CRD,",",2)>(Y2+1)) G RDS ; ESC
 S %IN=$P(%CRD,",",2)-%SMY-1+$G(^SMXY(%L3MYDVN))\3+1
 I '$D(@%L3VMAC@(%IN)) G RDS ;ESC
 ;
 I %IN'=%I D
 .D CL
 .S %I=%IN D INV
 ;
 S %A=13 G ENT
 
