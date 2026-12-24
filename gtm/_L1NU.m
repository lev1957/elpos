%L1NU ;                                [ 15.03.19 12:30 ] [ 03.03.09 12:18 ] [ 04.02.09 14:10 ] 
 ; %CLEAR=<NOT DEFINED> LESHAHZER MASAH BESOF
 ; %CLEAR=2 - LO LESHAHZER MASAH B SOF
 ; ^%L1NH - TEUD
 K INDEX N %STEC,KOD,%KODL1,%TOP,NOMER,%PRTCH,%SM,%SMY,%SMX,%SMI,%VETKA,%L1NSHL
 N %GLOB,%XF,%XL,%XU,%V,%K,%I,%I1,%L1I,%L1II,%INUR,%IND,%INDN,%L1NS,%LASTP,%SS,%NXS
 N %FLABC,%FIRST,%DRCT,%PRS,%PRV,%PREND,%PRFIN,%PRZPT,%RSTR,%LASTI
 N %L3VN,%L3VNM,%L3VTO,%L3VLL,%L3VMAC,%RST
 N %CHAST,%CHAST1L,%KODL1,%MAC1,%MAC11,%SSS,%L1OLD,%L3VLB
 N MACOLD
 S %SMI=1 S:$D(%L1("IND")) %SMI=%L1("IND")
 S:'$D(%L1("EU")) %L1("EU")=99 N %FIRST,%SS
 S:'$D(%L1("BE")) %L1("BE")=0
 S:'($D(%L1("FIRST"))#2) %L1("FIRST")=""
 S:'($D(%L1("US"))#2) %L1("US")=1 S %NN1=0 ; -COUNTER LINES TO PRINTER
 K %L1("RB") I $$HZGTOUCH^%L2MOUSE,'$D(%L1("NORB")) S %L1("RB")=""
 S %L1NSHL=0 S %DRCT=1 I $D(%L1("REV")) S %DRCT=-1
 K %MM S FLAG="",%UR=1,%PRZPT=0,%PRV=0,%PREND=0,INDEX="",NOMER=""
 S %VETKA=$P(MAC,"""",2),%RSTR=$G(%L1("HI")),%KAV="""""",%KAV1=""""
 S:%RSTR<1 %RSTR=16
 S %GLOB=MAC D FKOD S %UROV=%I-1
 S %XF="S %FIRST=%KAV1_$G(%L1(""FIRST""))_%KAV1"
 S %XL="S %LASTI=0 I $D(%L1(""LAST""))#2 I @%L1(""LAST"") S %LASTI=1"
 S %XU="X:$D(%L1(""US0""))#2 %L1(""US0"") S %USL=$S($D(%L1(""US""))#2:%L1(""US""),1:1)"
 S MAC1="%L1",MAC2="%L1OLD" D ^%S1GC1
 G PROV
CYC1 S %V=%MAC1,%V=$O(@%V),(%SS,%NXS)=$G(^(%NXN)),%V=%MAC1
 I MAC["^vrm($J" N %NNXN S %NNXN=%NXN N %NXN,%NXS D
 .S %NXN=$G(^vrm($J,%NNXN),"?????"),%NXS=""
 .S %NXS=$G(@MACOLD@(%NXN))
 I $D(%L1("SET"))#2 X %L1("SET") S %V=$O(@%V) S %V=%MAC1
 X %XU I @%USL D
 .N %STEP S %STEP=$S($D(%L1("RB")):3,1:1)
 .S %V=$O(@%V) S %K=%K+1,%I=%I+1,%L=%L+%STEP D PSTR
 .I '%PRFIN S %IND(%K)=%NXN I MAC["^vrm($J" S %INDN(%K)=%NNXN
 S %V=%MAC1 S %V=$O(@%V) S %V=%MAC1
 Q
PSTR ;
 I %L'<%RSTR S %PRFIN=1 Q
 I $D(%L1("TXT"))#2 S %V=%MAC1 X %L1("TXT") Q
 I $D(%L1("TXT1")) D  S %L1NS(%I)=$E(%L1NS(%I),1,$L(%L1NS(%I))-1) Q
 .N %L1NU
 .S %L1NS(%I)="" F %IJ=1:1:$L(%L1("TXT1"),"\/") S %L1NU=$P(%L1("TXT1"),"\/",%IJ) D  S %L1NS(%I)=$S(%ENGLISH:%L1NU(9)_" "_%L1NS(%I),1:%L1NS(%I)_%L1NU(9)_" ")
 ..X "S %L1NU(1)="_$P(%L1NU,"<>",1) S %L1NU(2)=$P(%L1NU,"<>",2)
 ..I '%L1NU(2),$D(%L1("T1")) S %L1NU(2)=$L($P(%L1("T1"),"|",$S('%ENGLISH:%IJ,1:$L(%L1("T1"),"|")-%IJ+1)))_%L1NU(2)
 ..I %L1NU(2)["H" S %L1NU(9)=$$W^%L1C($$HBR^%L1FRM(%L1NU(1),+%L1NU(2))) Q
 ..I %L1NU(2)["," S %L1NU(9)=$J(%L1NU(1),+%L1NU(2),$P(%L1NU(2),",",2)) Q
 ..I '%ENGLISH S %L1NU(9)=$J(%L1NU(1),+%L1NU(2)) Q
 ..I %ENGLISH S %L1NU(9)=%L1NU(1)_$J("",%L1NU(2)-$L(%L1NU(1))) Q
 S %KODL1=$S($D(%L1("TX"))#2:%L1("TX"),1:"")_$S($D(%L1("CD"))#2:$S(%L1("CD")=" ":"",%L1("CD")="":KOD_%NXN,1:%NXN),1:%NXN)
 I $G(MAC)["^l2mn(" S %KODL1=%KODL1-1,%L3VLL=38
 I '($D(^(%NXN))#2) S %L1NS(%I)=" <"_%NXN_"> " Q
 S %CHAST=$S($D(%L1("SS"))#2:$P(^(%NXN),%L1("SS"),$S($D(%L1("NR"))#2:%L1("NR"),1:1)),1:^(%NXN))
 I $D(%L1("CD")),%L1("CD")="I" Q
 S %LASTP=75-$L(%KODL1)-1 S %L1NS(%I)=$E(%CHAST,1,%LASTP)_" "_%KODL1
 Q
PROV U $P:(NOECHO:NOWRAP:NOESC)
 I $G(%L1("SORT")) G SORT
 I %TYPCRT="PC" D GET^%VIDEO("%VD",0,0,80,25,2)
 I $E(%TYPCRT,1,3)="VT5" W $C(27,91),";;;;;;;2$v"
 I $G(%L1("SORT")) G SORT
 S %SMY=$G(%L1("BE"))
 I %SMY<2 S %SMY=2
 I %SMY>20 S %SMY=20
 S %RSTR=22-%SMY
 N %SSS S %SSS="! mipezp oi` \\ NO DATA ! "
 I $D(%L1("NDMSG")) S %SSS=%L1("NDMSG") I $G(%ENGLISH),%SSS'["\\" S %SSS="\\"_%SSS
 I $D(@MAC)=0 X:'$D(%L1("ND")) "S %SAY=$P(%SSS,""\\"",1+%ENGLISH) X %XMSGV(1)" S FLAG="ND" G END1
 S FLAG="" S %MAC1=$S($F(MAC,"("):$E(MAC,1,$L(MAC)-1)_",",1:MAC_"(")
 S %PRS=$F(%MAC1,",")
BEGP ;
 K %L1 S MAC1="%L1OLD",MAC2="%L1" D ^%S1GC1
 S %K=0
 S %INUR=%UROV+(%PRS>0)
 X %XF S %MAC1=%MAC1_%FIRST_")"
 S %TOP(%UR)=1,%STEC(%UR,%TOP(%UR))=%MAC1_"!"_"0!"_$G(%SMI,1)
CYC K %L1NS U $P D GETPAR I $D(%FLABC) K %FLABC
 S %PRS=(%MAC1[",")
 I %PRS S %MAC11=$P(%MAC1,",",1,%UROV),%L1("MAC")=$P(%MAC1,",",1,%UROV)_")"
 I '%PRS S %MAC11=MAC_"(",%L1("MAC")=MAC
 I $D(%L1("T1")) S %HEAD=%L1("T1")
 I $D(%L1("T2"))#2 X %L1("T2")
 S %PRFIN=0 S %NXN=$O(@%MAC1,%DRCT) K %IND,%INDN
 S %I=0,%L=0
 F %I0=1:1 Q:%NXN=""  X %XL Q:%LASTI  D CYC1 Q:%PRFIN  S %NXN=$O(^(%NXN),%DRCT)
 S %COLI=%I I %PRFIN S %L1("MENU")=""
 I %K=0 G:%L1("EU")=98 END U $P S FLAG="ND" X:'$D(%L1("ND")) "W *7 S %SAY=$P(%SSS,""\\"",1+%ENGLISH) X %XMSGV(1)" G:$D(%L1("US",%UROV)) END1 S FLAG="" G:%UR>1 VVERX S FLAG="ND" G END1
 I %K=1,$D(%L1(1)),%L1("EU")'=%INUR!($G(%L1(1))=1) G:%PRV VVERX S %NOM=1 G NOM
 S %PRV=0
 S %LAST=$S($D(%IND(%K-%PRFIN)):%IND(%K-%PRFIN),1:"")
 I MAC["^vrm($J" S %LAST=$S($D(%INDN(%K-%PRFIN)):%INDN(%K-%PRFIN),1:"")
 G ZN
END S MAC=$P(%MAC1,",",1,%UROV)_")"
 I MAC["^vrm" D  K ^vrm($J)
 .S MAC=$S($F(MACOLD,"("):$E(MACOLD,1,$L(MACOLD)-1)_",",1:MAC_"(")_$P(MAC,",",2,20)
 I $E(NOMER,$L(NOMER))="," S NOMER=$E(NOMER,1,$L(NOMER)-1)
END1 U $P X %XCL K %GLOB,%L1I,%L1NS,%MAC1,%L1,%MACF,%K,%KOD,%I,%J,%IND,%INDN,%NXN,%NXS,%SIMB,%YES,%NOM,%SIMB,%SUB,%XF,%XL,%XU,%FIRST,%GLOB,%LASTI,%USL,%LAB,%LAST,%LASTP,%MAC11,%PRFIN,%PRS,%RSTR,%SHS,%VETKA,%KAV,%KAV1,%MACN
 K %L3VTO,%V3MAXY,%PRZPT,%PREND,%PRV,%INUR,%COLI,%HBR0,%L1XER,%L1NPRNT
 I $G(%CLEAR)=1 S %XX=0,%YY=%SMY-2 X %POSIC,%XCL,%chiste D REST G END2
 I $G(%CLEAR),$G(%CLEAR)<3 G END2
 I $G(%CLEAR)>2!'$G(%CLEAR) X %chista
 D REST I %RST G END2
END2 I $D(%ECHO) U $P:(ECHO:WRAP)
 K %SMY,%CLEAR Q
 ;-
KOT ;
 S %NN1=0 S %L1NSHL=%L1NSHL+1 I $D(%L1NPRNT("BEG")) W #
 I '$D(TSS)!'$D(TS0) D ^%L1TS
 D UDEV^%L1LPT(%L1NUDEV) S %TIM=$ZD($H,"24:60") W !,%L1NSHL,$TR(" sc ",TS0,TSS),?20,%TIM_$TR(" :dry  ",TS0,TSS)_$$^%L1DC($H,1)_$TR(" :g""ec zwtd jix`z",TS0,TSS),!
 S %AT=$$^%L1HEAD("") I $L(%AT) S %ST=%L1OUT("MDP","B")_$$CENTRB^%L1FRM($TR($TR(%AT,"#_",""),TS0,TSS),%L1OUT("MDP","GWPC"))_%L1OUT("MDP","N") W !,%ST,!
 I $D(%L1("T3")) X %L1("T3")
 I $D(%L1("T1")) D KAV W !?$G(%L1NPRNT("SM")),$TR(%L1("T1"),TS0,TSS) D KAV W !
 Q
ENDP I $D(%L3VTO("EXCEL")) D EXCEL G ENDP1
 D UDEV^%L1LPT(%L1NUDEV) D:$D(%L1("T1")) KAV
 S %DEV="%L1NUDEV" D CLOSE^%L1LPT
ENDP1 K ^L1NUPC($P),%GETIN U $P S %GET=" <ENTER> . dnlyed dlert " D N^%L1GET S FLAG="PC" G END1
 ;*
KAV ;
 W !?$G(%L1NPRNT("SM")),$TR($J("",$L(%L1("T1")))," ","-")
 Q
FKOD ;
 S KOD="" S KOD1=$P($P(%GLOB,"(",2),")") S:$E(KOD1)="""" KOD1=$P(KOD1,"""",2)
 F %I=2:1 Q:$P(%GLOB,",",%I)=""  S %KOD=$P(%GLOB,",",%I) S:%KOD["""" %KOD=$P(%KOD,"""",2) S KOD=KOD_%KOD
 S:%UR>1 INDEX=%KOD I $E(KOD,$L(KOD))=")" S KOD=$E(KOD,1,$L(KOD)-1)
 S KOD1=KOD1_KOD
 Q
%PAR ;
 ;T1,T2,TXT,TXT1,FIRST,LAST,BU,TX,SS,NR,US,US0,US1,CD,BE,SET,NOM
 Q
ZN ;
 K %P
 I $D(%L1NPRNT("ABC")) S %BS=0 D  K %L1NS S FLAG="PC" G:$D(%FLABC) CYC G:%NXN=""!%LASTI ZNABC G PRAVO ; *** LEV 11.03
 .S %SAY=" ... oeinl oznd `p` " X %XMSGN
 .I $D(%FLABC) K ^L1NUPC($P)
 .S %MAC1=$P(%STEC(%UR,1),"!",1)
 .S %NN="",%L1II=0 F  S %NN=$O(%L1NS(%NN)) Q:%NN=""  D  S %L1II=%L1II+1,^L1NUPC($P,%ABC_$J(%L1II,5))=%L1NS(%NN)
 ..S %ABC=$TR($$INV^%L1FRM($E(%L1NS(%NN),1,$L(%L1NS(%NN))-%L1NPRNT("ABC")))," ","")
 ..S %ABC=$E(%ABC,1,10),%ABC=%ABC_$J("",10-$L(%ABC))
 G ZN1
ZNABC I $D(%L3VTO("EXCEL")) G ENDP
 S %DEV="%L1NUDEV" D OPEN^%L1LPT G:%EROP END1
 S %SAY=" ... dlerta zqtcn " X %XMSGN
 I '$D(TSS)!'$D(TS0) D ^%L1TS
 D KOT S %L1NPRNT("BEG")=2
 S %NN="",%NN1=0 D UDEV^%L1LPT(%L1NUDEV) F  S %NN=$O(^L1NUPC($P,%NN)) Q:%NN=""  D
 .N %A S %A=$TR($G(^(%NN)),TS0,TSS)
 .W !?$G(%L1NPRNT("SM")),%A S %NN1=%NN1+1 I %NN1>%L1NPRNT D KOT
 G ENDP
 ;
ZN1 ;
 I $D(%L3VTO("EXCEL")) D  G:$G(%L1NPRNT("BEG"))=1 CYC K %L1NS U $P S FLAG="PC" G:%NXN=""!%LASTI ENDP G PRAVO
 .I '$D(%L1NPRNT("BEG")) K ^L1NUPC($P) S %L1NPRNT("BEG")=1,%NN1=1 Q
 .I $G(%L1NPRNT("BEG"))=1 S %L1NPRNT("BEG")=2
 .S %NN="" F  S %NN=$O(%L1NS(%NN)) Q:%NN=""  S ^L1NUPC($P,%NN1)=%L1NS(%NN) S %NN1=%NN1+1
 ;
 I $G(%L1NPRNT("BEG"))=1 S %L1NPRNT("BEG")=2
 I $G(%L1NPRNT) S %BS=0 D  G:$G(%BS) END1 G:$G(%L1NPRNT("BEG"))=1 CYC K %L1NS U $P S FLAG="PC" G:%NXN=""!%LASTI ENDP G PRAVO ; *** LEV 11.03
 .I '$D(%L1NPRNT("BEG")) D  S %L1NPRNT("BEG")=1 S:$G(%EROP) %BS=1 Q
 ..S %DEV="%L1NUDEV" D OPEN^%L1LPT Q:%EROP
 ..D KOT S %MAC1=$P(%STEC(%UR,1),"!",1)
 .D UDEV^%L1LPT(%L1NUDEV) S %NN="" F  S %NN=$O(%L1NS(%NN)) Q:%NN=""  W !?$G(%L1NPRNT("SM")),$TR(%L1NS(%NN),TS0,TSS) S %NN1=%NN1+1 I %NN1>%L1NPRNT D KOT
 ;
 S %L3VMAC="%L1NS",%L1NUV("UROV")=%UROV
 D ^%L3VIEW
 ;;D REST
PP ;
 I $D(%L1("PRINT","ABC"))!($G(%L3VTO)="P") D  G:$G(%TO)="END" END K %L1("PRINT") S %L1NPRNT=48,%NN1=0 D SM G ZN
 .N %GET,%GETIN,%S D ^%L1TS I $D(%L1("PRINT","NOZAPR"))!$G(%L1("SORT")) S %S=$S($D(%L1("PRINT","ABC")):2,1:1) G ZPP1
ZPP .S %GETIN=1,%GET=" 2 - iza`tl` xcq itl ,1 - ixnep xcq itl qitcdl" D N^%L1GET Q:%TO="END"
ZPP1 .I %S'=1,%S'=2 W *7 G ZPP
 .I %S=2 S %L1NPRNT("ABC")=$G(%L1("PRINT","ABC"),8),%FLABC=""
 .I $D(%L1("T1")) S %GET="<ENTER> - qitcdl , 97 - EXCEL-l uaew oikdl " D N^%L1GET D ^%L1TS S:%S=97 %L3VTO("EXCEL")=""
 I $D(%L1("PRINT")),%L3VTO="VVERX" S %GET=" 99 - qitcdl ,97 - EXCEL-l uaew oikdl " D N^%L1GET K %L1("PRINT") D ^%L1TS I %S=99!(%S=97) S %L3VTO="P" S:%S=97 %L3VTO("EXCEL")="" G PP
 K %L1("PRINT")
 I $G(%L3VTO)="TIME" S FLAG="TIME" G END1
 I $G(%L3VTO)="F8" G SORT
 I $G(%L3VTO)'="" G %L1NU3
 ; OBR
NOMER ;
 S %NOM=%K+%L3VN-%COLI,%PREND=0
 S $P(%STEC(%UR,%TOP(%UR)),"!",3)=%L3VN
VVOD ;
 ; I %L3VTO="." S %PREND=1,%PRTCH=""
 ;I %NOM="" G AVAR
 ;I %NOM="." S FLAG="." S MAC=$S($P(%MAC11,"(",2)'="":%MAC11_")",1:MAC) G END1
NOM ;
NOM1 S %UR=%UR+1 S:%PRS %UROV=%UROV+1 S:%UROV'<%L1("EU") %PREND=1
 K %L3VLL
 S %NOMMENU="%IND(+%NOM)" K %SMI
 S %MAC1=%MAC11_$S(%PRS:",""",1:"""")_@%NOMMENU_"""," S %PRS=1
 S KOD=KOD_@%NOMMENU,INDEX=@%NOMMENU,INDEX("N")=+%NOM
 I $D(%L1("US1"))#2 X %L1("US1")
 G:'%PREND BEGP
 G END
%L1NU3 ; [ 08/11/91  5:18 PM ]
AVAR ;
 I "./u"'[%L3VTO G SERV
 S %GET="? (l/k) yetigd seq++0,40,HH,I#k++1,H,I++lk" D ^%L1GET S %YES=(%S="k") K %S
 I $G(%XMSG(0),1)>1 S %GET=" END OF SEARCH ? ++0,40,EE,I#Y++1,E,I++YN" D ^%L1GET S %YES=(%S="Y") K %S
 I %YES S FLAG="AB" X %XCL G END1
 X %XCL G:'%YES CYC
 G AVAR
SERV G LEVO:%L3VTO="PGUP",PRAVO:%L3VTO="PGDW",VVERX:%L3VTO="VVERX" G CYC
LEVO ;
 S %SSS="! z`fd dnxa mipezp zligz \\ BEGINING OF DATA ! "
 I %TOP(%UR)=1 U $P W *7 S %SAY=$P(%SSS,"\\",1+%ENGLISH) X %XMSGV(1) G LV
 K %STEC(%UR,%TOP(%UR)) S %TOP(%UR)=%TOP(%UR)-1
LV S %MAC1=$P(%STEC(%UR,%TOP(%UR)),"!",1)
 S %K=$P(%STEC(%UR,%TOP(%UR)),"!",2) G CYC
PRAVO ;
 S %SSS="! z`fd dnxa mipezpd seq \\ END OF DATA ! "
 I %NXN=""!%LASTI,$G(%L1NPRNT("BEG"))=2 G CYC
 I %NXN=""!%LASTI U $P W *7 S %SAY=$P(%SSS,"\\",1+%ENGLISH) X %XMSGV(1) G CYC
 S %TOP(%UR)=%TOP(%UR)+1 S %SMI=1
 S %MAC1=%MAC11_$S(%PRS:",""",1:"""")_%LAST_""")"
 S %STEC(%UR,%TOP(%UR))=%MAC1_"!"_(%K-1)_"!"_$G(%L3VN,1) S %K=%K-1 G CYC
VVERX ;
 I '$D(%L1("BU")),%UR=1 S FLAG="^" G END1
 S %PRZPT=0 S %GLOB=%MAC1 D FKOD S %UROV=%I-1 K %L3VLL
 I %UROV=1 S FLAG="^" G END1
 I $D(%L1("BU")) I %UROV-1=%L1("BU") S FLAG="^" G END1
 K %STEC(%UR) S %UR=%UR-1,%UROV=%UROV-1,%INUR=%INUR-1 I %UROV>1 S %UROV=%UROV-1
 S %MAC1=$P(%STEC(%UR,%TOP(%UR)),"!",1) S %K=$P(%STEC(%UR,%TOP(%UR)),"!",2),%SMI=$P(%STEC(%UR,%TOP(%UR)),"!",3) D GETPAR,REST K %SM,%SMY G CYC
 Q
GETPAR ;
  F %I=1:1 Q:$P($T(%PAR+1),",",%I)=""  S %PAR=$P($T(%PAR+1)," ;",2),%L1I=$P(%PAR,",",%I) I $D(%L1(%L1I))>0 S %L1(%L1I)=$S($D(%L1(%L1I,%INUR)):%L1(%L1I,%INUR),1:%L1(%L1I))
  S:$D(%L1("BE")) %SMY=%L1("BE")
  I $D(%L1("LEFT")) S %SM=%L1("LEFT")
  I $D(%L1("WD")) S %L3VLL=%L1("WD")
  Q
REST ;
 S %RST=0
 ;;I %TYPCRT="PC",$D(%VD)!$D(^P1VIDEO(%L3MYDVN)) D PUT^%VIDEO("%VD",0,0,80,25,2) S %RST=1 Q
 I %TYPCRT="PC" D PUT^%VIDEO("%VD",0,0,80,25,2) S %RST=1 Q
 I $E(%TYPCRT,1,3)="VT5",$P'["/pts" W $C(27,91),";;;;2;;;$v" S %RST=1 Q
 I $D(%SCRN) D A^%L1SC
 Q
SM Q:'$D(%L1("TXT1"))  Q:$D(%L1NPRNT("SM"))
 N %II,%L,%L2 S %L=0 F %II=1:1:$L(%L1("TXT1"),"\/") D
 .N %A S %A=$P(%L1("TXT1"),"\/",%II)
 .S %L2=$P(%A,"<>",2) I '%L2,$D(%L1("T1")) D
 ..S %L2=$L($P(%L1("T1"),"|",%II))
 .S %L=%L+%L2+1
 S %L1NPRNT("SM")=80-%L\2-1
 I %L1NPRNT("SM")<0 S %L1NPRNT("SM")=0
 Q
SORT ;
 D SORT1
 X %chista S %L1OLD("SORT")="",%L1("SORT")="" G PROV
 ;
SORT1 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,MAC,%L1,MACOLD,%DRCT) D ^%L1C
 Q:'($D(%L1("SORT"))#2)
 I '$D(%L1("SORT","HEAD")),$D(%L1("T1")) S %L1("SORT","HEAD")=%L1("T1")
 I '$D(%L1("SORT","MASTER")) S %L1("SORT","MASTER")=1
 S GLB=$S($D(MACOLD):MACOLD,1:MAC) Q:'$D(%L1("SORT","HEAD"))
 S N="" F  S N=$O(%L1("DO",N)) Q:N=""  I N?."%"1U.E S @N=%L1("DO",N)
 S STG=%L1("SORT","HEAD")
 I $G(%L1("SORT")) D  G SORT2
 .S %I=%L1("SORT")
 .I $G(%L1("SORT","MASTER")) D
 ..N A S A=%L1("SORT","MASTER")
 ..S %L1("SORT","MASTER")=%L1("SORT")
 ..S %L1("SORT")=A
 S M(0)=" : oeinl oezp xegal `p "
 S M(1)=" d ` i v i "
 S J=1 K MI
 F I=1:1:$L(STG,"|") D
 .S J=J+1
 .S M(J)=$$SPA^%L1FRM($P(STG,"|",$L(STG,"|")-I+1))
 D  Q:%I=1
 .N MAC
 .S MAC="M",%L2MN("NOCLB")=1
 .S %L2MN("TOP")=$G(%L1("BE"),6)+4,%L2MN("TOP0")=%L2MN("TOP")-1
 .S %L2MN("CVB")="BCB"
 .S %CLEAR=""
 .D ^%L2MENU
 S %I=%I-1
SORT2 ;
 S TYPS=$G(%L1("SORT",%I))
 I TYPS="",$D(%L1("TXT1")) S TYPS=$P($P(%L1("TXT1"),"\/",$L(%L1("TXT1"),"\/")-%I+1),"<>",2)
 I TYPS="" S TYPS="E"
 K ^vrm($J) N %NXN,%NXS
 S N="" F J=1:1 S N=$O(@GLB@(N)) Q:N=""  D
 .S A=$G(^(N)) S %NXN=N,%NXS=A
 .I $D(%L1("SET"))#2 X %L1("SET")
 .I $G(@GLB@(N))
 .S TX=$$TXT(A)
 .S IND=$TR($$SPA^%L1FRM($P(TX,"|",$L(STG,"|")-%I+1)),"""","")
 .I TYPS["H" S IND=$$INV^%L1FRM($$HBR^%L1FRM(IND,10))_$TR($J(J,5)," ",0)
 .I TYPS="D"!(IND?2N1"."2N1"."2N)!(IND?2N1"."2N1"."4N)!(IND?2N1"/"2N1"/"2N)!(IND?2N1"/"2N1"/"4N) D  G SORTV
 ..S IND=$J($$^%L1DC(IND,3),10)_$TR($J(J,5)," ",0)
 .I TYPS'["H",TYPS'["D" S IND=$J(IND,10)_$TR($J(J,5)," ",0)
SORTV .S ^vrm($J,IND)=N
 S MACOLD=GLB,MAC="^vrm($J)"
SORTD S %DRCT=1 I $G(%L1("SORT","DIR")) S %DRCT=%L1("SORT","DIR") Q
 I $G(%L1("SORT")),'$G(%L1("SORT","DIR")) S %DRCT=1 Q
 S %GETIN=1,%GET="2 - dlrnln ,1 - dhnln oiinl"
 D N^%L1GET I %S'=1,%S'=2 W *7 G SORTD
 S %DRCT=$S(%S=1:1,1:-1)
 Q
TXT(TXT) ;
 I '$D(%L1("TXT1")) Q TXT
 N %TX
 D  Q $E(%TX,1,$L(%TX)-1)
 .N %L1NU
 .S %TX="" F %IJ=1:1:$L(%L1("TXT1"),"\/") S %L1NU=$P(%L1("TXT1"),"\/",%IJ) D  S %TX=$S(%ENGLISH:%L1NU(9)_"|"_%TX,1:%TX_%L1NU(9)_"|")
 ..X "S %L1NU(1)="_$P(%L1NU,"<>",1) S %L1NU(2)=$P(%L1NU,"<>",2)
 ..I '%L1NU(2),$D(%L1("T1")) S %L1NU(2)=$L($P(%L1("T1"),"|",$S('%ENGLISH:%IJ,1:$L(%L1("T1"),"|")-%IJ+1)))_%L1NU(2)
 ..I %L1NU(2)["H" S %L1NU(9)=$$HBR^%L1FRM(%L1NU(1),+%L1NU(2)) Q
 ..I %L1NU(2)["," S %L1NU(9)=$J(%L1NU(1),+%L1NU(2),$P(%L1NU(2),",",2)) Q
 ..I '%ENGLISH S %L1NU(9)=$J(%L1NU(1),+%L1NU(2)) Q
 ..I %ENGLISH S %L1NU(9)=%L1NU(1)_$J("",%L1NU(2)-$L(%L1NU(1))) Q
 Q
EXCEL ;
 N I,J,N,PZ,MD,MP
 Q:'$D(%L1("T1"))
 I %L1("T1")[":",%L1("T1")'["|" S %L1("T1")=$TR(%L1("T1"),":","|")
 K ^TREPK($P) N N,I,J,MP,PZ,KOT
 S KOT(1)=$TR($S($E(%L1("T1"))="|":"",1:"|")_%L1("T1")_$S($E(%L1("T1"),$L(%L1("T1")))="|":"",1:"|"),"|","*")
 S J=0,PZ=0 F  S PZ=$F(KOT(1),"*",PZ) Q:PZ'>0  D
 .S J=J+1,MP(J)=PZ-1 I J>1 S MD(J-1)=MP(J)-MP(J-1)-1
 S N="",I=0 F  S N=$O(^L1NUPC($P,N)) Q:N=""  D
 .S I=I+1 S ^TREPK($P,I)=$$HBR^%L1FRM(^L1NUPC($P,N),$L(%L1("T1")))
 .F J=2:1 Q:'$D(MP(J))  S $E(^TREPK($P,I),MP(J)+1)="*"
 .S ^TREPK($P,I)=$$INVD^%L1FRM(^TREPK($P,I),"*","*")
 ;
 S KOT(1)=$E($$INVD^%L1FRM(KOT(1),"*","*"),2,255)
 F I=1:1 Q:'$D(^TREPK($P,I))  S ^TREPK($P,I)=$E(^TREPK($P,I),2,255)
 S PRM(1)="~"
 F J=$O(MD(999),-1):-1:1 Q:'$D(MD(J))  S PRM(1)=PRM(1)_"H,"_MD(J)_",0*"
 S PRM(1)=$E(PRM(1),1,$L(PRM(1))-1)
 D ^%L1PCEX
 Q
 
