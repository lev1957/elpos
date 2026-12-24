%L1ZMS ; HEBREW     [ 19.01.24 07:55 ] [ 11.01.24 16:08 ] [ 09.01.24 11:33 ] 
 ; $D(%FLL) --> %C,%C1,%C2
 ;;N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L1X"
 U $P:(NOECHO:NOWRAP) I '$D(%POSIC) D ^%L1C
 N %I,%J,%J1,%JJ,%XX,%YY,%FIRST,%FIRST1,%L,%A,%WORD,%WORD1,%NUMB,%SS,l1zms,%HBRY,C1,%FHBR,ZB,%SYM,%ZMSLX,%ZMSLY,%PRKB
 N %XX0,%YY0
 S %BEG=1,%L1NMB("ALB")=1
 I '$D(%MOUSE) S %MOUSE=$$INIT^%L2MOUSE
 K %screen I %MOUSE S %BE="E"
 I '$D(%FLL) N %C,%C1,%C2
 S %FHBR=1,%HBRY="" S:'$D(%S) %S="" S %SS=%S S:'$D(%LS) %LS=$X+1 S %TO=""
 I '$D(%C)#2 K %FLL
 I $G(%C)=27!($G(%C)=0),'$D(%C1) K %FLL
 I $L(%S)>%LS,%LS'["/" S %S=$E(%S,$L(%S)-%LS+1,255),%SS=%S
 I $L(%S)>%LS,%LS["/" S %S=$E(%S,$L(%S)-$P(%LS,"/",2)+1,255),%SS=%S
 D USE S %XX=$X-%LS+1,%YY=$Y S:%XX<0 %XX=0 S:%YY>24 %YY=24 X %POSIC
 S %XX0=%XX,%YY0=%YY
 S %ZMSLX=%XX,%ZMSLY=%YY
 I $E(%TYPCRT,1,3)="VT5" W $C(27,91)_"?109l" ;-- CAPS LOCK OFF (DECCAPSLK)
 S %NUMB=0 S:'$D(%FLINS) %FLINS=1 D:%LS'["/"!$D(%L1GET) PC
 I $D(%L1GET) D KILL Q
 I $P(%LS,"/",2)>%LS D  G 13 ;-- WND
 .N %X1,%X2,%Y1,%Y2,%L1WH
 .S %X1=%XX0,%X2=%X1+%LS-1
 .S %Y1=%YY0,%Y2=%Y1+($P(%LS,"/",2)-.1\%LS)
 .I %TYPCRT="PC" D GET^%VIDEO("%l1zms",0,0,80,24,2)
 .I $E(%TYPCRT,1,3)="VT5" W $C(27,91),";;;;;;;2$v"
 .N %LS0 S %LS0=%LS N %LS S %LS=$P(%LS0,"/",2)
 .S %L1WH("=")=""
 .D ^%L1WH
 .I %TYPCRT="PC",$D(%l1zms) D PUT^%VIDEO("%l1zms",0,0,80,24,2) Q
 .I $E(%TYPCRT,1,3)="VT5" W $C(27,91),";;;;2;;;$v"
 ;
 S %I=%LS S %FIRST=1,%FIRST1=1,%NMB=12
 I $G(%BE)="E",$L(%SS) S %pn=$L(%SS) X %levon S %I=%LS-$L(%SS)
 I $D(%ZMSL("LB","GL")) D SV
CYC ;
 K %SYM S %L=$L(%S) S %A=$E(%S,%I)
 G:$D(%PRKB) CYC0
 I %MOUSE,'$$KB^%L2MOUSE,'$D(%L1NMB("NO")) D  W *27,7 S %C=$$^%L1NMB("") W *27,8 G:%C=""!(%C="ENTER") 13 G:$A(%C)<65!($A(%C)>90)!($L(%C)=1) CYC2 G:$T(@%C)'="" @%C G CYC2
 .S %L1NMB("ZY")=%ZMSLY
 .;;S %NMB=12
 D ^%L1MSGBR
 I $G(%ZMSL("TIME")) D:('%FIRST!'$D(%FLL))  G:$T READ S %TO="TIME",%S="" G 13
 .N %JJ F %JJ=1:1:%ZMSL("TIME") D ^%L1MSGBR R *%C:1 Q:$T
CYC0 D ^%L1MSGBR
 S %L=$L(%S) S %A=$E(%S,%I)
 I 1 R:('%FIRST!'$D(%FLL)) *%C:1 E  K %PRKB G CYC
 S %FIRST=0 I %C'=0,%C'=27 K %FLL
READ G:%TYPCRT="PC" BDK S ZB="",ZB0=$ZB
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
 I $D(%UPRCOD(ZB)),$A($E(ZB0))=27 G @%UPRCOD(ZB)
 I $A($E(ZB0))=27,ZB=113 G ESC
 I $L($ZB)>3,$D(%UPRCOD($ZB))#2,$T(@%UPRCOD($ZB))'="" K %FLL G @%UPRCOD($ZB)
BDK I %C=8 G DEL
 I %C=7 S %TO="DBL" G 13
 I %C=5 G MOD ;;S %TO="DEL" G 13
 I %C=25 S %TO="END" G 13
 I %C=24 W *27,7 N %XXZMS,%YYZMS S %XXZMS=%XX,%YYZMS=%YY D ^%L1CLC S:$D(%L1CLC("F")) %S=$E(%L1CLC,1,%LS) K %GETREST W *27,8 S %XX=%XXZMS,%YY=%YYZMS X %POSIC S $X=%XX,$Y=%YY D PC S %I=%LS G CYC
 I %C=20 G VNIZE ;;,$G(^zms($P))?1"^"."%"1U.E W *27,7 D ^%L1ZMST S $X=%XX,$Y=%YY D PC S %I=%LS G CYC
 I %C=46,$D(%HBRY),%TYPCRT["PC" S %C=149
 I $$ABC(%C) G SYM
 I $L($ZB)>3,$D(%UPRCOD($ZB))#2,$T(@%UPRCOD($ZB))'="" G @%UPRCOD($ZB)
 ;;I %C=27 D DELAY R:('$D(%FLL)!'$D(%C1)) *%C1:%WAIT G:%C1<0 ESC D DELAY R:'$D(%FLL)!'$D(%C2) *%C2:%WAIT K %FLL I %C2>0 S %C=%C1_%C2
 I %C=27 D DELAY R:'$D(%FLL) *%C1:%WAIT G:%C1<0 ESC D  I C,$D(%UPRCOD(C)),$T(@%UPRCOD(C))'="" K %FLL G @%UPRCOD(C)
 .S C="" D DELAY R:'$D(%FLL) *%C2:%WAIT Q:%C2<0  S:%C2>0 C=%C1_%C2 Q:$D(%UPRCOD(C))
 .R:'$D(%FLL) *%C3:%WAIT Q:%C3<0  S:%C3>0 C=C_%C3 Q:$D(%UPRCOD(C))
 .R:'$D(%FLL) *%C4:%WAIT S:%C4>0 C=C_%C4
 I %C=27 G ESC
 I %C=0 D DELAY R:('$D(%FLL)!'$D(%C1)) *%C1:%WAIT D DELAY R:('$D(%FLL)!'$D(%C2)) *%C2:%WAIT K %FLL I %C1>0 S %C=$S(%C1<104!(%C1>113&(%C1<120))!(%C1>129):"0"_%C1,1:60+%C1) G:%C>160 SYM
KF K %FLL
 I $D(%UPRCOD(%C)),$T(@%UPRCOD(%C))'="" G @%UPRCOD(%C)
 G CYC
CYC2 S %C=$A(%C) G BDK
SYM ;
 S %BEG=0
 ;
 I $G(%ZMSL)[$C(%C) S %TO=$C(%C) G 13
 I $D(CIST),CIST="" S %TO=$C(%C) G 13
 I $D(CIST),CIST'[$TR($C(%C),%TES2,%TES1) W *7 G CYC ;--- 01.10.01
 ;;I %I=1 W $TR($C(%C),%TEN,%THB) S %S=$TR($C(%C),%TES2,%TES1)_$E(%S,2,255) W *8,*7 G:$D(%GET(1)) 13 G CYC
 N %ergdos S %ergdos=$G(^ERGDOS)
 I %I=1 W $$WC^%S2ERG($C(%C),"I") S %S=$TR($C(%C),%TES2,%TES1)_$E(%S,2,255) W *8,*7 G:$D(%GET(1)) 13 G CYC
 I '%FLINS,$G(%FIRST1) S %S="" X %POSIC D PC
 S %FIRST1=0
 K %FL W:%I>%LS *7 G:%I>%LS CYC I $D(CIST),CIST'[$TR($C(%C),%TES2,%TES1) W *7 G CYC
 S %SYM=""
 I %C>47&(%C<58)!(%C>64&(%C<91)),%FHBR S %FLINS=1,%FHBR=0
 ;
 I %C>95&(%C<123),'%FHBR,%I>1 D FNS I %JJ>0,%I'<%JJ D
 .N %I1,%SMB,%HB S %HB=0
 .F %I1=%JJ:1:%I S %SMB=$A($E(%S,%I1)) I %SMB>95,%SMB<123 S %HB=1 Q
 .S %pn=%I-%JJ+(%I>1) X %levon S %I=%JJ-(%I>1)
 ;
 D FNS
 I %C>95&(%C<123),'%FHBR S %FHBR=1,%HBRY=""
 I %FLINS D INSERT G:%JJ=1 CYC
 ;;W $TR($C(%C),%TEN,%THB) S %S=$E(%S,1,%I-1)_$TR($C(%C),%TES2,%TES1)_$E(%S,%I+1,%L)
 W $$WC^%S2ERG($C(%C),"I")
 S %S=$E(%S,1,%I-1)_$TR($C(%C),%TES2,%TES1)_$E(%S,%I+1,%L)
 I %I<2 G:$D(%GET(1)) 13 G CYC
 ;
 I $D(%ZMSL("LB","GL")),%CVET W *27,7 D  W *27,8
 .N %TXT S %TXT=" "_$$SPL^%L1FRM(%S)
 .I $D(%ZMSL("LB","NOTR")) D
 ..N %I F %I=1:1:$L(%S) Q:%ZMSL("LB","NOTR")'[$E(%S,$L(%S)+1-%I)
 ..I %I>$G(%ZMSL("LB","START")) S %ZMSL("LB","START")=%I
 .I $L(%TXT)-1<$G(%ZMSL("LB","START")) S %ZMSL("LB","START")=$L(%TXT)
 .I '$G(%ZMSL("LB","START")) S %ZMSL("LB","START")=1
 .N %J,%J0 S %J0=%ZMSL("LB","START") F %J=%J0-1:-1:1 Q:$A($E(%TXT,$L(%TXT)-%J))<96!($A($E(%TXT,$L(%TXT)-%J))>122)  S %ZMSL("LB","START")=%J
 .I $G(%ZMSL("LB","START")) S %TXT=$E(%TXT,1,$L(%TXT)+1-%ZMSL("LB","START"))
 .S %TXT=$$SPA^%L1FRM(%TXT)
 .Q:%TXT=""
 .I $D(%ZMSL("LB","HELP")) W *27,"[30;24H",$$W^%L1C(%ZMSL("LB","HELP"))
 .D ^%L1LB(%TXT,%ZMSL("LB","GL"),$G(%ZMSL("LB","PR")))
 .;;S %XX=%XXZMS,%YY=%YYZMS
 I %FHBR W *8 G LEVO
 W *8
 G CYC
 ;
9 ;
 F %J=%I+($E(%S,%I)=" "):1:%LS Q:" +,;:-="[$E(%S,%J)
 S %WORD="" F %J1=%J-(%J<%LS):-1:1 Q:" +,;:-="[$E(%S,%J1)  S %WORD=%WORD_$E(%S,%J1)
 I $L(%WORD),$D(^word(%WORD)) S %WORD1=^(%WORD) S %S=$$HBR^%L1FRM($E(%S,1,%J1)_%WORD1_$S(%J<%LS:$E(%S,%J,%LS),1:""),%LS) X %POSIC S $X=%XX,$Y=%YY D PC s %pn=(%LS-%I+$L(%WORD1)-1) S:%pn'<%LS %pn=%LS-1 X %levon S %I=%I-$L(%WORD1)+1 S:%I<1 %I=1 G CYC
 W *7 G CYC
 G:%I>%LS CYC S %J=%I+8 S:%J>%L %J=%L S %pn=(%J-%I) G:%pn=0 CYC
 X %pravon S %I=%J G CYC
15 ;
 G:%I=1 CYC S %J=%I-8 S:%J<1 %J=1 S %pn=%I-%J X %levon S %I=%J G CYC
TAB I $D(%ZMSF)!$D(%MBG("MOVE")) S %TO="TAB" G 13
  G 9
TABN I $D(%ZMSF)!$D(%MBG("MOVE")) S %TO="TABN" D DELAY R *%C1:0 G 13
  G 15
23 ;
 D INSERT
 G CYC
ADD G 23
ADDL S %TO="F5" R *%C1:0 G 13
MOD S %TO="DEL" G 13
VNIZE I $G(^zms($P))?1"^"."%"1U.E D ^%L1ZMST S %XX=%ZMSLX,%YY=%ZMSLY X %POSIC D PC S %I=%LS
 G CYC
PRSC ;
 D ^%L1PRSC
 G CYC
IND S %TO="F4" D DELAY R *%C1:0 G 13
CHISTE S %TO="F2" D DELAY R *%C1:0 G 13
FINDS S %TO="FINDS" D DELAY R *%C1:0 G 13
CHISTS ;
 I $D(%ZMSF) S %TO="F1" D DELAY R *%C1:0 G 13
 I $D(CIST),CIST="" S %TO="F1" D DELAY R *%C1:0 G 13
 I %I=1,%L=1 S %S=" " D W W *8 G CYC
 G:%I>%L CYC S %S=$J($E(%S,%I+1,%L),%LS) S %pn=%I-1 X %levon D W S %pn=%L-%I+1
 X %levon G CYC
SBROS ;
 S %TO="F3" D DELAY R *%C1:0 G 13
SHIFT I '$D(%L1NMB("ALB")) S %L1NMB("ALB")=2,%NMB=12 G SHIFT1
 I $G(%L1NMB("ALB"))=2 S %L1NMB("ALB")=1,%HBRY="",%NMB=12 G SHIFT1
 I $G(%L1NMB("ALB"))=1 K %L1NMB("ALB") S %NMB=7 G SHIFT1
SHIFT1 D PUT S %XX=%ZMSLX,%YY=%ZMSLY X %POSIC D PC D  G CYC
 .S %pn=(%LS-%I) X %levon
 .;S %I=%LS
PRAVO ;
 I $D(CIST),CIST="" S %TO="RIGHT" D DELAY R *%C1:0 G 13
 I $D(%ZMSF("LR")) S %TO="RIGHT" D DELAY R *%C1:0 G 13
 I %I>($L(%S)+1) K %PRKB
 G:%I'<%LS CYC0 W %pravo S %I=%I+1
 G CYC0
LEVO ;
 I '%FHBR D FNS I %I'>%JJ,'$D(%SYM) S %FHBR=1,%HBRY=""
 I $D(CIST),CIST="" S %TO="LEFT" D DELAY R *%C1:0 G 13
 I $D(%ZMSF("LR")) S %TO="LEFT" D DELAY R *%C1:0 G 13
 I %I=1 K %PRKB
 G:%I=1 CYC W %levo S %I=%I-1
 G CYC
13 ;
 N %S0 S %S0=""
 F %JJ=1:1:$L(%S) D
 .S %S0=%S0_$S($A(%S,%JJ)<128:$E(%S,%JJ),1:$C($A(%S,%JJ)-32))
 S %S=%S0
 I $D(l1zms) D RS
 D KILL D PUT
 D FNS S %S=$E(%S,%JJ,$L(%S))
 X %XCL W:$D(%HBRY) %HBR I $D(%ECHO) U $P:(ECHO:WRAP)
 K %L1NMB Q
KILL K CIST,%I,%L,%J,%SS,%LS,%FLINS,%BE,%ZMSL,%ZMSF,%C,%C1,%C2,%FLL,%L1LB,l1zms
 Q
USE ;
 I %TYPCRT="PC" U $P:(NOWRAP:NOECHO:NOESC) Q
 U $P:(NOWRAP:NOECHO:ESC)
 Q
BK G 13
VVERX ;
 S %TO="UP" G 13
ENDS I $D(%ZMSF) S %TO="ENDS" D DELAY R *%C1:0 G 13
 D FNS I %I>%JJ S %pn=%I-%JJ+1 X %levon S %I=%JJ-1
 I '%FHBR S %FHBR=1,%HBRY=""
 G CYC
VNIZ ;
 ;;I %MOUSE,'$$KB^%L2MOUSE,'$D(%L1NMB("NO")) K %PRKB G CYC
 S %TO="DW"
 I $D(%ZMSL("LB")),$D(%L1LB) D  K %L1LB G CYC
 .W *27,7 N %XXZMS,%YYZMS S %XXZMS=%XX,%YYZMS=%YY
 .K %L1("VIEW"),%L3VN S %L3VNOHZG="" D TV^%L1LB
 .D RS I $G(%ZMSL("LB","START"))<2 K %ZMSL("LB","START")
 .I $G(%L3VN)'="" S %S=$$HBR^%L1FRM($G(%L1LB(%L3VN))_$S($D(%ZMSL("LB","START")):$E(%S,$L(%S)-%ZMSL("LB","START")+1,255),1:""),%LS)
 .K %GETREST W *27,8 S %XX=%XXZMS,%YY=%YYZMS X %POSIC
 .S $X=%XX,$Y=%YY D PC S %I=%LS
 G 13
HOME I $D(%ZMSF) S %TO="HOME" D DELAY R *%C1:0 G 13
 I %I'>%L S %pn=%L-%I X %pravon S %I=%L
 G CYC
PGUP S %TO="PGUP" D DELAY R *%C1:0 G 13
PGDN S %TO="PGDW" D DELAY R *%C1:0 G 13
PGLN S %TO="PGLN" D DELAY R *%C1:0 G 13
PGRG S %TO="PGRG" D DELAY R *%C1:0 G 13
BEGF S %TO="BEGF" D DELAY R *%C1:0 G 13
ENDF S %TO="ENDF" D DELAY R *%C1:0 G 13
HELP S %TO="HELP" D DELAY R *%C1:0 G 13
FIND S %TO="F8" G 13
COR S %TO="F7" G 13
SAVE S %TO="F9" G 13
REST S %TO="F10" G 13
DELL S %TO="F6" G 13
ESC S %TO="END" G 13
DEL ;
 I $D(CIST),CIST="" S %TO="BS" G 13
 G:%S?." " CYC
 I $D(CIST),CIST="" G CYC
 D FNS
 S:%I>%LS %I=%LS
 I %JJ=%I W " ",*8 S %S=$J($E(%S,%I+1,$L(%S)),%LS) G CYC
 I %JJ=(%I+1) W %pravo," ",*8 S %S=$J($E(%S,%I+2,$L(%S)),%LS) S %I=%I+1 G CYC
 G:%I<%JJ A8
 S %S=$J($E(%S,1,%I-1)_$E(%S,%I+1,$L(%S)),%LS) S %pn=%I-1 X %levon D W
 S %pn=%L-%I+1 x %levon G CYC
A8 G PRAVO
FNS ;
 I $L(%S)=0 S %JJ=0 Q
 F %JJ=1:1:$L(%S)+1 Q:$E(%S,%JJ)'=" "
 Q
INSERT D FNS I %JJ=1 W *7 Q
 S %S=$E(%S,2,%I)_" "_$E(%S,%I+1,%L)
 S %pn=%I-1 X %levon D W
 S %pn=(%LS-%I+1) X %levon
 Q
INS I $D(%ZMSF) S %TO="INS" D DELAY R *%C1:0 G 13
 S %FLINS='%FLINS
 G CYC
DELAY I %TYPCRT="PC1" F %II=1:1:%DELAY
 Q
 ;MDRG S %FHBR='%FHBR I %FHBR S %FLINS=0 W *27,7 S %SAY="HEBREW TEXT" X %XMSGV W *27,8 S %HBRY="" G CYC
 ;W *27,7 S %SAY="ENGLISH TEXT",%FLINS=1 X %XMSGV W *27,8 G CYC
MDRG S %FHBR='%FHBR I %FHBR S %FLINS=0 S %HBRY="" G CYC
 K %HBRY S %FLINS=1 G CYC
PC ;
 I $D(%INV) W %CLI
 I %LS["/",$L(%S)>%LS W %HBR W "..."_$$HBR^%L1FRM(%S,%LS-3) Q
 W %HBR S %S=$J($E(%S,1,%LS),%LS) D W W *8
 Q
SV ;
 I %TYPCRT="PC" D GET^%VIDEO("l1zms",0,0,80,24,2) Q
 I $E(%TYPCRT,1,3)="VT5" W $C(27,91),";;;;;;;4$v" S l1zms=""
 Q
RS ;
 I %TYPCRT="PC",$D(l1zms)!$D(^P1VIDEO($$POS^%L2MOUSE)) D PUT^%VIDEO("l1zms",0,0,80,24,2) K l1zms Q
 I $E(%TYPCRT,1,3)="VT5",%CVET W $C(27,91),";;;;4;;;$v" K l1zms Q
 I $D(%SCRN) D A^%L1SC
 Q
W W $$W^%L1C(%S)
 Q
PUT ;
 I %MOUSE,$D(screen)!$D(^P1VIDEO($$POS^%L2MOUSE)) D
 .I '$D(%L1NMB("X0")) Q
 .I '$D(%L1NMB("Y0")) Q
 .I '$D(%L1NMB("X2")) Q
 .I '$D(%L1NMB("Y2")) Q
 .X %chista D PUT^%VIDEO("screen",%L1NMB("X0"),%L1NMB("Y0"),%L1NMB("X2"),%L1NMB("Y2"),2)
 Q
ABC(SMB) ;
 I SMB>31&(SMB<127) Q 1
 I SMB>127&(SMB<155) Q 1
 Q 0
 
 
 
 
 
 
 
 
