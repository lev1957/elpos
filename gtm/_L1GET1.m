%L1GET ;*** SCREEN INPUT ; [ 04/19/99  9:15 AM ] [ 04/05/99  3:54 AM ] [
 ;%GET="**SAY**++%YY,%XX{,SHRIFT1}{,I},{R}#**DEFAULT**++%LS,SHRIFT2{,I}{++CIST}<++HELP><++^FILE\FILE(1)\FILE(2)\FILE(3)\FILE(4)\FILE(5)\/RZD><++%CMD>
 ;     SHRIFT1=HH ! HE ! EH ! EE { E - ENGLISH, H - HEBREW
 ;     SHRIFT2=H ! E ! D ! T
 ;     I - INVERS LIGHT FLAG
 ;     %LS - LENGTH OF ANSWER
 ;     CIST - CHARACTERS AVALAIBLE SET
 ;     FILE - GLOBAL  NAME  TO FIND %S
 ;     FILE(1) - LENGTH OF GLOBAL INDEX
 ;     FILE(2) - LENGTH OF TEXT
 ;     FILE(3) - TOP BOUNDARY OF WINDOW
 ;     FILE(4) - IF ["V" LOOK UP TEXT
 ;               IF ["P" CHECK INTO TABLE
 ;               IF ["C" CREAT INTO TABLE
 ;     FILE(5) - HEAD OF CREAT TABLE
 ;     %CMD - MUMPS STATEMENTS
 ;I %HELP="-" - NO SHOW HELP
 I '$D(%OPT) D ^%L1C
 U $P:(NOECHO:NOWRAP) N %FLINS
Z0 N J,X1,X2,Y1,Y2,%ECHO,%SAY,%HH0,%LS,%LS0,%LS1,%INV,%RB,%GETOLD,%YYGET
 N %XX,%YY,%XX1,%HH,%L1DS,%S1,%SS,%L1RBCL
 N FILE,RZD,%HELP,%XX0,%YY0,%XXX,%YYY
 N %ZMSFO,%ZMSLO,CIST
 S %ZMSFO=$G(%ZMSF,"%L1GET"),%ZMSLO=$G(%ZMSL)
 S %S=$P($P(%GET,"#",2,100),"++"),F7=0,%TO=""
Z S %SAY=$P(%GET,"#",1) S %L1GETR=""
 X %XCL X %XMSG K %L1GETR
 ;
 S %ZMSL=%ZMSLO I %ZMSFO'="%L1GET" S %ZMSF=%ZMSFO
 S %LS0=$L($TR($P(%SAY,"++"),"{}",""))
 S %HH0=$P($P(%SAY,"++",2),",",3) ;;I %ENGLISH S %HH0="EE"
 S %XX0=$P($P(%SAY,"++",2),",",2) S %YY0=$P($P(%SAY,"++",2),",")
 S %RB=$P($P(%SAY,"++",2),",",5)
 ;
 S %SS=$P(%GET,"#",$L(%GET,"#"))
 I $E(%SS,1,3)="+++",$E(%SS,1,4)'="++++" S %S="+",%SS=$E(%SS,2,$L(%SS))
 S CIST=$P(%SS,"++",3) I CIST="" K CIST
 S (%LS,%LS1)=$P($P(%SS,"++",2),",") S %LS=+%LS
 S %HH=$P($P(%SS,"++",2),",",2)
 S %INV=$P($P(%SS,"++",2),",",3)
 S %HELP=$P(%SS,"++",4)
 S FILE=$P($P(%SS,"++",5),"\",1)
 S FILE(1)=$P($P(%SS,"++",5),"\",2) I FILE'="",FILE(1)="" S FILE(1)=%LS
 S FILE(2)=$P($P(%SS,"++",5),"\",3) I FILE'="",FILE(2)="" S FILE(2)=20
 S FILE(3)=$P($P(%SS,"++",5),"\",4) I FILE'="",FILE(3)="" S FILE(3)=+$P(%SAY,"++",2)+3
 S FILE(4)=$P($P(%SS,"++",5),"\",5)
 S FILE(5)=$P($P($P(%SS,"++",5),"\",6),"/")
 S RZD=$P($P(%SS,"\/",2),"++") I RZD="" S RZD="/\" ;"\/"
 I FILE'="",%HELP="" S %HELP=" <ESC> - d`ivi ,<F7 > e` * - dbvd "_$S(FILE'["(":", <F6> e` ? - my zlgzd itl yetig ",1:"")
 I %HELP'="",'$D(%L1GET),%HELP'="-" D
 .N %SAY,%XX,%YY,%XX0,%YY0 S %SAY=%HELP X %XMSGN
 S %CMD=$P(%SS,"++",6)
 I %RB="R"!($G(FILE(4))["V") D
 .N %XXX,%YYY
 .S %XXX=%XX,%YYY=%YY
 .I $E(%HH0)="E" S X1=%XX-1,X2=%XX0+%LS0+%LS1+2 I $G(FILE(4))["V" S X2=X2+FILE(2)+2
 .I $E(%HH0)="H" S X1=%XX0-%LS0-%LS1-2,X2=%XX0+2 I $G(FILE(4))["V" S X1=X1-FILE(2)-3
 .I X1<1 S X1=1
 .I X2>79 S X2=79
 .S Y1=%YY,Y2=%YY+2
 .S %XX=X1+1 X %POSIC W $J("",X2-X1-1)
 .S %XX=%XXX,%YY=%YYY
 .Q
 K:%INV'["I" %INV D VSV
 X %XCL X %XMSG
 I %RB="R" D ^%L1RBUA ;RBUA1^%L3MENU
 ;S %LS1=%LS
 I %HH="H"!(%HH="E"),$E(%HH0)="H",$D(%L1GET) D  G EN
 .K %XX1 S %S1=%S I %TYPCRT'["VT5" S %SAY=$J(%S,%LS)_"++"_%YY_","_$S(%HH="E":%XX-%LS-1,1:%XX-1)_","_%HH X %XMSG Q
 .W $C(27,91)_(%YY+1)_";"_(%XX-%LS)_"H" W $C(27,91)_(%YY+1)_";"_(%XX-%LS)_";"_(%YY+1)_";"_(%XX-%LS+(%LS-$L(%S)))_"$z" W:$L(%S) %S
 I $E(%HH0)="E" S %XX=%XX+%LS0+1 S:%XX+%LS>79 %XX=79-%LS-1 S:%HH="H" %XX=%XX+%LS+1
 I %HH="E" S:$E(%HH0)="H" %XX=%XX-%LS-1 S:%XX+%LS>79 %XX=79-%LS S:%XX<0 %XX=0 S %XX1=%XX X %POSIC S $X=%XX,$Y=%YY D  S %S1=%S G EN
 .N:$A(%S)<96&'$D(%GET("H")) %HBRY D ^%ZMSL
 I %HH="H" S $X=%XX-2,$Y=%YY S %XX1=%XX-%LS-1 D ^%L1ZMS S %S1=%S G EN
 I %HH="D" S %L1DS=%S S %XX=%XX-$S(%ENGLISH:-2,1:8)-1 S:%XX+%LS>79 %XX=79-%LS S:%XX<0 %XX=0 X %POSIC S %XX1=%XX S $X=%XX-1,$Y=%YY D ^%L1DAT S %S1=%L1DAT1 G EN
 I %HH="T" S %L1DS=%S S %XX=%XX-$S(%ENGLISH:-2,1:8)-1 S:%XX+%LS>79 %XX=79-%LS S:%XX<0 %XX=0 X %POSIC S %XX1=%XX S $X=%XX-1,$Y=%YY D ^%L1TIME S %S1=%L1TIME1 G EN
EN G:$G(%TO)="END" END I $D(%L1GET) G END
 I %LS1[".",%HH="E",+%S S (%S,%S1)=$TR($J(%S,%LS1)," ",0) S %XX=%XX1 X %POSIC W %S1
 I $G(%TO)="F6"!($G(%TO)="F7")!((%S="*")!(%S="?")&($G(%TO)="")),FILE'="" S %REST=1 D  D:%REST PUT S:'$D(%L1GET)&($G(%S)'="") %L1GET="E" G Z
 .N %GET
 .N %XXX,%YYY S:%S="*"&($G(%TO)="") %TO="F7",%S="" S:%S="?"&($G(%TO)="") %TO="F6",%S=""
 .S %XXX=%XX0,%YYY=%YY0
 .N STRING,FLAG,%CLEAR,%XX S %CLEAR=1,%YYGET=%YY S F7=1
 .D GET S %REST=1
 .D @$S($G(%TO)="F7":"DAFUS^%L3MBGS",1:"POISK^%L3MBGS") I $G(FLAG)'=""!'$D(STRING) S %S="",%XX=%XXX,%YY=%YYY Q
 .S %S=STRING S %XX=%XXX,%YY=%YYY
 I %CMD'="" X %CMD
 I FILE'="",FILE(4)["P",%S'="",'$D(@FILE@(%S)) S %GETOLD=%GET S %REST=0 D  D:%REST PUT S %GET=%GETOLD X "I '$D(%L1GET),$G(%S)'="""",$D(@FILE@(%S))" S:$T %L1GET="E" G Z
 .I FILE(4)'["C" X %XMSGV("ER") S %S="" Q
 .S %YYGET=%YY D GET
 .N (%XMSG,%UPRCOD,%XMSGV,%XMSGN,%YY,%XX,FILE,%S,%REST,%TO,GVIDEO) D ^%L1C
 .S STRING=%S
 .S %GET="99 - miwdl . miiw `l" D N^%L1GET I %S'=99 X %XMSGV("ER") S %S="" Q
 .N GLOB S GLOB=$E(FILE,2,20) I $D(^TABLs(GLOB)) D  G F
 ..I $D(^TABLs(GLOB,"PROG")) D  Q
 ...S %PROG=^("PROG")
 ...N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%PROG,GVIDEO,STRING,GLOB) D ^%L1C S:$L(STRING)&$D(^TABLs(GLOB,"KEY")) @^("KEY")=STRING N GLOB D @%PROG
 ..D I^%L1TABL
 .S NSNAME=$G(FILE(5)) D ^%L1SCS
F .S %REST=1 S %S=STRING Q
END I $D(%XX1),$G(%INV)'="II" S %XX=%XX1 X %XCL,%LIGHT,%POSIC W $S($G(%HH)="E":%S1_$J("",%LS1-$L(%S1)),1:$J(%S1,%LS1)) X %XCL
 ;I '$G(F7) D VSV
 ;;I %ENGLISH S %S=$$CAPIT(%S)
 D VSV
 K %HH,%HH0,%SAY,CIST,%LS,%SAY,%INV,%RB,%GET,%GETIN,%GETHB,%FLINS,%ZMSF,%ZMSL
 I $G(%L1GET)="E" K %L1GET
 Q
 ;-
N ; VNIZU
 S %ZMSF=""
 I '$D(%POSIC)!'$D(%ENGLISH) D ^%L1C
 I %ENGLISH G NE
 N %ECHO U $P:(NOECHO:NOWRAP)
 X %XCL S %XX=0,%YY=24 X %POSIC W %chists
 N %SS S %SS=$P(%GET,"#",2),%GET=$P(%GET,"#",1)
 N %LS S %LS=+%SS I %LS'>0 S %LS=2
 D HX I $D(^mbg1($P,"H")) S ^mbg1($P,"H")=0 ;-- LEADKEN HELP B- ^%L3MBG
 ;S %GET=$P($G(%GET),"++")_"++23,"_(80-%XXX)_",HH#"_$G(%GETIN)_"++"_%LS_",E,I" G %L1GET
 S %GET=$P($G(%GET),"++")_"++24,"_(80-%XXX)_",HH++MB,WF#"_$G(%GETIN)_"++"_%LS_","_$S($D(%GETHB):"H",1:"E")_",I" G Z0 ;%L1GET
V ; VERHU
 S %ZMSF=""
 I '$D(%POSIC)!'$D(%ENGLISH) D ^%L1C
 I %ENGLISH G VE
 N %ECHO U $P:(NOECHO:NOWRAP)
 S %XX=0,%YY=0 X %POSIC W %chists
 N %SS S %SS=$P(%GET,"#",2)
 N %LS S %LS=+%SS I %LS'>0 S %LS=2
 D HX
 S %GET=$P($G(%GET),"++")_"++0,"_(80-%XXX)_",HH++RB,WF#"_$G(%GETIN)_"++"_%LS_",E,I" G Z0 ;%L1GET
NE ; VNIZU ENG
 S %ZMSF=""
 I '$D(%POSIC) D ^%L1C
 N %ECHO,%HBRY U $P:(NOECHO:NOWRAP)
 S %XX=0,%YY=24 X %POSIC W %chists
 N %LS S %LS=+$P(%GET,"#",2) I %LS'>0 S %LS=2
 S %GET=$P(%GET,"#")
 S %GET=$P($G(%GET),"++")_"++24,5,EE++MB,WF#"_$G(%GETIN)_"++"_%LS_",E,I" G Z0 ;%L1GET
VE ; VERHU ENG
 S %ZMSF=""
 I '$D(%POSIC) D ^%L1C
 N %ECHO,%HBRY U $P:(NOECHO:NOWRAP)
 S %XX=0,%YY=0 X %POSIC W %chists
 N %LS S %LS=+$P(%GET,"#",2) I %LS'>0 S %LS=2
 S %GET=$P(%GET,"#")
 S %GET=$P($P($G(%GET),"++"),"#")_"++0,5,EE++RB,WF#"_$G(%GETIN)_"++"_%LS_",E,I" G Z0 ;%L1GET
 Q
VSV I $G(FILE(4))["V" D
 .N %XXX,%YYY,%TBL
 .S %XXX=%XX0,%YYY=%YY0
 .N %SAY
 .I $E(%HH0)="E" S %XX=%XX0+%LS0+%LS1+5
 .I $E(%HH0)="H" S %XX=%XX0-%LS0-%LS1-2
 .I $L($G(FILE))>2,$D(^TABLs($E(FILE,2,20),"VSV")),$L(%S) S @("%TBL="_^TABLs($E(FILE,2,20),"VSV"))
 .I $E(%HH0)="E",%S'="" S %SAY=$E($P($G(@FILE@(%S)),RZD),1,FILE(2))_"++"_%YY_","_(%XX-2)_",EE" X %XMSG D REST Q
 .I $E(%HH0)="H",%S'="",$D(%TBL) S %SAY=$$HBR^%L1FRM(%TBL,FILE(2))_"++"_%YY_","_(%XX-2)_",HH" X %XMSG D REST Q
 .I $E(%HH0)="H",%S'="" S %SAY=$E($P($G(@FILE@(%S)),RZD),$L($P($G(@FILE@(%S)),RZD))-FILE(2)+1,255)_"++"_%YY_","_(%XX-2)_",HH" X %XMSG D REST Q
 .I %S="" S $P(%SAY,"++")=$J("",FILE(2))_"++"_%YY_","_(%XX-2)_","_$S($E(%HH0)="E":"EE",1:"HH") X %XMSG D REST Q
 Q
REST S %XX=%XXX,%YY=%YYY Q
GET I %TYPCRT="PC",'$D(%GET("REST")),'$D(%GETREST) D GET^%VIDEO(.GVIDEO,0,0,79,24,2) Q
 Q
PUT I %TYPCRT="PC",'$D(%GET("REST")),'$D(%GETREST),$D(GVIDEO) X %chista D PUT^%VIDEO(GVIDEO,0,0,79,24,2) Q
 X:%CMD'="" %CMD
 N %PUTS
 S %PUTS=%S
 I $D(%GET("REST")) X %GET("REST")
 I $D(%GETREST) X %GETREST
 S %S=%PUTS
 Q
HX S %XXX=80-$L($TR($P(%GET,"++"),"{}",""))\2-5 I %XXX<1 S %XXX=1
 Q
IS S YES=0 N %S,%GETIN S %GET=" <F9> - xy`l " I $G(%ENGLISH) S %GET=" CONFIRM - <F9> "
 D N S:%TO="F9" %S=99 I %S=99 S YES=1
 Q
IS1 N %HBRY,%FLINS S YES=0,%TO="" S %HBRY="",%GETHB="",%FLINS=0
 I '$D(%ENGLISH) D ^%L1C
 N %S S %GET=" (l/k) - "_$G(%GET("IS")," xy`l ") I $G(%ENGLISH) S %GET=$G(%GET("IS")," CONFIRM")_" (Y/N) "
 I $G(%GETIN)="k",%ENGLISH S %GETIN="Y"
 N %ISGET I $D(%GET("IS")) S %ISGET=%GET("IS")
 D N S:%TO="END"&(%S'="l") %S="" K %GETIN S:$D(%ISGET) %GET("IS")=%ISGET I "klFKfNnYhy"'[%S!'$L(%S) W *7 G IS1
 S YES=("kFfYhy")[$E(%S)&$L(%S) K %GET
 Q
IS2 S %GETIN="k" G IS1
IS3 S %GETIN=2,%GET=" 0 - rval `l , 2 - rval ,1 - owzl "
 I %ENGLISH S %GET=" MODIFY - 1, PERFORM - 2 , CANCEL - 0 "
 D N^%L1GET
 I %TO="END" G IS3
 I %S'=0,%S'=1,%S'=2 W *7 G IS3
 Q
 ;
CAPIT(%ST) N J,%SMB
 N J
 F J=1:1:$L(%ST) S %SMB=$E(%ST,J) D
 .I $A(%SMB)<123,$A(%SMB)>96 S $E(%ST,J)=$C($A(%SMB)-32)
 Q %ST
