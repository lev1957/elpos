%L1SCR ; INPUT - %FNAME                [ 06.09.21 11:04 ] [ 15.03.19 11:57 ] [ 03.04.08 12:48 ] 
 N %XX,%YY,%XXXX,%YYYY,%SAY,%INV,%S,CIST,%LS,DL,%MOLD,%BE,%C,%GET,%L1NMB0,%HBRY
GETF Q:'$D(%FNAME)  Q:%FNAME=""  Q:'$D(^SCR(%SCRN,"P","NAME",%FNAME))
 S %NM=^SCR(%SCRN,"P","NAME",%FNAME) N %ECHO K %SCER D INIT
 I $D(%SCO) I (","_%SCO_",")[(","_%FNAME_",") S %MSC("OUT")=""
 I $D(%SCN) I (","_%SCN_",")[(","_%FNAME_",") K %MSC("OUT")
 K %L1GET I $D(%MSC("OUT")) S %L1GET=""
LGR U $P:(NOECHO:NOWRAP) K %TO,%FLL,%S,%L1DS,%SC S %TO="" ; W %ENG
 I '$D(%L1NMB),$D(%L1NMB0) M %L1NMB=%L1NMB0
 S %SAY=$G(%MSC("H")) X %XMSGN
 ;
 I '$D(%MSC("H")),$G(%MSC("GLOB"))?."^"1U.E D
 .N GLOB S GLOB=%MSC("GLOB") S:$E(GLOB)="^" GLOB=$E(GLOB,2,255)
 .I GLOB["]" S GLOB=$P(GLOB,"]",2,20)
 .I GLOB["|" S GLOB=$P(GLOB,"|",2,20)
 .;;S %SAY="" I '$D(^TABLs(GLOB,"NOPROG",%SCRN)) S %SAY=" <F9> - dlaha mipezp oekcr,"
 .S %SAY="" I $D(%MSC("CREAT")) S %SAY=$S(%ENGLISH:" UPDATE TABLE - <F9> ,",1:" <F9> - dlaha mipezp oekcr,")
 .S %SAY=%SAY_$S(%ENGLISH:" SEARCH BY NAME - <F6> , DISPLAY ALL - <F7> ",1:" <F7 > - dbvd , <F6> - my zlgzd itl yetig ") X %XMSGN
 ;
 I $D(%MSC("DO")) X %MSC("DO") Q:$G(%BS)
 S (%DIN,%MOLD)=$G(@%FNAME)
 S %XX=%MSC("X"),%YY=%MSC("Y") I '$D(%L1GET) S %INV=""
 X %POSIC S $Y=%YY,$X=%XX S %FL=""
 S %LS=%MSC("D") S %S=%DIN
 I $D(%L1SC(%SCRN,%FNAME)) S %S=%L1SC(%SCRN,%FNAME) I $G(%SCN)'[%FNAME S %L1GET=""
 I %MSC("RGS")="D" S %S=$TR(%S,"./","")
 I %MSC("RGS")="H",%MSC("D")'["/" S %S=$E(%S,$L(%S)-%LS+1,255)
 I %MSC("RGS")="H",%MSC("D")["/" G CIST
 I %MSC("RGS")="HH" S %S=$E(%S,$L(%S)-(%LS*%MSC("Y2"))+1,255)
 E  S %S=$E(%S,1,%LS)
CIST S CIST=$G(%MSC("S")) K:CIST="" CIST S %PRNEW=0
 M %L1NMB0=%L1NMB
 ;
 I %MSC("RGS")="E"!(%MSC("RGS")="N")!(%MSC("RGS")="EE") D  I '$D(%L1GET),%S'["==",$G(%MSC("DR")),$L($P(%S,"."))>(%MSC("D")-%MSC("DR")-1) D ER G LGR
 .S $X=%XX-1 I %MSC("RGS")="N" S CIST="0123456789+-.u*?"
 .K %BE,%FLINS N %HBRY S:%MSC("D")[">"!$D(%L1SCR(">")) %BE="E"
 .D  D ^%ZMSL K %INV,%FL,CIST
 ..S %XX=%MSC("X"),%YY=%MSC("Y")
 ..X %POSIC S $Y=%YY,$X=%XX
 .I $G(%MSC("DR"))>0,%S'["%" S %S=$J(%S,%MSC("DR")+1,%MSC("DR"))
 I %MSC("RGS")="H" S $X=%XX-1 K %FLINS D  D ^%L1ZMS K %INV,%FL,CIST
 .S:%MSC("D")[">"!$D(%L1SCR(">")) %BE="E"
 ;
 I %MSC("RGS")="HH" D HH
 ;
 I %MSC("RGS")="D" S $X=%XX S %L1DS=$TR(%S,"./:","") D ^%L1DAT S %S=%L1DAT1 ; LGR --> SET
 ;
 I %MSC("RGS")="T" S $X=%XX S %L1TS=$TR(%S,"./:","") D ^%L1TIME S %S=%L1TIME1 ; LGR --> SET
 ;-------- Q:$D(%L1GET)  S DL=%MSC("D")
 S DL=%MSC("D")
 I %MSC("RGS")="H" S %XX=%MSC("X")-DL
 S %XXXX=%XX,%YYYY=%YY
 X %XCL S:%TO="UP" %TO="END" I %TO="END" D VSV Q
 I $D(%L1SC(%SCRN,%FNAME)) S %S=%L1SC(%SCRN,%FNAME) K %L1GET,%L1SC(%SCRN,%FNAME) S %TO=""
 I ($D(%L1GET)) D VSV D REF,REF1 Q
 I %MSC("RGS")="N" S %S=+$TR(%S," ","")
 S @%FNAME=%S
 ;I ($D(%L1GET)) D VSV D REF,REF1 Q
 I DL[".",+%S,%MSC("RGS")="E"!(%MSC("RGS")="EE") S (%S,@%FNAME)=$TR($J(%S,+DL)," ",0) D VSV
 S %OLDTO=%TO ;I %TO="F9",$G(%MSC("C"))'?.P G IBUD
 I $G(%MSC("FNC"))[%TO,%TO'="",$G(%MSC("C"))'?.P G IBUD
 I $G(%MSC("GLOB"))?."^"1U.E D ^%L1SCRG I $D(%SC) D:$D(%SC("ER")) ER K %SC G LGR
 I $D(%MSC("NEW")),@%FNAME="",'$D(%L1GET),"PGDW"[%TO D ER K %SC G LGR
IBUD ;
 I $D(%MSC("C")),%MSC("C")'?.P S %NMOLD=%NM D  D:$G(%MSC("TO"))="PL" PL G:$G(%MSC("TO"))'="P" END D PS G END
 .S %NMOLD=%NM,YOLD=%YY
 .X %MSC("C")
 .S %NM=$G(%NMOLD),%YY=$G(YOLD)
 .Q
END ;
 I $D(%MSC("NEW")),$G(%FNAME)'="",$G(@%FNAME)="",'$D(%L1GET) D ER K %SC G LGR
 S %TO=$G(%OLDTO)
 ;;N %JJ,%A F %JJ=1:1:10 R *%A:0
 I $L($G(%FNAME)),$G(@%FNAME)="",$D(^SCR(%SCRN,"P","NAME",%FNAME,"KEY")) S %SC("ER")=1
 ;; W %ENG
 K %ECHO U $P:(NOECHO:NOWRAP) S %XX=%XXXX,%YY=%YYYY X %POSIC S $X=%XX,$Y=%YY
 D VSV
 I $D(%SC("ST"))!$D(%SC("ER")) D:$D(%SC("ER")) ER K %SC S:$G(%SC("ST"))="ER" @%FNAME=%MOLD G LGR
 S %DIN=$G(@%FNAME) D REF,REF1 X %XCL K %MSC,%L1SCR
 Q
 ;
ER ;
 X %XMSGV("ER") S @%FNAME=%MOLD
 Q
 ;
VSV U 0:(NOECHO:NOWRAP) X %POSIC,%XCL,%LIGHT
 S $X=%XX,$Y=%YY
 N VSV S VSV=$TR($G(@%FNAME),$C(10),"")
 I %MSC("RGS")="HH" D  G EV
 .N %L1GET,%TO,%OLDTO,%L1WH
 .W:%CVET %CV("YF")
 .S %L1GET="" D HH1(VSV)
 ;
 I %MSC("RGS")="H"!($$HBR(VSV)&($E(%MSC("RGS"))'="E")) S VSV=$$^%L1HB($$HBR^%L1FRM(VSV,DL))
 I '(%MSC("RGS")="H"!($$HBR(VSV)&($E(%MSC("RGS"))'="E"))) S VSV=$E(VSV,1,DL)
 I %CVET W %CV("YF")
 I DL["!",$L(VSV) W %CLI
 ;
 X %POSIC ;---
 I $G(%MSC("DR")) W $J(VSV,DL,%MSC("DR")) G EV
 I '$$ENG W $J(VSV,DL)
 I $$ENG W VSV_$J("",DL-$L(VSV))
EV X %XCL Q
 ;
PS ; D ^%L1SCA
 Q
 ;
PL ;
 Q
 ;
REF ;
 F %IR=1:1 Q:'$D(^SCR(%SCRN,"P","NAME",%FNAME,"KEY",%IR))  D
 .N VRB1,VRB2,REF1,REF2,I,ER S REF1=$P(^(%IR),"/\"),VRB1=$P(^(%IR),"/\",2)
 .S ER=0
 .F I=1:1:$L(REF1,",") S REF2=$P(REF1,",",I) I REF2?1U.E D
 ..I '$D(@REF2) S ER=1 Q
 ..I REF2="" S ER=1 Q
 .Q:ER
 .F I=1:1:$L(VRB1,",") S VRB2=$P(VRB1,",",I) I VRB2'="",$D(^SCR(%SCRN,"P","NAME",VRB2,"REF")) X:'$D(@VRB2)!'$D(%L1SCVRB) "S @VRB2="_$G(^SCR(%SCRN,"P","NAME",VRB2,"REF")) S %NN=$G(^SCR(%SCRN,"P","NAME",VRB2)) ;D ^%L1SCSAY
 .Q
 Q
REF1 ;
 Q:'$D(^SCR(%SCRN,"P","NAME",%FNAME,"REF1"))
 X "S "_^("REF1")_"=$G(@%FNAME)"
 Q
INIT ;
 K %MSC
 S %MSC("Y")=$P(^SCR(%SCRN,"P",%NM,"CRD"),",")
 S %MSC("X")=$P(^SCR(%SCRN,"P",%NM,"CRD"),",",2)
 S %MSC("RGS")=$P(^SCR(%SCRN,"P",%NM,"CRD"),",",3)
 S %MSC("D")=$P(^SCR(%SCRN,"P",%NM,"CRD"),",",4)
 S %MSC("DR")=$P(^SCR(%SCRN,"P",%NM,"CRD"),",",5)
 S %MSC("Y2")=$P($P(^SCR(%SCRN,"P",%NM,"CRD"),",",4),"*",2)
 S:%MSC("Y2")'>1 %MSC("Y2",%NM)=1
 ;I +%MSC("DR")=0 K %MSC("DR",%NM)
 S %MSC("RGS")=^SCR(%SCRN,"P",%NM,"TYP")
 S %MSC("S")=$G(^SCR(%SCRN,"P",%NM,"RANGE")) I %MSC("S")="" K %MSC("S")
 S %MSC("H")=$G(^SCR(%SCRN,"P",%NM,"HELP")) I %MSC("H")="" K %MSC("H")
 S %MSC("C")=$G(^SCR(%SCRN,"P",%NM,"MUMPS2")) I %MSC("C")="" K %MSC("C")
 S %MSC("DO")=$G(^SCR(%SCRN,"P",%NM,"MUMPS1")) I %MSC("DO")="" K %MSC("DO")
 I $D(^SCR(%SCRN,"P",%NM,"MUST")) S %MSC("NEW")="Y"
 S:$G(^SCR(%SCRN,"P",%NM,"FNC"))?1U.E %MSC("FNC")=^("FNC")
 I $G(^SCR(%SCRN,"P",%NM,"GLOB"))'?.P S %MSC("GLOB")=^("GLOB") D
 .S:$G(^("NLN"))?1N.N %MSC("NLN")=^("NLN")
 .S:$G(^("TOPB"))?1N.N %MSC("TOPB")=^("TOPB")
 .S:$G(^("VRB"))?1U.E %MSC("VRB")=^("VRB")
 .S:$D(^("CREAT")) %MSC("CREAT")=^("CREAT")
 .S:$D(^("NS")) %MSC("NS")=$G(^("NS"))
 .S:$D(^("CHECK")) %MSC("CH")=$G(^("CHECK"))
 .S:$D(^("RZD")) %MSC("RZD")=$G(^("RZD"))
 I $D(^SCR(%SCRN,"P",%NM,"OUTPUT")) S %MSC("OUT")=""
 Q
HH1(%S) ;
HH ;
 N %X1,%Y1,%X2,%Y2,%OLDTO,%LS I $D(%L1GET) S %L1WH=""
 S %LS=%MSC("D")
 S %X1=%XX-%LS,%X2=%XX-1,%Y1=%YY,%Y2=%Y1+%MSC("Y2")-1
 S %LS=%LS*%MSC("Y2") D ^%L1WH S %OLDTO=%TO
HH2 S %L1WH="" K %INV D ^%L1WH K %L1WH S %TO=%OLDTO
 Q
HBR(%TX) N %JJ,%OK S %OK=0 F %JJ=1:1:$L(%TX) I $A(%TX,%JJ)>95,$A(%TX,%JJ)<123 S %OK=1 Q
 Q %OK
 ;
ENG(STAM) ; 
 I $G(%ENGLISH) Q 1 
 I $G(%L1SC)="E" Q 1 
 Q 0
 
 
 
 
 
 
 
 
 
 
 
