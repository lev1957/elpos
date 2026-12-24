%L1WE ; WINDOW ENGLISH ; %X1,%Y1,%X2,%Y2 - COORD WINDOW,%LS - LENGTH,%INV -INVERS  [ 31.03.19 14:54 ] [ 10.04.09 10:53 ] [ 16.10.08 13:37 ] 
 ; %X0,%Y0 -
 I '$D(%POSIC) D ^%L1C
 N %L1WEFR S %L1WEFR=""
 U $P:(NOECHO:NOWRAP:ESCAPE) N %ECHO,%HBRY S %FHBR=0 S %TO=""
 S:'$D(%S) %S="" N %INS S %INS=1
 S:'$D(%X1) %X1=0 S:'$D(%X2) %X2=79
 S:'$D(%Y1) %Y1=20 S:'$D(%Y2) %Y2=23
 N %M,%I,%II,%XX,%YY,%C,%C1,%C2,%TOP,%X0,%Y0,%HBRY
 S:%X1<0 %X1=0 S:%X1>79 %X1=79
 S:%Y1<0 %Y1=0 S:%Y1>23 %Y1=23
 S:%X2<1 %X2=1 S:%X2>79 %X2=79
 S:%Y2<1 %Y2=1 S:%Y2>24 %Y2=24
 S:%X2<%X1 %X2=%X1
 S:%Y2<%Y1 %Y2=%Y1
 S:'$D(%LS) %LS=(%X2-%X1+1)*(%Y2-%Y1+1)
 S %S=$E(%S,1,%LS)
 S %I=1 ;F %II=1:1:$L(%S) S %M(%I)=$E(%S,%II) S %I=%I+1
 S %TOP=$L(%S)
 S %I=1 I $D(%INV) W %ENG,%CLI
 D CLEAR
 D P G:$D(%L1WE)!$D(%L1GET) END1
 S %X0=%X1,%Y0=%Y1
POZ S %XX=%X0,%YY=%Y0 X %POSIC
 R *%C S ZB=""
 I $D(%L1WEFR) S %STARTVV=$P($H,",",2) K %L1WEFR
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 ;;R *%C1:0 I %C1>0 S ZB=ZB_%C1
 I $L(ZB)>3,$D(%UPRCOD(ZB)) G @%UPRCOD(ZB)
 G:%C=13 END
 ;I %C=25 G ESC
 ;I $L($ZB)>3,$D(%UPRCOD($ZB))#2,$T(@%UPRCOD($ZB))'="" G @%UPRCOD($ZB)
 ;I %C=27 R *%C1:0 G:%C1<0 ESC R *%C2:0 I %C2>0 S %C=%C1_%C2
 ;I %C=0 D DELAY R *%C1:0 D DELAY R *%C2:0 I %C1>0 S %C="0"_%C1
 I $D(%UPRCOD(%C)),$T(@%UPRCOD(%C))'="" G @%UPRCOD(%C)
 I %C>31&(%C<127) D VV G POZ
 G POZ
ESC S %TO="END" G END
 ;-
VV I $D(CIST),CIST'[$C(%C) W *7 Q
 I %INS D VSTAV S %XX=%X0,%YY=%Y0 X %POSIC
 S $E(%S,%I)=$$SMB^%S2ERG(%C) ;;$S($D(%HBRY):$TR($C(%C),%TES2,%TES1),1:$C(%C))
 D
 .I $D(%HBRY) W $$W^%L1C($E(%S,%I)) Q
 .W $E(%S,%I)
 ;;W $S($D(%HBRY):$TR($TR($E(%S,%I),%TES1,%TES2),%TEN,%THB),1:$E(%S,%I))
 S:%I>%TOP %TOP=%I D RIGHT
 Q
 ;-
CLEAR ;
 F %II=%Y1:1:%Y2 S %XX=%X1,%YY=%II X %POSIC W $J("",%X2-%X1+1)
 Q
 ;-
P ;
 S %XX=%X1 S %S=$E(%S,1,%TOP)
 F %II=%Y1:1:%Y2 S %YY=%II X %POSIC D
 .N A S A=$E(%S,(%X2-%X1+1)*(%II-%Y1)+1,(%X2-%X1+1)*(%II-%Y1+1))
 .D
 ..I $D(%HBRY) W $$W^%L1C(A) Q  ;;W $S($D(%HBRY):$TR($TR(A,%TES1,%TES2),%TEN,%THB),1:A)
 ..W A
 Q
P1 ;
 N %SSS
 S %SSS=$E(%S,%I,400)
 ;;I $D(%HBRY) S %SSS=$TR($TR(%SSS,%TES1,%TES2),%TEN,%THB)
 ;; W $E(%SSS,1,%X2-%X0+1)
 D
 .I $D(%HBRY) W $$W^%L1C($E(%SSS,1,%X2-%X0+1)) Q
 .W $E(%SSS,1,%X2-%X0+1)
 ;
 S %SSS=$E(%SSS,%X2-%X0+2,400)
 I $D(%HBRY) S %SSS=$$W^%L1C(%SSS)
 F %II=%Y0+1:1:%Y2 S %YY=%II,%XX=%X1 X %POSIC W $E(%SSS,1,%X2-%X1+1) Q:%SSS=""  S %SSS=$E(%SSS,%X2-%X1+2,400)
 Q
 ;-
RIGHT ;
 Q:%X0=%X2&(%Y0=%Y2)!(%I=%LS)!(%I>%TOP)
 I %FHBR W *8 Q
 I %X0=%X2 S %X0=%X1,%Y0=%Y0+1
 E  S %X0=%X0+1
 S %I=%I+1
 Q
LEFT ;
 Q:%X0=%X1&(%Y0=%Y1)!(%I=1)
 I %X0=%X1 S %X0=%X2,%Y0=%Y0-1
 E  S %X0=%X0-1
 S %I=%I-1
 Q
ENDS S %I=%TOP+1 S:%I>%LS %I=%LS G POZ1
 ;-
LEVO ;
 D LEFT G POZ
PRAVO ;
 D RIGHT
 G POZ
VVERX ;
 I %Y0=%Y1,%X0=%X1 S %TO="UP" G END
 I %Y0=%Y1 S %X0=%X1,%I=1 G POZ
 S %Y0=%Y0-1,%I=%I-(%X2-%X1+1)
 G POZ
VNIZ ;
 I %Y0=%Y2!(%I+(%X2-%X1+1)>%TOP) S %I=%TOP+1 S:%I>%LS %I=%LS G POZ1 ;S %X0=%X1+(%TOP-.1#(%X2-%X1+1)+.1),%Y0=%Y1+(%TOP-.1\(%X2-%X1+1)) S:%X0>%X2 %X0=%X2 G POZ
 S %Y0=%Y0+1,%I=%I+(%X2-%X1+1)
 G POZ
INS S %INS=1-%INS S %SAY=$S(%INS:"INSERT",1:"OVERFLOW") X %XMSGV G POZ
TAB I %I+10>%TOP S %I=%TOP+1 S:%I>%LS %I=%LS G POZ1
 S %I=%I+10 S:%I>%LS %I=%LS G POZ1
TABN I %I-10<1 S %I=1 G POZ1
 S %I=%I-10
POZ1 S %X0=%X1+(%I-.1#(%X2-%X1+1)+.1)-1,%Y0=%Y1+(%I-.1\(%X2-%X1+1)) S:%X0<%X1 %X0=%X1 S:%X0>%X2 %X0=%X2 G POZ
 ;-
DEL G:%TOP=0 POZ
 F %II=%I:1:%TOP-1 S $E(%S,%II)=$E(%S,%II+1)
 S $E(%S,%TOP)=" " S %TOP=%TOP-1
 I %I-1>%TOP D LEFT S %XX=%X0,%YY=%Y0 X %POSIC W " " G POZ
 D P1 ;D CLEAR,P
 G POZ
 ;-
ADD G:%TOP+1>%LS POZ
 F %II=%TOP:-1:%I S $E(%S,%II+1)=$E(%S,%II)
 S $E(%S,%I)=" " S %TOP=%TOP+1
 D CLEAR,P G POZ
VSTAV Q:%TOP+1>%LS
 F %II=%TOP:-1:%I S $E(%S,%II+1)=$E(%S,%II)
 S $E(%S,%I)=" " S %TOP=%TOP+1
 S %XX=%X0,%YY=%Y0 X %POSIC D P1 Q
 ;D CLEAR,P S %XX=%X0,%YY=%Y0 X %POSIC Q
 ;-
 ;-
HOME S %X0=%X1,%Y0=%Y1,%I=1 G POZ
PGDN S %TO="DW" G END
PGUP S %TO="UP" G END
FIND S %TO="F8" G END
COR S %TO="F7" G END
SAVE S %TO="F9" G END
ADDL S %TO="F5" D ADDL^%L1ZMSL G END
DELL S %TO="F6" G END
REST G:'$D(%L1SF) POZ G:'$D(NM) POZ S %SOLD=%S D  D VSVALL^%L1SF,PODVAL^%L1SF S %L1GET="",HZG=1 D ^%L1SFZ K %L1GET S %S=%SOLD,%INV=1 G %L1WE
 .I %S?.E1"D ".U.N1"^".E S $ZS="<>^"_$P($P($P(%S,"D ",2),"^",2)," ")
 .;N (%UPRCOD,%XMSG,%XMSGV,%XMSGN) X ^%ERG
 .S %PR=$P($P($P(%S,"D ",2),"^",2)," "),U=1
 .S %DLM=$S($E(%S,1,2)="D ":"D ",1:" D ")
 .S %LB=$P($P(%S,%DLM,2),"^",1)
 .X %XCL D POISK^%L1ER(%LB_"^"_%PR)
END S %S=$E(%S,1,%TOP)
END1 U $P
 X %XCL K CIS,%LS Q
 ;-
CHISTS G:%I=0 POZ S %TOP=%I-1
 D CLEAR,P G POZ
 ;-
DELAY F %II=1:1:400
 Q
 ;MDRG S %FHBR='%FHBR I %FHBR S %FLINS=1 W *27,7 S %SAY="HEBREW TEXT" X %XMSGV W *27,8 K %HBRY G HBR ;S %HBRY="" W %HBR G POZ
 ;W *27,7 S %SAY="ENGLISH TEXT" X %XMSGV W *27,8 S %HBRY="" G HBR
 ;HBR I '$D(%HBRY) S %HBRY="" W %HBR D P G POZ
 ;K %HBRY W %ENG D P G POZ
MDRG ;
HBR I '$D(%HBRY),'$G(%FHBR) S TXT="HEBREW SHOW" D STR1 S %HBRY="" D P G POZ
 I $D(%HBRY),'$G(%FHBR) S TXT="HEBREW TEXT" D STR1 S %HBRY="",%FHBR=1 D P G POZ
 S %FHBR=0 K %HBRY S TXT="ENGLISH" D STR1 D P G POZ
 ;
STR1 Q:'$D(TXT)  W %vverxe,%chists S %YY=0,%XX=16 X %POSIC D WT("YF",TXT) K:'$D(TXT(1)) TXT X %XCL
 Q
WT(CV,TXT) X %LIGHT W %CV(CV),TXT X %XCL
 Q
 
 
