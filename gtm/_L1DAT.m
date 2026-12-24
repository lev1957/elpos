%L1DAT ;  [ 24.10.06 07:54 ] [ 23.10.05 14:03 ] [ 24.10.04 12:30 ]
 D USE N %BEG,%DD,%MM,%HH,A,A1,A2,ZB,ZB0,C,C1
 I '$D(%MOUSE) S %MOUSE=$$INIT^%L2MOUSE
 K %screen S %BEG=1 K %L1NMB("ALB")
 K %ECHO S %L1DAT="",%L1DAT1="",%TO=""
 S:'$D(%XX) %XX=$X-8 S:%XX<0 %XX=0 S %XX1=%XX
 S:'$D(%YY) %YY=$Y S:%XX>72 %XX=72 S:%YY>24 %YY=24 S %YY1=%YY
 X %POSIC S %TO=""
 S %S="" I $D(%L1DS) S %S=$TR(%L1DS,"/.","") I $L(%S)>6 S %S=$E(%S,1,4)_$E(%S,7,8)
 D PD I %S'="" S %L1DAT=$$^%L1DC(%S,2),%L1DAT1=$$^%L1DC(%S,".")
 G:$D(%L1DATL)!($D(%L1GET)) END
VDD X %POSIC
 D VV
V0 I %S?." " S %S="",%L1DAT="",%L1DAT1="" D PD G END
 I '$D(%L1TM),%S'?6N&(%TO="END") S %S="" D PD G END
 S %DD=$E(%S,1,2),%MM=$E(%S,3,4),%HH=$E(%S,5,6)
 S %DD=$TR(%DD," ",0)
 I %DD>31!(%DD<1) W *7 G VDD
 S %MM=$TR(%MM," ",0)
 I %MM>12!(%MM<1) W *7 G VDD
 S %HH=$TR(%HH," ",0)
 S %L1DAT=%HH_%MM_%DD
 S %L1DAT1=%DD_"."_%MM_"."_%HH
 I '$$^%L1DC(%L1DAT1,3) D  D PD G VDD
 .N %XX,%YY
 .W *7,*27,7 S %SAY=" ! miiw `l jix`z " X %XMSGV(1) W *27,8
 K %HH,%MM,%DD G END
 ;
VV N %I D USE S %I=1 N A,A1,%II
 N %ML S %ML=$S($D(%L1TM):4,1:6)
VR ;
 S A=""
 I $G(%MOUSE),'$$KB^%L2MOUSE W *27,7 S A=$$^%L1NMB("") W *27,8 I A="ENTER" S A=13 G VR1
 I $L(A),A?1N S A=$A(A) G VR1
 .I $G(%TO)="DEL" S A=8,%TO=""
 I A="=" G ESC
 I $L(A),A?1U.E,$T(@A)'="" G @A
 I A="DEL" S A=8 G VR1
 I $G(%MOUSE),'$$KB^%L2MOUSE G VR1
 ;
 K %ZB R *A S %TO=""
 G:%TYPCRT="PC" VR1 S ZB="",ZB0=$ZB
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
 I $D(%UPRCOD(ZB)),$A($E(ZB0))=27,$T(@%UPRCOD(ZB))'="" G @%UPRCOD(ZB)
 I $A($E(ZB0))=27,ZB=113 G ESC
 I $L($ZB)>3,$D(%UPRCOD($ZB))#2,$T(@%UPRCOD($ZB))'="" K %FLL G @%UPRCOD($ZB)
 ;
VR1 I A=13,$L(%S)=%ML!(%S?." ") Q
 I A=13&$D(%L1TM) S %S=%S_$TR($J("",%ML-$L(%S))," ",0) Q
 I A=13&(%S?1N) S A=$A(%S),%S=0 W *8,0 G VM
 I A=13&(%S?3N) S A=$A($E(%S,3)),%S=$E(%S,1,2)_"0" W *8,0 G VM
 G:A=13 VR
 I A=127!(A=8) G:%S="" VV S A=32 G:%I'>$L(%S) VM D  G VR
 .I $L(%S)=1 S %S="" W *8," ",*8 S %I=1 Q
 .S %S=$E(%S,1,%I-2)
 .I '(%I#2)!(%I>%ML) W *8," ",*8
 .E  W *8,*8," ",*8
 .S %I=%I-1
 I $L($ZB)>3,$D(%UPRCOD($ZB)),$T(@%UPRCOD($ZB))'="" G @$T(@%UPRCOD($ZB))
 I A=0 R *A1:0 G:'$D(%UPRCOD(A_A1)) VR G:$T(@%UPRCOD(A_A1))="" VR G @(%UPRCOD(A_A1))
 I A=20,$G(^zms($I))?1"^"."%"1U.E W *27,7 D ^%L1ZMST S $X=%XX,$Y=%YY G VV
 I A=25 G ESC
READ G:%TYPCRT="PC" 27 S ZB="",ZB0=$ZB
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
 I $D(%UPRCOD(ZB)),$A($E(ZB0))=27 G @%UPRCOD(ZB)
 I $A($E(ZB0))=27,ZB=113 G ESC
 I $L($ZB)>3,$D(%UPRCOD($ZB))#2,$T(@%UPRCOD($ZB))'="" K %FLL G @%UPRCOD($ZB)
 ;
27 I A=27 D DELAY R:'$D(%FLL) *A1:%WAIT G:A1<0 ESC D  I C,$D(%UPRCOD(C)),$T(@%UPRCOD(C))'="" K %FLL G @%UPRCOD(C)
 .S C="" D DELAY R:'$D(%FLL) *A2:%WAIT Q:A2<0  S:A2>0 C=A1_A2 Q:$D(%UPRCOD(C))
 .R:'$D(%FLL) *A3:%WAIT S:A3>0 C=C_A3 Q:A3<0  Q:$D(%UPRCOD(C))
 .R:'$D(%FLL) *A4:%WAIT S:A4>0 C=C_A4
 I A=27 G ESC
 ;;I A=27 S %ZB=$ZB R *A1:0 G:A1<0 ESC R *A2:0 S A2=A1_A2 I $D(%UPRCOD(A2)),$T(@%UPRCOD(A2))'="" G @(%UPRCOD(A2))
 I A=61 G ESC
 I $G(%ZB)=27 G ESC
 I $D(%UPRCOD(A)),$T(@%UPRCOD(A))'="" G @(%UPRCOD(A))
 I %I>%ML S A=13 G VR1
 I A<48!(A>57) G VR
VM S %S=$E(%S,1,%I-1)_$C(A)_$E(%S,%I+1,%ML) W $C(A)
 W:'(%I#2)&(%I<%ML) %pravo S %I=%I+1 G VR
 Q
END K %L1DS X %XCL
 I %MOUSE,$D(screen)!$D(^P1VIDEO($$POS^%L2MOUSE)),$D(%L1NMB("X0")) X %chista D PUT^%VIDEO("screen",%L1NMB("X0"),%L1NMB("Y0"),%L1NMB("X2"),%L1NMB("Y2"),2)
 K %L1NMB Q
ESC R *A1:0 R *A1:0
 I $D(%L1TM) S A=13,%TO="END" G VR1
 I %S?6N!(%S?.P) S A=13,%TO="END" G VR1
 I $L($TR(%S," ",""))<6 S A=13,%S="",%TO="END" G VR1
 G VR
DELL R *A1:0 R *A1:0 S %TO="F6" Q
COR R *A1:0 R *A1:0 S %TO="F7"
 I $D(^r($J)),'$D(%L1CALL),'$D(%L1TM) D TV^P1HZGDAT("%S") S %TO="" S %S=$TR(%S,"/.","") D PD I '%S X "N %I F %I=1:1:8 W *8" G VV
 Q
CHISTE R *A1:0 R *A1:0 S %TO="F2"
 D SAVE^%L3MBGG
 S %S=$$TV^%L1LUAH I '%S S %S=""
 D REST^%L3MBGG
 S %TO="" S:%S %S=$TR($$^%L1DC(%S,1),"/.","") D PD
 I '%S X "N %I F %I=1:1:8 W *8" G VV
 Q
FIND R *A1:0 R *A1:0 S %TO="F8" Q
SAVE R *A1:0 R *A1:0 S %TO="F9" Q
REST R *A1:0 R *A1:0 S %TO="F10" Q
ENDS R *A1:0 R *A1:0 S %TO="ENDS" Q
PGUP R *A1:0 R *A1:0 S %TO="PGUP" Q
PGDN R *A1:0 R *A1:0 S %TO="PGDW" Q
PGLN R *A1:0 R *A1:0 S %TO="PGLN" Q
PGRG R *A1:0 R *A1:0 S %TO="PGRG" Q
BEGF R *A1:0 R *A1:0 S %TO="BEGF" Q
ENDF R *A1:0 R *A1:0 S %TO="ENDF" Q
MOD  R *A1:0 R *A1:0 S %TO="DEL" Q
HOME  R *A1:0 R *A1:0 S %TO="HOME" Q
INS R *A1:0 R *A1:0 S %TO="INS" Q
TAB  R *A1:0 R *A1:0 S %TO="TAB" Q
TABN  R *A1:0 R *A1:0 S %TO="TABN" Q
IND S %TO="F4" D DELAY R *A1:0 R *A1:0 Q
ADDL S %TO="F5" R *A1:0 R *A1:0 Q
MVUP S %TO="MVUP" R *A1:0 R *A1:0 Q
MVDW S %TO="MVDW" R *A1:0 R *A1:0 Q
VNIZE ;
 I $G(^zms($I))?1"^"."%"1U.E W *27,7 K:%TYPCRT="PC" ^zms($P,"SCRN") D ^%L1ZMST S $X=%XX,$Y=%YY D PD
 G VDD
PRSC ;
 D ^%L1PRSC
 G VDD
SHIFT1 D PUT W *27,8 X:%I>1 "S %pn=%I-1 X %levon" D
 .N %BE S %BE="E" D PD
 G VDD
PUT I %MOUSE,$D(screen)!$D(^P1VIDEO($$POS^%L2MOUSE)),$D(%L1NMB("X0")) X %chista D PUT^%VIDEO("screen",%L1NMB("X0"),%L1NMB("Y0"),%L1NMB("X2"),%L1NMB("Y2"),2)
 Q
PD ;
 I $D(^r($J)),'$D(%L1GET),'$D(%L1TM) D
 .N %XX,%YY D H^P1HZGDAT
 X %POSIC
 W %ENG,%CLI,$J($E(%S,1,2),2) X %XCL W "."
 W %ENG,%CLI,$J($E(%S,3,4),2) X %XCL W "."
 I $L($TR(%S,"./:"))<8 W %ENG,%CLI,$J($E(%S,5,6),2) Q
 W %ENG,%CLI,$J($E(%S,7,8),2) Q
 Q
DELAY Q  F %II=1:1:400
 Q
LEVO G:%I=1 VR S %I=%I-1 W *8 W:%I=2!(%I=4) *8 G VR
PRAVO G:%I>%ML!(%I-1>$L(%S)) VR S %I=%I+1 W %pravo W:%I=3!(%I=5) %pravo G VR
VVERX G:$L(%S)<%ML&$L(%S) VR S %TO="UP" G END
VNIZ G:$L(%S)<%ML&($L(%S)) VR S %TO="DW" G END
USE ;
 I %TYPCRT="PC" U $P:(NOWRAP:NOECHO:NOESC) Q
 U $P:(NOWRAP:NOECHO:ESC)
 Q
