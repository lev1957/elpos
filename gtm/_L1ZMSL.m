%ZMSL ;               [ 19.01.24 07:52 ] [ 18.01.24 10:02 ] [ 11.01.24 16:10 ] 
 ;PARAMETERS :
 ;  %HBRY - $D - LEKABEL OTIJOT IVRIJOT
 ; %FLINS - $D - INSERT , '$D - OVERLAY
 ; %FLL - FIRST SYMBOL AUX
 ; %LS - LENGTH
 ; CIST - SET SYMBOLS SHE MUTAR LEHACHNIS (CIST="": COL MAKASH -> %TO)
 ; %BE="E"- LHATHIL HAKLADAT TEXT MI SOF SHURA
 ; %ZMSL - SYMBOLS SET THAT INTERRUPT INPUT -> %TO
 ; %ZMSL("bf") ;-- B<>F - PRE- & POST SYMBOLS
 ; %ZMSL("LS") : IF $L(%S)=%LS - EXIT
 ; %ZMSF - TAB,INS,PGUP,PGDN,F1-F10,END,HOME - MESAJEMIM HAKLADA - > %TO
 ; %MBG("MOVE") - PARAMETER FROM %L3MBG
 ; %INV - INVERS
 ; %GET(1) - HAKLADAT SYMBOL 1 & EXIT
 ;-------------------------------------------------------------
 ; OUTPUT: %S,%TO
 ;-------------------------------------------------------------
 S ^%TYPCRT(%L3MYDVN)="VT510",%TYPCRT=^(%L3MYDVN)
 K %FLL N %FRVV S %FRVV=""
 ;;K %HBRY
 N %ZMSLX,%ZMSLY,%NMB,%NMB0 S %ZMSLX=$X,%ZMSLY=$Y
 D USE I '$D(%POSIC) D ^%L1C
 S %MOUSE=0
 ;;I '$D(%MOUSE) S %MOUSE=$$HZGTOUCH^%L2MOUSE K %screen
 S %T1=$P($H,",",2)
 N %I,%J,%L,%A,%C,%C1,%C2,%BEG,%XX,%YY,%PRKB I '$D(%C) K %FLL
 K %L1NMB("ALB")
 ;;W %ENG I $D(%HBRY) W %HBR
 S:'$D(%S) %S="" S %SS=%S S:'$D(%L1GET("TO")) %TO="" S:'$D(%FLINS) %FLINS=0 S %FHBR=0
 S:'$D(%LS) %LS=79-$X S:%LS>79 %LS=79 I %LS=0 S %S="" G 13
 S %S=$E(%S,1,%LS)
 S:'$D(%BE) %BE=""
 ;;I '$D(%FLL) R *%C:0 S:$T %FLL="" I %C=13 D KILL K %FLL Q
 D PC I $D(%L1GET) D KILL Q
 ;;S (%NMB,%NMB0)=7
 ;;I $D(%ZMSL("NMB")) S %NMB=%ZMSL("NMB")
 S %BEG=1 G CYC
PC I $D(%INV) W %CLI
 D USE ;;W $S($D(%HBRY):$TR($TR(%S,%TES1,%TES2),%TEN,%THB),1:%S)
 I $D(%HBRY) W $$W^%L1C(%S)
 I '$D(%HBRY) W %S
 W $J("",%LS-$L(%S))
 I $G(%BE)'="E" S %pn=+%LS X %levon S %I=1
 E  S %I=$L(%S)+($L(%S)<%LS) s %pn=%LS-$L(%S) X %levon
 Q
 ;
CYC ;
 I $G(%ZMSL)'="",%ZMSL[%S&(%S'=""),$L(%S)=1 S %TO=%S,%S="" G LIMEND
 D USE S %L=$L(%S) S %A=$S(%I>%L:" ",1:$E(%S,%I))
 I $D(%FLL) G CYC01
 I %MOUSE R *%C:0 D STARTVV X:%C<0 "H .1 R *%C:0" I $T K %MS G CYC1
 K %MS ;;I %MOUSE,'$$KB^%L2MOUSE!$D(%L1NMB("HZM"))!$D(%L1NMB("LINE"))!$D(%L1NMB("KB")),'$D(%L1NMB("NO")) D  S:'$D(%C) %C="" S:'$G(%PRKB) %MS="" G:%C="ENTER"!(%C="") 13 G:$A(%C)<65!($A(%C)>90) CYC2 G:$T(@%C)'="" @%C G CYC2
 D ^%L1MSGBR
 I $G(%GET("TIME")) D:'$D(%FLL) RTIME(%GET("TIME")) K %FLL,%GET("TIME") G:$T CYC1 S %C=13,%TO="TIME" G CYC1
 I $G(%ZMSL("TIME")) D:'$D(%FLL) RTIME(%ZMSL("TIME")) K %FLL G:$T CYC1 D:%BEG&$D(%ZMSL("SS"))  S %C=13,%TO="TIME" G CYC1
 .W *27,7
 .D ^%L1CALL(%ZMSL("SS"),$G(%SCRN),$G(%ZMSL("SS","PAR")))
 .S %XX=%ZMSLX+1,%YY=%ZMSLY S:%YY>(23+(%TYPCRT'="PC")) %YY=23+(%TYPCRT'="PC") X %POSIC S $Y=%YY,$X=%XX D PC
CYC0 D ^%L1MSGBR
 I $D(%MS) G CYC
 R:'$D(%FLL) *%C:1 E  K %PRKB G CYC
 K %MS
CYC01 K %MS,%ZMSL("NMB") G CYC1
CYC1 ;
 K %FLL ;;I %TYPCRT["VT" K %HBRY
 S %L=$L(%S) S %A=$S(%I>%L:" ",1:$E(%S,%I))
 G:%C=13!(%C=10) 13
 I %C=46,$D(%HBRY)&(%TYPCRT'["VT") S %C=149
 I %C=38,$D(%ZMSL("bf")),%ZMSL("bf")="&<>SC" R %A D  D PC G 13
 .I $E(%A,1,3)=280 S %S=+$E(%A,4,6),KAM=$E(%A,8,12)*.001 S:KAM<.01 KAM=KAM*1000 Q
 .I $E(%A,1,3)=284!($E(%A,1,3)=220) S %S=+$E(%A,4,7),KAM=$E(%A,8,12)*.001 S:KAM<.01 KAM=KAM*1000 Q
 .S %S=+$E(%A,$L(%A)-7,255)
 I $D(%ZMSL("bf")),%ZMSL("bf")="",%BEG,%C=98!(%C=112)!(%C=66) S %BEG=0 G CYC
 I $D(%ZMSL("bf")),%ZMSL("bf")[";"!(%ZMSL("bf")["s"),%BEG,$C(%C)=";"!($C(%C)="s") S %BEG=0 K %ZMSL("bf","MUST") G:'$D(%ZMSL("NOLS")) CYC R %S D KILL Q
 I $D(%ZMSL("bf")),%ZMSL("bf")'="",%BEG,$P(%ZMSL("bf"),"<>")[$C(%C) S %BEG=0 K %ZMSL("bf","MUST") G:'$D(%ZMSL("NOLS")) CYC R %S D KILL Q
 I $L($P($G(%ZMSL("bf")),"<>")),$D(%ZMSL("bf","MUST")),%ZMSL("bf")'="",$$ABC(%C),$P(%ZMSL("bf"),"<>")'[$C(%C) S %TO="BF",%S="" G 13
 I $L($P($G(%ZMSL("bf")),"<>")),$D(%ZMSL("bf","MUST")),%ZMSL("bf")'="",$$ABC(%C),$P(%ZMSL("bf"),"<>")[$C(%C) S %BEG=0 K %ZMSL("bf","MUST") G CYC
 I $$ABC(%C) K %FLL G SYM
 S %BEG=0
 ;
READ G:%TYPCRT="PC" 27 S ZB="",ZB0=$ZB
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
 I $D(%UPRCOD(ZB)),$A($E(ZB0))=27 G @%UPRCOD(ZB)
 I $A($E(ZB0))=27,ZB=113 G ESC
 I $L($ZB)>3,$D(%UPRCOD($ZB))#2,$T(@%UPRCOD($ZB))'="" K %FLL G @%UPRCOD($ZB)
 ;
27 I %C=27 D DELAY R:'$D(%FLL)!'$D(%C1) *%C1:%WAIT G:%C1<0 ESC D  I C,$D(%UPRCOD(C)),$T(@%UPRCOD(C))'="" K %FLL G @%UPRCOD(C)
 .S C="" D DELAY R:'$D(%FLL)!'$D(%C2) *%C2:%WAIT Q:%C2<0  S:%C2>0 C=%C1_%C2 Q:$D(%UPRCOD(C))
 .R:'$D(%FLL)!'$D(%C3) *%C3:%WAIT Q:%C3<0  S:%C3>0 C=C_%C3 Q:$D(%UPRCOD(C))
 .R:'$D(%FLL)!'$D(%C4) *%C4:%WAIT S:%C4>0 C=C_%C4
 I %C=27 G ESC
 I %C=0 S %TO="" D DELAY R:'$D(%FLL) *%C1:%WAIT D DELAY R:'$D(%FLL) *%C2:%WAIT I %C1>0 S %C=$S(%C1<104!(%C1>113&(%C1<121))!(%C1>129):"0"_%C1,1:60+%C1) G:%C>160 SYM
 K %FLL I %C=25 S %TO="END" G 13
 I %C=5 S %TO="DEL" G 13
 I %C=7 S %TO="DBL" G 13
 I %C=13!(%C=10) G 13
 I %C=24 W *27,7 N %XXZMS,%YYZMS S %XXZMS=%ZMSLX,%YYZMS=%ZMSLY D ^%L1CLC S:$D(%L1CLC("F")) %S=$E(%L1CLC,1,%LS) K %GETREST W *27,8 S %XX=%XXZMS,%YY=%YYZMS X %POSIC S $X=%XX,$Y=%YY D PC G CYC
 I $D(%UPRCOD(%C)),$T(@%UPRCOD(%C))'="" G @%UPRCOD(%C)
 G CYC
CYC2 S %C=$S(%C="":13,1:$A(%C)) S:$G(%L1NMB("ALB"))=1 %HBRY="" G CYC1
SYM ;
 ;;S %L1NMB("NO")=""
 D STARTVV
 I $G(%ZMSL)'="",%ZMSL[$C(%C) S %TO=$C(%C) G LIMEND
 I $D(CIST),CIST="" S %TO=$C(%C) G 13
 ;;I $D(%FL),%BE'="E",%I=1,%BEG,'%FLINS S %S="" D PC
 I %BE'="E",%I=1,%BEG,'%FLINS S %S="" D PC
 S %BEG=0
 K %FL W:%I>%LS *7 G:%I>%LS CYC
 ;;S:%C=117&'$G(%FHBR) %C=46
 I $D(CIST),CIST'[$C(%C) W *7 G CYC
 ;;W:$D(%HBRY) %HBR
 I %FLINS D INSERT G:%L=+%LS 13:$D(%ZMSL("LS")),CYC0 S %L=$L(%S)
 I $G(%BE)="*" W "*" G SYM1
 ;;W " %C="_%C_" %HBRY="_$D(%HBRY)
 I $D(%HBRY) D
 .;;W $TR($C(%C),%TEN,%THB) S:%C>95&(%C<123) %FHBR=1,%FLINS=1
 .S:%C>95&(%C<123)!(%C=44) %FHBR=1,%FLINS=1
 .;;I %C=44 W $C(250) Q
 .S %ergdos=+$G(^ERGDOS)
 .W $$WC^%S2ERG($C(%C),"I")
 ;
 I '$D(%HBRY) W $C(%C)
 ;
SYM1 ;;S %S=$E(%S,1,%I-1)_$S('$D(%HBRY):$C(%C),1:$TR($C(%C),%TES2,%TES1))_$E(%S,%I+1,%L) S:'%FHBR %I=%I+1 I %FHBR W *8
 S %S=$E(%S,1,%I-1)_$$SMB^%S2ERG(%C)_$E(%S,%I+1,%L)
 S:'%FHBR %I=%I+1
 I %FHBR W *8
 I $L(%S)=+%LS,$D(%ZMSL("LS")) G 13
 G:$D(%GET(1)) 13
 I '$D(%MS) G CYC0
 K %MS G CYC
9 ;
 G:%I>%LS CYC S %J=%I+8 S:%J>%L %J=%L+1 S %pn=%J-%I G:%pn=0 CYC
 X %pravon S %I=%J G CYC0
15 ;
 G:%I=1 CYC S %J=%I-8 S:%J'>0 %J=1 S %pn=%I-%J X %levon S %I=%J G CYC0
TAB I $D(%ZMSF)!$D(%MBG("MOVE")) S %TO="TAB" G 13
  I $D(CIST),CIST="" S %TO="TAB" G 13
  G 9
TABN I $D(%ZMSF)!$D(%MBG("MOVE")) S %TO="TABN" D DELAY R *%C1:0 G 13
  I $D(CIST),CIST="" S %TO="TAB" G 13
  G 15
23 ;
 W:$D(%HBRY) %HBR D INSERT G CYC0
INSERT W:%L=+%LS *7 Q:%L=+%LS  S %S=$E(%S,1,%I-1)_" "_$E(%S,%I,%L)
 I '$D(%HBRY) W $E(%S,%I,%L+1)
 ;
 I $D(%HBRY) D
 .;;W $TR($TR($E(%S,%I,%L+1),%TES1,%TES2),%TEN,%THB)
 .W $$W^%L1C($E(%S,%I,%L+1))
 ;
 S %pn=$L($E(%S,%I,%L+1)) X %levon
 Q
 ;
 ;
ADD G 23
FINDS S %TO="FINDS" D DELAY R *%C1:0 G 13
CHISTE S %TO="F2" D DELAY R *%C1:0 G 13
CHISTS ;
 I $D(%ZMSF) S %TO="F1" D DELAY R *%C1:0 G 13
 G:%I>%L CYC S %S=$E(%S,1,%I-1) W $J("",%L-%I+1) S %pn=%L-%I+1
 X %levon G CYC0
INS  I $D(%ZMSF) S %TO="INS" D DELAY R *%C1:0 G 13
 S %FLINS='%FLINS G CYC0
SBROS ;
 I $D(%ZMSF) S %TO="F3" D DELAY R *%C1:0 G 13
 S %S=%SS S %pn=%I-1 X %levon S %I=1 G %ZMSL
IND S %TO="F4" D DELAY R *%C1:0 G 13
PRAVO ;
 I $D(CIST),CIST="" S %TO="RIGHT" G 13
 I $D(%ZMSF("LR")) S %TO="RIGHT" G 13
 I %LS=1 S %TO=$S(%XMSG(0)>1:"",1:"END") G 13
 G:%I>%LS CYC0 W %pravo S %S=$E(%S,1,%I-1)_%A_$E(%S,%I+1,%L),%I=%I+1
 ;;G:'$D(%MS) CYC0 K %MS G CYC
 G CYC0
LEVO ;
 I $D(CIST),CIST="" S %TO="LEFT" G 13
 I $D(%ZMSF("LR")) S %TO="LEFT" G 13
 I %LS=1,%I=1 S %TO=$S(%XMSG(0)>1:"END",1:"") G 13
 G:%I=1 CYC0 W %levo S %I=%I-1
 ;;G:'$D(%MS) CYC0 K %MS G CYC
 G CYC0
VNIZE ;
 I $G(^zms($I))?1"^"."%"1U.E W *27,7 K:%TYPCRT="PC" ^zms($P,"SCRN") D ^%L1ZMST S %XX=%ZMSLX,%YY=%ZMSLY X %POSIC D PC G CYC
 G CYC
PRSC ;
 D ^%L1PRSC
 G CYC
ENTER ;
13 ;
 I %TO="",$D(%ZMSL("bf")),%ZMSL("bf")="",$E(%S,$L(%S))="f"!($E(%S,$L(%S))="F") S %S=$E(%S,1,$L(%S)-1)
 I %TO="",$D(%ZMSL("bf")),$P(%ZMSL("bf"),"<>",2)'="",$P(%ZMSL("bf"),"<>",2)[$E(%S,$L(%S)) S %S=$E(%S,1,$L(%S)-1)
 ;;I %ENGLISH S %S=$$CAPIT(%S)
 ;;N %JJ,%A F %JJ=1:1:20 R *%A:0
 D KILL
 N %S0 S %S0="" 
 F %JJ=1:1:$L(%S) D
 .S %S0=%S0_$S($A(%S,%JJ)<128:$E(%S,%JJ),1:$C($A(%S,%JJ)-32))
 S %S=%S0
 D PUT
 X %XCL I $D(%ECHO) U $P:(ECHO:WRAP:WIDTH=80)
 K %L1NMB Q
KILL K %C,%LS,CIST,%I,%L,%J,%SS,%FLINS,%FLL,%BE,%ZMSL,%ZMSF K %GET("TIME")
 Q
BK G 13
LIMEND K %ZMSL G 13
SHIFT I '$D(%L1NMB("ALB")) S %L1NMB("ALB")=2,(%NMB,%NMB0)=12 G SHIFT1
 I $G(%L1NMB("ALB"))=2 S %L1NMB("ALB")=1,%HBRY="",(%NMB,%NMB0)=12 G SHIFT1
 I $G(%L1NMB("ALB"))=1 K %L1NMB("ALB") S (%NMB,%NMB0)=7 G SHIFT1
SHIFT1 D PUT W *27,8 X:%I>1 "S %pn=%I-1 X %levon" D  G CYC
 .N %BE S %BE="E" D PC
PUT I %MOUSE,$D(screen)!$D(^P1VIDEO($$POS^%L2MOUSE)),$D(%L1NMB("X0")) X %chista D PUT^%VIDEO("screen",%L1NMB("X0"),%L1NMB("Y0"),%L1NMB("X2"),%L1NMB("Y2"),2)
 Q
VVERX ;
 S %TO="UP" G 13
HOME I $D(%ZMSF) S %TO="HOME" D DELAY R *%C1:0 G 13
 I %I>1 S %pn=%I-1 X %levon S %I=1
 G CYC
VNIZ ;
 S %TO="DW" G 13
ENDS I $D(%ZMSF) S %TO="ENDS" D DELAY R *%C1:0 G 13
 I %I'>%L S %pn=%L-%I+1 X %pravon S %I=%L+1
 G:'$D(%MS) CYC0 K %MS G CYC
MOD S %TO="DEL" D DELAY R *C1:0 G 13
PGUP S %TO="PGUP" D DELAY R *%C1:0 G 13
PGDN S %TO="PGDW" D DELAY R *%C1:0 G 13
PGLN S %TO="PGLN" D DELAY R *%C1:0 G 13
HELP S %TO="HELP" D DELAY R *%C1:0 G 13
PGRG S %TO="PGRG" D DELAY R *%C1:0 G 13
BEGF S %TO="BEGF" D DELAY R *%C1:0 G 13
ENDF S %TO="ENDF" D DELAY R *%C1:0
 I $D(^r($J)),$G(%SCRN)["P1HZ" D 1^P1POP ;-- PTICHAT MEGIRA
 G 13
FIND S %TO="F8" G 13
COR S %TO="F7" G 13
SAVE S %TO="F9" G 13
REST S %TO="F10" G 13
ADDL ;
 I $D(%L1SF),$D(%SCRN) N %FSTY S %FSTY=FSTY N FSTY,FSTYOLD S (FSTY,FSTYOLD)=20-%FSTY D
 .N (FSTY,FSTYOLD,%UPRCOD,%XMSGV,%XMSGN,%XMSG,%SCRN,%PAR,NM) D ^%L1C S %NM=NM N NM S NM=%NM,%ZMZT=$ZT D  S $ZT=%ZMZT S NM=%NM D VSVALL^%L1SF,PODVAL^%L1SF S %L1GET="",HZG=1 D ^%L1SFZ
 ..S NM=.9 D PDV1^%L1SF
 ..F  K NM1 S NM=$O(^SCR(%SCRN,%PAR,NM)) Q:NM'>0  D  Q:NM=""  D:$G(NM1)="A" VSVP^%L1SF,VSVALL^%L1SF X:$D(VSVI) "K VSVI D VSV^%L1SF" S:$D(NM1) NM=NM-1 I $G(%TO)="END" S NM=$O(^SCR(%SCRN,%PAR,NM),-1) Q:NM=""  S %TO="" I NM>0 S NM=$O(^SCR(%SCRN,%PAR,NM),-1)
 ...D PDV1^%L1SF S %L1GET="",HZG=1 D ^%L1SFZ K %L1GET S HZG=0 D ^%L1SFZ
 S %TO="F5" G 13
DELL S %TO="F6" G 13
MVUP S %TO="MVUP" G 13
MVDW S %TO="MVDW" G 13
ESC S %TO="END" G 13
DEL ;
 I $D(CIST),CIST="" S %TO="DEL" D DELAY R *%C1:0 G 13
 G:%I>%L A8 S %S=$E(%S,1,%I-1)_$E(%S,%I+1,%L) W:$D(%HBRY) %HBR W $E(%S,%I,%L-1)_" "
 S %pn=%L-%I+1 x %levon G:'$D(%MS) CYC0 K %MS G CYC
A8 G:%L=0 CYC S %S=$E(%S,1,%I-2),%I=%I-1 W %levo," ",%levo G CYC0
 Q
DELAY I %TYPCRT="PC1" F %II=1:1:6000
 Q
 ;MDRG S %FHBR='%FHBR I %FHBR S %FLINS=1 W *27,7 S %SAY="HEBREW TEXT" X %XMSGV W *27,8 S %HBRY="" G CYC
 ;W *27,7 S %SAY="ENGLISH TEXT" X %XMSGV W *27,8 G CYC
MDRG S %FHBR='%FHBR K %HBRY I %FHBR S %FLINS=1 S %HBRY="" G CYC0
 G CYC0
HBR I '$D(%HBRY) S %HBRY="" D BEGS W $TR($TR(%S,%TES1,%TES2),%TEN,%THB) G HBR1
 N %HBRY W %ENG D BEGS W %S
HBR1 S %pn=$L(%S)-%I+1 S:%pn<0 %pn=0 X:%pn>0 %levon G CYC0
BEGS S %pn=%I-1 X:%pn>0 %levon Q
HBEN I $D(%HBRY) S %S=$E(%S,1,%I-1)_$TR($E(%S,%I,255),%THB,%TEN) G HBR
 I '$D(%HBRY) S %S=$E(%S,1,%I-1)_$TR($TR($E(%S,%I,255),%TES1,%TES2),%TEN,%THB) G HBR
CAPIT(%ST) N J,%SMB
 N J
 F J=1:1:$L(%ST) S %SMB=$E(%ST,J) D
 .I $A(%SMB)<123,$A(%SMB)>95 S $E(%ST,J)=$C($A(%SMB)-32)
 Q %ST
USE ;
 ;;I %TYPCRT="PC" U $P:(NOWRAP:NOECHO:NOESC) Q
 U $P:(NOWRAP:NOECHO:ESC)
 Q
RTIME(%TM) ;
 N %JJ F %JJ=1:1:%TM D ^%L1MSGBR R *%C:1 Q:$T
 Q
ABC(SMB) ;
 I SMB>31&(SMB<127) Q 1
 I SMB>127&(SMB<155) Q 1
 Q 0
STARTVV Q:'$D(%FRVV)
 S %STARTVV=$P($H,",",2) K %FRVV
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
