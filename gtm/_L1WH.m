%L1WH ; WINDOW HEBRY ; %X1,%Y1,%X2,%Y2 - COORD WINDOW,%LS - LENGTH,%INV -INVERS [ 31.03.19 14:36 ] [ 10.04.09 10:53 ] [ 03.03.09 11:59 ] 
 ;%L1WH("CVB") - BACKGRAUND
 ;%L1WH("CVF") - FOREGRAUND
 ;%L1WH("RB")  -  RIBUA
 ; %X0,%Y0 -
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%S,%X1,%X2,%Y1,%Y2,%L1WH,%L1GET,%LS,%INV,CIST,%TO,%ZMSL,%BE)
 D ^%L1C
 I $D(%L1WH)#2,'$D(%L1WH("CVF")) S %L1WH("CVF")="YF" W %LIGHT1
 U $P:(NOECHO:NOWRAP) ;U $P:(NOECHO:NOWRAP)
 S:'$D(%S) %S="" S %TO="",%INS="",%FHBR=1,%HBRY=""
 S %L1NMB("ALB")=1,%BEG=1
 S %MOUSE=$$INIT^%L2MOUSE K %screen
 N %M,%I,%II,%XX,%YY,%C,%C1,%C2,%TOP,%X0,%Y0,%HBRY,A1
 S:'$D(%X1) %X1=0 S:'$D(%X2) %X2=78 S:'$D(%Y1) %Y1=20 S:'$D(%Y2) %Y2=23
 S:%X1<0 %X1=0 S:%X1>78 %X1=78
 S:%Y1<0 %Y1=0 S:%Y1>23 %Y1=23
 S:%X2<1 %X2=1 S:%X2>79 %X2=79
 S:%Y2<1 %Y2=1 S:%Y2>24 %Y2=24
 S:%X2<%X1 %X2=%X1
 S:%Y2<%Y1 %Y2=%Y1
 S %HBRY=""
 S:'$D(%LS) %LS=(%X2-%X1+1)*(%Y2-%Y1+1)
 I %LS>400 S %LS=400
 D FNS S %S=$E(%S,%JJ,$L(%S))
 S %S=$E(%S,1,%LS)
 S %I=1 F %II=$L(%S):-1:1 S %M(%I)=$E(%S,%II) S %I=%I+1
 S %TOP=$L(%S)
 S %I=1 I $D(%INV) W %CLI
 D CLEAR
 D P G:$D(%L1WH)#2!$D(%L1GET) END1
 I $G(%BE)="E",$L(%S) K %BE G ENDS
 S %X0=%X2,%Y0=%Y1
 I $D(%ZMSL("LB","GL")) D SV
 I %MOUSE,%TOP>1 G ENDS
POZ ;
 ;;W %vverxe,%chists," %X0=",%X0,"  %Y0=",%Y0," %I=",%I," %X1=",%X1,"  %Y1=",%Y1,"  %X2=",%X2,"  %Y2=",%Y2,"  %LS=",%LS,"  %TOP=",%TOP,"  $L(%S)=",$O(%M(9999),-1)
 U $P:(NOECHO:NOWRAP) S %XX=%X0,%YY=%Y0 X %POSIC
 I $G(%PRKB) G RC
 I %MOUSE,'$$KB^%L2MOUSE,'$D(%L1NMB("NO")) D  S %C=$$^%L1NMB("") S:%C="ENTER"!(%C="")!(%C=$C(10)) %C=$C(13) G:$A(%C)<65!($A(%C)>90) CYC2 G:$T(@%C)'="" @%C G CYC2
 .S %L1NMB("ZY")=%Y1 K %PRKB
 ;
RC R *%C:1 E  K %PRKB G POZ
 I $G(%ZMSL)'="",%ZMSL[$C(%C),%C'=13 S %TO=$C(%C) K %ZMSL Q
13 S %XX=%X0,%YY=%Y0 X %POSIC S %BEG=0
 G:%C=13&'$D(%L1WH("ESC")) END
 I %C=13,$D(%L1WH("ESC")) G VNIZ
 I %C=61,$D(%L1WH("=")) G END
 I %C=25 G ESC
 I %C=46 S %C=149
READ G:%TYPCRT="PC" 27 S ZB="",ZB0=$ZB
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
 I $D(%UPRCOD(ZB)),$A($E(ZB0))=27 G @%UPRCOD(ZB)
 I $A($E(ZB0))=27,ZB=113 G ESC
 I $L($ZB)>3,$D(%UPRCOD($ZB))#2,$T(@%UPRCOD($ZB))'="" G @%UPRCOD($ZB)
27 I %C=27 D DELAY R:'$D(%FLL) *%C1:%WAIT G:%C1<0 ESC D  I C,$D(%UPRCOD(C)),$T(@%UPRCOD(C))'="" K %FLL G @%UPRCOD(C)
 .S C="" D DELAY R:'$D(%FLL) *%C2:%WAIT S:%C2>0 C=%C1_%C2
 .R:'$D(%FLL) *%C3:%WAIT S:%C3>0 C=C_%C3
 .R:'$D(%FLL) *%C4:%WAIT S:%C4>0 C=C_%C4
 I $D(%UPRCOD(%C)),$T(@%UPRCOD(%C))'="" G @%UPRCOD(%C)
 I $$ABC(%C) D VV G POZ
 G POZ
VV I $G(%ZMSL)'="",%ZMSL[$C(%C),%C'=13 S %TO=$C(%C) K %ZMSL Q
 I $D(CIST),CIST="" S %TO=$C(%C) Q
 I $D(CIST),CIST'[$C(%C) W *7 Q
 I %C>47&(%C<58)!(%C>64&(%C<91)),%FHBR S %FHBR=0,%INS="" K %HBRY
 I %C>95&(%C<123)!((%C>127)&(%C<155)),'%FHBR S %FHBR=1,%INS="",%HBRY=""
 I $D(%INS),%I'>%TOP!'%FHBR D  D P S %XX=%X0,%YY=%Y0 X %POSIC Q:'%FHBR  Q:%I'>%TOP  G WORD
 .I %I'<%LS!($O(%M(99999),-1)'<%LS) Q
 .
 .I %FHBR D  S %M(%I)=" ",%TOP=%TOP+1 S %M(%I)=$$SMB^%S2ERG(%C) D W(%C) S:%I>%TOP %TOP=%I D LEFT
 ..F %II=%TOP+1:-1:%I+1 S %M(%II)=%M(%II-1)
 .I '%FHBR D  S %M(%I)=$$SMB^%S2ERG(%C) D W(%C) S %TOP=$O(%M(900),-1)
 ..F %II=%TOP+1:-1:%I S:$D(%M(%II-1)) %M(%II)=%M(%II-1)
 .Q
 .
 .I %FHBR D  S %M(%I)=" ",%TOP=%TOP+1 S %M(%I)=$S(%C'=44&(%C'=39):$TR($TR($C(%C),%THB,%TEN),%TES2,%TES1),1:$TR($C(%C),%TES2,%TES1)) D W(%I) S:%I>%TOP %TOP=%I D LEFT
 ..F %II=%TOP+1:-1:%I+1 S %M(%II)=%M(%II-1)
 .I '%FHBR D  S %M(%I)=$TR($TR($C(%C),%THB,%TEN),%TES2,%TES1) D W(%I) S %TOP=$O(%M(900),-1)
 ..F %II=%TOP+1:-1:%I S:$D(%M(%II-1)) %M(%II)=%M(%II-1)
 ;
VV1 S %M(%I)=$$SMB^%S2ERG(%C)
 ;;I %C'<65,%C'=149 S %M(%I)=$TR($TR($C(%C),%THB,%TEN),%TES2,%TES1)
 ;;E  S %M(%I)=$TR($C(%C),%TES2,%TES1)
 D W(%C)
 S:%I>%TOP %TOP=%I D LEFT
 ;
WORD I $D(%L1WH("WORD")),$C(%C)'=" ",%X0=%X2,%I>1 D  ;-- PERENOS PO SLOVAM
 .N %I1,%I2,%I3,%OK S %I2=0,%OK=0
 .F %I1=%I-1:-1:1 S %I2=%I2+1 Q:%M(%I1)=" "  Q:%I2>(%X2-%X1)
 .I %M(%I1)=" ",%I*2-%I1-2'>%LS D
 ..F %I3=%I-1:-1:%I1+1 S %M(%I3+%I-%I1-1)=%M(%I3),%M(%I3)=" "
 ..S %TOP=$O(%M(900),-1),%I=%TOP+1 D P
 ..S %X0=%X2+1-(%I-.1#(%X2-%X1+1)+.1),%Y0=%Y1+(%I-.1\(%X2-%X1+1))
 ;
LBG I $D(%ZMSL("LB","GL")),%CVET W *27,7 D LB($$M2S("%M")) W *27,8
 Q
CYC2 S %C=$A(%C) G 13
CLEAR ;
 I $D(%L1WH("CVB")) S %L1RBCL=%CV(%L1WH("CVB"))
 I $D(%L1WH("RB")) D TV^%L1RBUA(%Y1,%X1,%Y2+2,%X2+2)
 F %II=%Y1:1:%Y2 S %XX=%X1,%YY=%II X %POSIC W $J("",%X2-%X1+1)
 I $D(%L1WH("LI")) W %LIGHT1
 I $L($G(%L1WH("CVF"))),$D(%CV(%L1WH("CVF"))) W %CV(%L1WH("CVF"))
 Q
P ;
 S %XX=%X2,%YY=%Y1 W %HBR
 S %TOP=$O(%M(900),-1)
 F %II=1:1:%TOP X %POSIC S:'$D(%M(%II)) %M(%II)=" " W $$W^%L1C(%M(%II)) Q:%XX=%X1&(%YY=%Y2)  S:%XX=%X1 %YY=%YY+1 S %XX=$S(%XX=%X1:%X2,1:%XX-1)
 Q
DELG ;
 N %I,%J,%II,%FRAZA,%CHAST S %FRAZA=""
 F %II=1:1 Q:'$D(%M(%II))  S %FRAZA=%M(%II)_%FRAZA
 D DLG^%L1FRM(%FRAZA,%X2-%X1+1)
 K %M S %II=0
 F %I=1:1 Q:'$D(%CHAST(1,%I))  D
 .N A S A=$J($$SPR^%L1FRM(%CHAST(1,%I)),%X2-%X1+1)
 .F %J=$L(A):-1:1  S %II=%II+1,%M(%II)=$E(A,%J)
 S %TOP=$O(%M(900),-1)
 Q
LEFT ;
 ;Q:%X0=%X1&(%Y0=%Y2)!(%I=%LS)!(%I>%TOP)
 Q:%I'<%LS  Q:$O(%M(999),-1)'<%LS
 I %X0=%X1 S %X0=%X2,%Y0=%Y0+1
 E  S %X0=%X0-1
 S %I=%I+1 S:'$D(%M(%I)) %M(%I)=" "
 S %FHBR=1,%HBRY="" Q
RIGHT ;
 Q:%X0=%X2&(%Y0=%Y1)!(%I=1)
 I %X0=%X2 S %X0=%X1,%Y0=%Y0-1
 E  S %X0=%X0+1
 S %I=%I-1
 Q
LEVO ;
 D LEFT G POZ
PRAVO ;
 D RIGHT
 G POZ
HOME S %X0=%X2,%Y0=%Y1,%I=1 G POZ
ENDS ;
 S %TOP=$O(%M(900),-1)
 S %Y0=%Y2,%I=%TOP+1 S:%I>%LS %I=%LS
 S %X0=%X2-(%TOP-.1#(%X2-%X1+1)+.1),%Y0=%Y1+(%TOP-.1\(%X2-%X1+1))
 S %FHBR=1,%HBRY=""
 G POZ
VVERX ;
 I %Y0=%Y1 S %X0=%X2,%I=1 G POZ
 S %Y0=%Y0-1,%I=%I-(%X2-%X1+1)
 G POZ
VNIZ ;
 I $D(%ZMSL("LB")),$D(%L1LB) D  K %L1LB G:$G(%L3VN)'="" END G POZ
 .W *27,7 N %XXZMS,%YYZMS S %XXZMS=%XX,%YYZMS=%YY
 .K %L1("VIEW"),%L3VN S %L3VNOHZG="" D TV^%L1LB
 .D RS I $G(%ZMSL("LB","START"))<2 K %ZMSL("LB","START")
 .I $G(%L3VN)'="" S %S=$$HBR^%L1FRM($G(%L1LB(%L3VN))_" "_$S($D(%ZMSL("LB","START")):$E(%S,$L(%S)-%ZMSL("LB","START")+1,400),1:""),%LS)
 .S %S=$$SPL^%L1FRM(%S) D S2M(%S)
 .K %GETREST W *27,8 S %XX=%XXZMS,%YY=%YYZMS X %POSIC
 .S $X=%XX,$Y=%YY D P S %I=%LS
 ;
 S %TOP=$O(%M(900),-1)
 I %Y0=%Y2!(%I+(%X2-%X1+1)>%TOP&'$D(%L1WH("ESC"))) S %I=%TOP+1 S:%I>%LS %I=%LS S %X0=%X2-(%TOP-.1#(%X2-%X1+1)+.1),%Y0=%Y1+(%TOP-.1\(%X2-%X1+1)) G POZ
 ;;I %I+(%X0-%X1+1)>%TOP,$D(%L1WH("ESC")) S %I0=%I,%I=%I+%X0-%X1+1 S:%I>%LS %I=%LS D  S %X0=%X2+1-(%TOP-.1#(%X2-%X1+1)+.1),%Y0=%Y1+(%TOP-.1\(%X2-%X1+1)) G POZ
 .S %TOP=%I
 .N %II F %II=%I0:1:%TOP S:'$D(%M(%II)) %M(%II)=" "
 I %I+(%X0-%X1+1)>%TOP,$D(%L1WH("ESC")) S %I0=%I,%I=%I+%X0-%X1+1 S:%I>%LS %I=%LS D  S %X0=%X2,%Y0=%Y1+(%TOP-.1\(%X2-%X1+1)) G POZ
 .S %TOP=%I
 .N %II F %II=%I0:1:%TOP S:'$D(%M(%II)) %M(%II)=" "
 ;
 I %I+(%X2-%X1+1)>%TOP G ENDS
 .S %TOP=%I
 .N %II F %II=%I0:1:%TOP S:'$D(%M(%II)) %M(%II)=" "
 ;
 S %Y0=%Y0+1,%I=%I+(%X2-%X1+1)
 G POZ
DEL G:%TOP=0 POZ
 S %TOP=$O(%M(900),-1)
 F %II=%I:1:%TOP-1 S %M(%II)=$G(%M(%II+1)," ")
 F %II=%TOP:1 Q:'$D(%M(%II))  K %M(%II)
 S %TOP=%TOP-1
 I %I-1>%TOP D RIGHT S %XX=%X0,%YY=%Y0 X %POSIC W " " G POZ
 D CLEAR,P
 G POZ
CHISTS G:%I=0 POZ S %TOP=%I-1 F %II=%TOP:1 Q:'$D(%M(%II))  K %M(%II)
 D CLEAR,P G POZ
LIMEND K %ZMSL
END I $D(%L1WH("WORD")) D DELG,P
 S %S="" S %I=1 F %II=%TOP:-1:1 S $E(%S,%I)=$G(%M(%II)) S %I=%I+1
 S %S=$$SPL^%L1FRM(%S)
END1 I $D(%ECHO) U $P:(ECHO:WRAP)
 D RS
 X %XCL K CIST,%LS,%L1WH,%L1GET,%ZMSL Q
DELAY Q  F %II=1:1:200
 Q
M2S(M) ;
 N %S,%I,%II
 S %S="" S %I=1 F %II=$O(@M@(999),-1):-1:1 Q:'$D(@M@(%II))  S $E(%S,%I)=@M@(%II) S %I=%I+1
 S %S=$$SPL^%L1FRM(%S)
 Q %S
S2M(%S) ;
 K %M S %I=1 F %II=$L(%S):-1:1 S %M(%I)=$E(%S,%II) S %I=%I+1
 S %TOP=$L(%S)
 Q
ESC R *A1:0 R *A1:0 S %TO="END" G END
PGUP S %TO="PGUP" G END
PGDN S %TO="PGDW" G END
INS I $D(%INS) K %INS S %SAY=" OVERLAY " X %XMSGV G POZ
 S %INS="" S %SAY=" INSERT " X %XMSGV G POZ
FIND S %TO="F8" G END
COR S %TO="F7" G END
SAVE S %TO="F9" G END
REST S %TO="F10" G END
ADDL S %TO="F5" D ADDL^%L1ZMSL G END
DELL S %TO="F6" G END
FINDS S %TO="FINDS" G END
MOD S %TO="DEL" D DELAY R *C1:0 G END
PGLN S %TO="PGLN" D DELAY R *%C1:0 G END
HELP S %TO="HELP" D DELAY R *%C1:0 G END
IND S %TO="F4" D DELAY R *%C1:0 G END
CHISTE S %TO="F2" D DELAY R *%C1:0 G END
PGRG S %TO="PGRG" D DELAY R *%C1:0 G END
BEGF S %TO="BEGF" D DELAY R *%C1:0 G END
ENDF S %TO="ENDF" D DELAY R *%C1:0
 I $D(^r($J)),$G(%SCRN)["P1HZ" D 1^P1POP ;-- PTICHAT MEGIRA
 G END
FNS ;
 I $L(%S)=0 S %JJ=0 Q
 F %JJ=1:1:$L(%S)+1 Q:$E(%S,%JJ)'=" "
 Q
SV ;
 I %TYPCRT["PC" s l1zms="" D GET^%VIDEO("l1zms",0,0,80,24,2) Q
 ;;I $E(%TYPCRT,1,3)="VT5" W $C(27,91),";;;;;;;4$v" S l1zms=""
 Q
RS ;
 ;
 I %TYPCRT["PC" D PUT^%VIDEO("l1zms",0,0,80,24,2) K l1zms Q
 ;;I $E(%TYPCRT,1,3)="VT5",%CVET W $C(27,91),";;;;4;;;$v" K l1zms Q
 Q
LB(%S) ;
 N %TXT S %TXT=" "_$$SPL^%L1FRM(%S)
 I $D(%ZMSL("LB","NOTR")) D
 .N %I F %I=1:1:$L(%S) Q:%ZMSL("LB","NOTR")'[$E(%S,$L(%S)+1-%I)
 .I %I>$G(%ZMSL("LB","START")) S %ZMSL("LB","START")=%I
 I $L(%TXT)-1<$G(%ZMSL("LB","START")) S %ZMSL("LB","START")=$L(%TXT)
 I '$G(%ZMSL("LB","START")) S %ZMSL("LB","START")=1
 N %J,%J0 S %J0=%ZMSL("LB","START") F %J=%J0-1:-1:1 Q:$A($E(%TXT,$L(%TXT)-%J))<96!($A($E(%TXT,$L(%TXT)-%J))>122)  S %ZMSL("LB","START")=%J
 I $G(%ZMSL("LB","START")) S %TXT=$E(%TXT,1,$L(%TXT)+1-%ZMSL("LB","START"))
 S %TXT=$$SPA^%L1FRM(%TXT)
 Q:%TXT=""
 I $D(%ZMSL("LB","HELP")) W *27,"[24;30H",$$^%L1HB(%ZMSL("LB","HELP"))
 D ^%L1LB(%TXT,%ZMSL("LB","GL"),$G(%ZMSL("LB","PR")))
 Q
TAB ;
 N %J,%J1,%TOP
 S %TOP=$O(%M(999),-1)
 F %J=%I-($G(%M(%I))=" "):-1:1 Q:'$D(%M(%J))  Q:" +,;:-="[%M(%J)
 I %J<1 S %J=1
 S %J1=%J I $D(%M(%J)) S %J1=%J+(" +,;:-="[%M(%J))
 S %WORD="" F %J2=%J1:1:%TOP Q:'$D(%M(%J2))  Q:" +,;:-="[%M(%J2)  S %WORD=%WORD_%M(%J2)
 I $L(%WORD),$D(^word(%WORD)) D  G POZ
 .S %WORD1=^(%WORD)
 .S %S="" F %J3=1:1:%J1-1 S %S=%M(%J3)_%S
 .S %S=" "_%WORD1_%S
 .F %J3=%J2+1:1:%TOP S %S=%M(%J3)_%S
 .D S2M(%S) D P
 W *7 G POZ
ABC(SMB) ;
 I SMB>31&(SMB<123) Q 1
 I SMB>127&(SMB<155) Q 1
 Q 0
W(%C) ;;W $S($D(%HBRY):$TR($TR(%M(%I),%TES1,%TES2),%TEN,%THB),1:%M(%I))
 N %PR S %PR=""
 I $D(%HBRY) S %PR="I"
 W $$WC^%S2ERG($C(%C),%PR)
 Q
 
 
 
 
 
 
