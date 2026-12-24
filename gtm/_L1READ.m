%L1READ(%PORT,%ESC) ; [ 18.05.04 09:38 ] [ 19.09.00  3:31 PM ] [ 07/21/97  8:54 AM ]
 D ^%L1C X %chista
 I '$D(%PORT) S %PORT=$P
 S %SAY=" TEST "_$$FUNC^%UCASE(%PORT)
 I $G(%ESC) S %SAY=%SAY_" ( ESCAPE MODE ) "
 X %XMSGV W !!
 N A,A1,ZB I '$D(%PORT) S %PORT=$P
RE O:%PORT'=$P %PORT I '$D(%ZB) U %PORT
 I $G(%ESC) U %PORT:(NOWRAP:NOECHO:ESC)
 I '$G(%ESC) U %PORT:(NOWRAP:NOECHO)
 F  R *A:0 Q:'$T  ;---CLEAR PORT
 S A1=""
L F I=1:1 R *A:1 Q:'$T  Q:A=13  S A1=A1_$C(A) I I=1 S ZB=$ZB
 G:A=13 EXIT
 I '$L(A1) G L
L1 U 0 W !,A1
 W !,"$ZB=" F I=1:1:$L(ZB) W $A(ZB,I)," "
 W !,"<16>:" F I=1:1:$L(A1) W $$^%L1ZH($A($E(A1,I)))," "
 W !,"<10>:" F I=1:1:$L(A1) W $A($E(A1,I))," "
 W !!
 G RE
EXIT ;
 I %PORT'=$P C %PORT
 Q
